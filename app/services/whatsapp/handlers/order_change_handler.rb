# frozen_string_literal: true

module Whatsapp
  module Handlers
    class OrderChangeHandler < BaseHandler
      def start
        session.order_change_request!
        ask_for_dates
      end

      def handle_text(text)
        case session.state
        when "order_change_request"
          handle_order_change_date_selection(text)
        when "order_change_date_selected"
          handle_order_change_shift_selection(text)
        when "order_change_shift_selected"
          input_ids = parse_indices(text)
          handle_order_change_product_selection(input_ids)
        when "order_change_product_selected"
          quantities = parse_quantities(text)
          handle_order_change_quantity_selection(quantities)
        else
          super
        end
      end

      def handle_order_change_date_selection(dates_text)
        ok, date_str = Whatsapp::InputValidator.validate_date_input(dates_text)
        return messaging.send_text(from, date_str) unless ok

        session.order_change_date_selected!
        session.data["order_change_dates"] = date_str
        session.save!
        messaging.send_shift_selection(from, Whatsapp::I18nService.t("shift.body"))
      end

      def handle_order_change_shift_selection(text)
        ok, shift = Whatsapp::InputValidator.validate_shift_input(text)
        return messaging.send_text(from, shift) unless ok
        session.order_change_shift_selected!

        session.data["order_change_shift"] = shift
        session.save!
        messaging.send_order_change_product_selection(session, from)
      end

      def handle_order_change_product_selection(input_ids)
        key = "order_change_product_mapping"
        ok, result = Whatsapp::InputValidator.validate_selected_product_numbers(input_ids, session, key)
        return messaging.send_text(from, result) unless ok

        session.order_change_product_selected!
        messaging.send_order_change_quantity_selection(session, from, result)
      end

      def handle_order_change_quantity_selection(quantities)
        data = session.data
        product_mapping = data["selected_product_for_order_change"] || []
        selected_product_count = product_mapping.count

        ok, result = Whatsapp::InputValidator.valid_quantity_list?(quantities, selected_product_count)
        return messaging.send_text(from, result) unless ok

        product_mapping.each_with_index { |prod, i| prod["new_qty"] = quantities[i] }
        session.save!
        session.order_change_quantity_selected!
        messaging.send_interactive_order_change_confirmation(session, from)
      end

      def confirm
        session.order_change_confirmed!
        session.data["order_change"] = "confirmed"
        session.save!
        session.reset!
        messaging.send_order_change_confirmed(from)
      end

      def cancel
        session.order_change_cancelled!
        session.data["order_change"] = "Cancelled"
        session.save!
        session.reset!
        messaging.send_order_change_cancelled(from)
      end
    end
  end
end
