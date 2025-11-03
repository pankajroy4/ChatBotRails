# frozen_string_literal: true

module Whatsapp
  module Messaging
    class BaseMessagingService
      attr_reader :tenant, :client

      def initialize(tenant)
        @tenant = tenant
        @client = Whatsapp::ApiClient.new(tenant)
      end

      # --- Generic message senders ---

      def send_text(to, text)
        payload = Whatsapp::MessageBuilder::TextMessage.build(to: to, text: text)
        client.post_message(payload)
      end

      def send_buttons(to, body:, buttons:, header: nil, footer: nil, image_link: nil)
        payload = Whatsapp::MessageBuilder::ButtonMessage.build(
          to: to,
          body: body,
          buttons: buttons,
          header: header,
          footer: footer,
          image_link: image_link
        )
        client.post_message(payload)
      end

      def send_list(to, header:, body:, button_text:, sections:)
        payload = Whatsapp::MessageBuilder::ListMessage.build(
          to: to,
          header: header,
          body: body,
          button_text: button_text,
          sections: sections
        )
        client.post_message(payload)
      end

      def send_catalog(to, body_text)
        payload = Whatsapp::MessageBuilder::CatalogMessage.build(to: to, body_text: body_text)
        client.post_message(payload)
      end

      def send_shift_selection(to, text = "Please choose shift:")
        buttons = [
          { id: "SHIFT_MORNING", title: t("buttons.morning") },
          { id: "SHIFT_EVENING", title: t("buttons.evening") },
          { id: "SHIFT_BOTH", title: t("buttons.both") }
        ]
        send_buttons(to, body: text, buttons: buttons)
      end

      private

      def load_products(key)
      cfg = Rails.application.config_for(:whatsapp_products) rescue nil
      return cfg[key.to_s] if cfg && cfg[key.to_s].present?

      case key
      when :products
        [
          { "id" => "fdhs437hsd", "name" => "Red Shoes", "price" => 1499, "unit" => "piece" },
          { "id" => "pmf9423hr", "name" => "Blue Jeans", "price" => 2299, "unit" => "piece" },
          { "id" => "vnd392hfa", "name" => "Leather Belt", "price" => 799, "unit" => "piece" }
        ]
      when :all_products
        [
          { "id" => "fdhs437hsd", "name" => "Red Shoes", "price" => 1499, "unit" => "piece" },
          { "id" => "pmf9423hr", "name" => "Blue Jeans", "price" => 2299, "unit" => "piece" },
          { "id" => "vnd392hfa", "name" => "Leather Belt", "price" => 799, "unit" => "piece" },
          { "id" => "fdhscxf78r", "name" => "Milk", "price" => 50, "unit" => "Liter" },
          { "id" => "pmf85h4gdf", "name" => "Paneer", "price" => 225, "unit" => "KG" },
          { "id" => "vxn8nxgtt", "name" => "Oil", "price" => 160, "unit" => "Liter" }
        ]
      when :change_order_products
        [
          { "id" => "fdhscxf78r", "name" => "Milk", "price" => 50, "unit" => "Liter", "qty" => 5 },
          { "id" => "pmf85h4gdf", "name" => "Paneer", "price" => 225, "unit" => "KG", "qty" => 3 },
          { "id" => "vxn8nxgtt", "name" => "Oil", "price" => 160, "unit" => "Liter", "qty" => 6 }
        ]
      else
        []
      end
      end

      def format_dates(dates)
        Array(dates).map do |d|
          if d.to_s.include?("to")
            start_date, end_date = d.split(" to ").map { |x| Date.parse(x).strftime("%b %d, %Y") rescue x }
            "#{start_date} to #{end_date}"
          else
            Date.parse(d).strftime("%b %d, %Y") rescue d
          end
        end.join(", ")
      end

      def t(key, **opts)
        Whatsapp::I18nService.t(key, **opts)
      end
    end
  end
end
