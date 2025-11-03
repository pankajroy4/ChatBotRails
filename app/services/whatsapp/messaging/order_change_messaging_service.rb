# frozen_string_literal: true

module Whatsapp
  module Messaging
    class OrderChangeMessagingService < BaseMessagingService
      def send_order_change_product_selection(session_obj, to)
        change_products = load_products(:change_order_products)
        indexed_products = build_indexed_products(change_products)

        session_obj.data ||= {}
        session_obj.data["order_change_product_mapping"] = indexed_products
        session_obj.save!

        message_text = build_product_selection_message(change_products)
        send_text(to, message_text.strip)
      end

      def send_order_change_quantity_selection(session_obj, to, selected_product_ids)
        data = session_obj.data || {}
        change_products = load_products(:change_order_products)
        selected_products = change_products.select { |p| selected_product_ids.include?(p["id"]) }

        data["selected_product_for_order_change"] = selected_products
        session_obj.data = data
        session_obj.save!

        message_text = build_quantity_selection_message(selected_products)
        send_text(to, message_text.strip)
      end

      def send_interactive_order_change_confirmation(session_obj, to)
        data = session_obj.data || {}
        selected_products = data["selected_product_for_order_change"] || []
        shift = data["order_change_shift"] || "Not specified"
        dates = data["order_change_dates"] || []

        message_text = build_confirmation_message(selected_products, shift, dates)
        buttons = confirmation_buttons

        send_buttons(to, body: message_text.strip, buttons: buttons)
      end

      def send_order_change_confirmed(to)
        send_text(to, t("order_change.confirmed"))
      end

      def send_order_change_cancelled(to)
        send_text(to, t("order_change.cancelled"))
      end

      private

      def build_indexed_products(products)
        products.each_with_index.map do |item, index|
          { "index" => index + 1, "product_id" => item["id"], "qty" => item["qty"] }
        end
      end

      def product_lines(products)
        products.each_with_index.map do |item, index|
          "#{index + 1}️⃣ #{item['name']} - ₹#{item['price']}/#{item['unit']}, Qty - #{item['qty']} #{item['unit']}"
        end.join("\n")
      end

      def quantity_selection_lines(products)
        products.each_with_index.map do |item, index|
          "#{index + 1}️⃣  • #{item['name']} – ₹#{item['price']}/#{item['unit']}, Qty - #{item['qty']} #{item['unit']}"
        end.join("\n")
      end

      def confirmation_product_lines(products)
        products.each_with_index.map do |item, index|
          "#{index + 1}️⃣ #{item['name']} – ₹#{item['price']}/#{item['unit']}, Qty – _~#{item['qty']} #{item['unit']}~_ → *#{item['new_qty']} #{item['unit']}*"
        end.join("\n")
      end

      def build_product_selection_message(products)
        <<~MSG
          #{t("order_change.select_products.body")}
          #{product_lines(products)}

          #{t("order_change.select_products.reply_instruction")}
        MSG
      end

      def build_quantity_selection_message(products)
        <<~MSG
          #{t("order_change.select_quantities.header")}
          #{quantity_selection_lines(products)}

          #{t("order_change.select_quantities.instruction")}
        MSG
      end

      def build_confirmation_message(products, shift, dates)
        formatted_dates = format_dates(dates)
        locale_shift = t("shift.#{shift}")

        <<~MSG
          #{t("order_change.confirmation.header")}
          #{confirmation_product_lines(products)}

          #{t("order_change.confirmation.date", dates: formatted_dates)}
          #{t("order_change.confirmation.shift", shift: locale_shift)}
        MSG
      end

      def confirmation_buttons
        [
          { id: "CONFIRM_ORDER_CHANGE", title: t("buttons.confirm") },
          { id: "CANCEL_ORDER_CHANGE", title: t("buttons.cancel") }
        ]
      end
    end
  end
end
