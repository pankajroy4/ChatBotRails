# frozen_string_literal: true

module Whatsapp
  module Messaging
    class CancelOrderMessagingService < BaseMessagingService
      def send_cancel_order_product_selection(session, to)
        products = load_products(:products)
        indexed_products = build_indexed_products(products)

        session.data["cancel_order_product_mapping"] = indexed_products
        session.save!

        message_text = build_product_selection_message(products)
        send_text(to, message_text.strip)
      end

      def send_interactive_cancel_order_confirmation(session, to, selected_product_ids)
        data = session.data || {}
        products = load_products(:products)
        shift = data["cancel_order_shift"] || "Not specified"
        dates = data["cancel_order_dates"] || []
        selected_products = products.select { |p| selected_product_ids.include?(p["id"]) }

        message_text = build_confirmation_message(selected_products, shift, dates)
        buttons = confirmation_buttons

        send_buttons(to, body: message_text.strip, buttons: buttons)
      end

      def send_cancel_order_confirmed(to)
        send_text(to, t("cancel_order.confirmed"))
      end

      def send_cancel_order_quit(to)
        send_text(to, t("cancel_order.quit"))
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

      def confirmation_product_lines(products)
        products.each_with_index.map do |item, index|
          "#{index + 1}️⃣  • #{item['name']} – ₹#{item['price']}"
        end.join("\n")
      end

      def build_product_selection_message(products)
        <<~MSG
          #{t("cancel_order.select_products.body")}
          #{product_lines(products)}

          #{t("cancel_order.select_products.reply_instruction")}
        MSG
      end

      def build_confirmation_message(products, shift, dates)
        formatted_dates = format_dates(dates)
        locale_shift = t("shift.#{shift}")

        <<~MSG
          #{t("cancel_order.confirmation.header")}
          #{confirmation_product_lines(products)}

          #{t("cancel_order.confirmation.date", dates: formatted_dates)}
          #{t("cancel_order.confirmation.shift", shift: locale_shift)}
          #{t("cancel_order.confirmation.footer")}
        MSG
      end

      def confirmation_buttons
        [
          { id: "CONFIRM_CANCEL_ORDER", title: t("buttons.confirm") },
          { id: "QUIT_CANCEL_ORDER", title: t("buttons.quit") }
        ]
      end
    end
  end
end
