# app/services/whatsapp/router_service.rb
class Whatsapp::RouterService
  BUTTON_ROUTES = {
    # Direct system actions (handled inline)
    "VIEW_CATALOG" => :send_catalog,
    "MORE_ACTION" => :send_more_menu,

    # Hanlders
    "REQUEST_LEAVE" => { handler: "Whatsapp::Handlers::LeaveHandler", method: :start },

    "CANCEL_ORDER" => { handler: "Whatsapp::Handlers::CancelOrderHandler", method: :start },
    "CONFIRM_CANCEL_ORDER" => { handler: "Whatsapp::Handlers::CancelOrderHandler", method: :confirm },
    "QUIT_CANCEL_ORDER" => { handler: "Whatsapp::Handlers::CancelOrderHandler", method: :quit },

    "ORDER_BOOKING" => { handler: "Whatsapp::Handlers::OrderBookingHandler", method: :start },
    "CONFIRM_ORDER_BOOKING" => { handler: "Whatsapp::Handlers::OrderBookingHandler", method: :confirm },
    "CANCEL_ORDER_BOOKING" => { handler: "Whatsapp::Handlers::OrderBookingHandler", method: :cancel },

    "CHANGE_ORDER" => { handler: "Whatsapp::Handlers::OrderChangeHandler", method: :start },
    "CONFIRM_ORDER_CHANGE" => { handler: "Whatsapp::Handlers::OrderChangeHandler", method: :confirm },
    "CANCEL_ORDER_CHANGE" => { handler: "Whatsapp::Handlers::OrderChangeHandler", method: :cancel }
  }.freeze

  attr_reader :tenant, :from, :message, :session, :messaging_service, :locale

  def initialize(tenant:, from:, message:)
    @tenant = tenant
    @from = from
    @message = message
    # Find or create the WhatsApp session
    @session = Session.find_or_create_by!(tenant: tenant, phone: from)
    # Lookup associated user (if any)
    @user = nil # TODO: Finding customer: User.find_by(mobile: from)
    # Determine locale: user -> session -> fallback
    # @locale = @user&.locale.presence || @session.locale.presence || "hi"
    @locale = "hi"
    # Persist the locale on session if it changed
    @session.update!(locale: @locale) if @session.locale != @locale
    @messaging_service = Whatsapp::MessagingService.new(tenant)
  end

  # Entry point
  def self.call(tenant:, from:, message:)
    new(tenant: tenant, from: from, message: message).handle_incoming_message
  end

  def handle_incoming_message
    Whatsapp::I18nService.with_locale(locale) { process }
  end

  private

  def process
    case message.dig("type")
    when "interactive"
      handle_interactive
    when "text"
      handle_text
    else
      handle_unknown_choice
    end
  end

  # ---------------- Interactive Messages ----------------
  def handle_interactive
    id = extract_interactive_id(message["interactive"])
    return handle_unknown_choice unless id

    route = BUTTON_ROUTES[id]
    return handle_unknown_choice unless route

    # Direct system actions
    return send(route) if route.is_a?(Symbol)

    # Otherwise, delegate to handler
    handler_class = route[:handler].constantize
    handler = handler_class.new(tenant, from, session)
    handler.public_send(route[:method])
  end

  def extract_interactive_id(interactive)
    interactive.dig("button_reply", "id") || interactive.dig("list_reply", "id")
  end

  def send_more_menu
    messaging_service.send_interactive_more_menu(from)
  end

  def send_catalog
    text = Whatsapp::I18nService.t("catalog.body", shop_name: tenant.name)
    messaging_service.send_catalog(from, text)
  end

  # ---------------- Text Messages ----------------
  def handle_text
    text = message.dig("text", "body").to_s.strip

    # Note: Here we can reset the state. Need clearification.
    return start_menu if text.downcase == "menu"

    # if user types anything initially (idle session)
    return start_menu if session.idle? || session.menu?

    handler = handler_for_state
    if handler
      handler.handle_text(text)
    else
      session.reset! rescue nil
      messaging_service.send_text(from,  Whatsapp::I18nService.t("responses.invalid_text"))
    end
  end

  # ---------------- Menu ----------------
  def start_menu
    session.show_menu! unless session.menu?
    messaging_service.send_interactive_greeting_menu(from)
  end

  # ---------------- Unknown ----------------
  def handle_unknown_choice
    messaging_service.send_text(from,  Whatsapp::I18nService.t("responses.unknown_choice"))
  end

  # ---------------- Session-based Handlers ----------------
  def handler_for_state
    mapping = {
      # Leaves
      "leave_request" => "Whatsapp::Handlers::LeaveHandler",

      # Cancel Order
      "cancel_order_request" => "Whatsapp::Handlers::CancelOrderHandler",
      "cancel_order_date_selected" => "Whatsapp::Handlers::CancelOrderHandler",
      "cancel_order_shift_selected" => "Whatsapp::Handlers::CancelOrderHandler",
      "cancel_order_product_selected" => "Whatsapp::Handlers::CancelOrderHandler",

      # Order Booking
      "order_booking_request" => "Whatsapp::Handlers::OrderBookingHandler",
      "order_booking_product_selected" => "Whatsapp::Handlers::OrderBookingHandler",
      "order_booking_quantity_selected" => "Whatsapp::Handlers::OrderBookingHandler",
      "order_booking_date_selected" => "Whatsapp::Handlers::OrderBookingHandler",
      "order_booking_shift_selected" => "Whatsapp::Handlers::OrderBookingHandler",

      # Order Change
      "order_change_request" => "Whatsapp::Handlers::OrderChangeHandler",
      "order_change_date_selected" => "Whatsapp::Handlers::OrderChangeHandler",
      "order_change_shift_selected" => "Whatsapp::Handlers::OrderChangeHandler",
      "order_change_product_selected" => "Whatsapp::Handlers::OrderChangeHandler",
      "order_change_quantity_selected" => "Whatsapp::Handlers::OrderChangeHandler"
    }

    klass_name = mapping[session.state]
    klass_name&.constantize&.new(tenant, from, session)
  end
end
