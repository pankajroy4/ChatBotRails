# frozen_string_literal: true

module Whatsapp
  module MessageBuilder
    class TextMessage
      def self.build(to:, text:)
        {
          messaging_product: "whatsapp",
          to: to,
          type: "text",
          text: { body: text }
        }
      end
    end
  end
end
