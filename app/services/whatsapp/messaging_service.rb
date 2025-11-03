module Whatsapp
  class MessagingService
    attr_reader :tenant

    def initialize(tenant)
      @tenant = tenant
    end

    # Delegations — Menus, text, catalog, shift

    def send_text(to, text)
      base.send_text(to, text)
    end

    def send_catalog(to, text)
      base.send_catalog(to, text)
    end

    def send_interactive_greeting_menu(to)
      menu_service.send_interactive_greeting_menu(to)
    end

    def send_interactive_more_menu(to)
      menu_service.send_interactive_more_menu(to)
    end

    def send_shift_selection(to, text)
      base.send_shift_selection(to, text)
    end

    # Delegations — Order Booking

    def send_order_booking_products(session, to)
      order_booking_service.send_order_booking_products(session, to)
    end

    def send_order_booking_product_quantity_selection(session, to, selected_product_ids)
      order_booking_service.send_order_booking_product_quantity_selection(session, to, selected_product_ids)
    end

    def send_interactive_order_booking_confirmation(session, to)
      order_booking_service.send_interactive_order_booking_confirmation(session, to)
    end

    def send_order_booking_confirmed(to)
      order_booking_service.send_order_booking_confirmed(to)
    end

    def send_order_booking_cancelled(to)
      order_booking_service.send_order_booking_cancelled(to)
    end

    # Delegations — Order Change

    def send_order_change_product_selection(session, to)
      order_change_service.send_order_change_product_selection(session, to)
    end

    def send_order_change_quantity_selection(session, to, selected_product_ids)
      order_change_service.send_order_change_quantity_selection(session, to, selected_product_ids)
    end

    def send_interactive_order_change_confirmation(session, to)
      order_change_service.send_interactive_order_change_confirmation(session, to)
    end

    def send_order_change_confirmed(to)
      order_change_service.send_order_change_confirmed(to)
    end

    def send_order_change_cancelled(to)
      order_change_service.send_order_change_cancelled(to)
    end

    # Delegations — Cancel Order

    def send_cancel_order_product_selection(session, to)
      cancel_order_service.send_cancel_order_product_selection(session, to)
    end

    def send_interactive_cancel_order_confirmation(session, to, selected_product_ids)
      cancel_order_service.send_interactive_cancel_order_confirmation(session, to, selected_product_ids)
    end

    def send_cancel_order_confirmed(to)
      cancel_order_service.send_cancel_order_confirmed(to)
    end

    def send_cancel_order_quit(to)
      cancel_order_service.send_cancel_order_quit(to)
    end

    private

    # Lazy-load service instances
    def base
      @base ||= Whatsapp::Messaging::BaseMessagingService.new(tenant)
    end

    def menu_service
      @menu_service ||= Whatsapp::Messaging::MenuMessagingService.new(tenant)
    end

    def order_booking_service
      @order_booking_service ||= Whatsapp::Messaging::OrderBookingMessagingService.new(tenant)
    end

    def order_change_service
      @order_change_service ||= Whatsapp::Messaging::OrderChangeMessagingService.new(tenant)
    end

    def cancel_order_service
      @cancel_order_service ||= Whatsapp::Messaging::CancelOrderMessagingService.new(tenant)
    end
  end
end
