# frozen_string_literal: true

module Whatsapp
  module Handlers
    class CancelOrderHandler < BaseHandler
      def start
        session.cancel_order_request!
        ask_for_dates
      end

      def handle_text(text)
        case session.state
        when "cancel_order_request"
          handle_cancel_order_date_selection(text)
        when "cancel_order_date_selected"
          handle_cancel_order_shift_selection(text)
        when "cancel_order_shift_selected"
          input_ids = parse_indices(text)
          handle_cancel_order_product_selection(input_ids)
        else
          super
        end
      end

      def handle_cancel_order_date_selection(dates_text)
        ok, date_str = Whatsapp::InputValidator.validate_date_input(dates_text)
        return messaging.send_text(from, date_str) unless ok

        session.cancel_order_date_selected!
        session.data["cancel_order_dates"] = dates_text
        session.save!
        messaging.send_shift_selection(from, Whatsapp::I18nService.t("shift.body"))
      end

      def handle_cancel_order_shift_selection(text)
        ok, shift = Whatsapp::InputValidator.validate_shift_input(text)
        return messaging.send_text(from, date_str) unless ok

        session.cancel_order_shift_selected!
        session.data["cancel_order_shift"] = shift
        session.save!
        messaging.send_cancel_order_product_selection(session, from)
      end

      def handle_cancel_order_product_selection(input_ids)
        key = "cancel_order_product_mapping"
        ok, result = Whatsapp::InputValidator.validate_selected_product_numbers(input_ids, session, key)
        return messaging.send_text(from, result) unless ok

        session.cancel_order_product_selected!
        messaging.send_interactive_cancel_order_confirmation(session, from, result)
      end

      def confirm
        session.cancel_order_confirmed!
        session.data["cancel_order"] = "confirmed"
        session.save!
        session.reset!
        messaging.send_cancel_order_confirmed(from)
      end

      def quit
        session.cancel_order_quited!
        session.data["cancel_order"] = "quited"
        session.save!
        session.reset!
        messaging.send_cancel_order_quit(from)
      end
    end
  end
end
