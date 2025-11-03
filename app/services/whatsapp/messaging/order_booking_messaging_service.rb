# frozen_string_literal: true

module Whatsapp
  module Messaging
    class OrderBookingMessagingService < BaseMessagingService
      def send_order_booking_products(session, to)
        all_products = load_products(:all_products)
        indexed_products = build_indexed_products(all_products)

        session.data["order_booking_product_mapping"] = indexed_products
        session.save!

        message_text = build_order_booking_products_message(all_products)
        send_text(to, message_text.strip)
      end

      def send_order_booking_product_quantity_selection(session, to, selected_product_ids)
        data = session.data || {}
        selected_products = load_products(:all_products).select { |p| selected_product_ids.include?(p["id"]) }

        data["selected_product_for_order_booking"] = selected_products
        session.save!

        message_text = build_quantity_selection_message(selected_products)
        send_text(to, message_text.strip)
      end

      def send_interactive_order_booking_confirmation(session, to)
        data = session.data || {}
        selected_products = data["selected_product_for_order_booking"] || []
        shift = data["order_booking_shift"] || "Not specified"
        dates = data["order_booking_dates"] || []

        message_text = build_confirmation_message(selected_products, shift, dates)
        buttons = confirmation_buttons

        send_buttons(to, body: message_text.strip, buttons: buttons)
      end

      def send_order_booking_confirmed(to)
        send_text(to, t("order_booking.confirmed"))
      end

      def send_order_booking_cancelled(to)
        send_text(to, t("order_booking.cancelled"))
      end

      private

      def build_indexed_products(products)
        products.each_with_index.map do |item, index|
          { "index" => index + 1, "product_id" => item["id"] }
        end
      end

      def product_lines(products)
        products.each_with_index.map do |item, index|
          "#{index + 1}️⃣ #{item['name']} - ₹#{item['price']}/#{item['unit']}"
        end.join("\n")
      end

      def quantity_selection_lines(products)
        products.each_with_index.map do |item, idx|
          "#{idx + 1}️⃣  • #{item['name']} – ₹#{item['price']}/#{item['unit']}"
        end.join("\n")
      end

      def confirmation_product_lines(products)
        total = 0.0
        lines = products.each_with_index.map do |item, index|
          qty = item["qty"]
          product_value = (qty * item["price"]).round(2)
          total += product_value
          "#{index + 1}️⃣  • #{item['name']} - #{qty} #{item['unit']} × ₹#{item['price']} = ₹#{product_value}"
        end
        [ lines.join("\n"), total ]
      end

      def build_order_booking_products_message(products)
        <<~MSG
          #{t("order_booking.select_products.body")}
          #{product_lines(products)}

          #{t("order_booking.select_products.reply_instruction")}
        MSG
      end

      def build_quantity_selection_message(products)
        <<~MSG
          #{t("order_booking.select_quantities.header")}
          #{quantity_selection_lines(products)}

          #{t("order_booking.select_quantities.instruction")}
        MSG
      end

      def build_confirmation_message(products, shift, dates)
        product_lines, total_value = confirmation_product_lines(products)
        formatted_dates = format_dates(dates)
        locale_shift = t("shift.#{shift}")

        <<~MSG
          #{t("order_booking.confirmation.header")}
          #{product_lines}

          #{t("order_booking.confirmation.total", total_value: total_value)}
          #{t("order_booking.confirmation.date", dates: formatted_dates)}
          #{t("order_booking.confirmation.shift", shift: locale_shift)}
        MSG
      end

      def confirmation_buttons
        [
          { id: "CONFIRM_ORDER_BOOKING", title: t("buttons.confirm") },
          { id: "CANCEL_ORDER_BOOKING", title: t("buttons.cancel") }
        ]
      end
    end
  end
end
