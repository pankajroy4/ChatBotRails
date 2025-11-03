# frozen_string_literal: true

module Whatsapp
  module MessageBuilder
    class CatalogMessage
      def self.build(to:, body_text:, footer: "Catalog")
        {
          messaging_product: "whatsapp",
          recipient_type: "individual",
          to: to,
          type: "interactive",
          interactive: {
            type: "catalog_message",
            body: { text: body_text },
            action: { name: "catalog_message" },
            footer: { text: footer }
          }
        }
      end
    end
  end
end
