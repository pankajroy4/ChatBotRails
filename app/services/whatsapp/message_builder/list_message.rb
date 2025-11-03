# frozen_string_literal: true

module Whatsapp
  module MessageBuilder
    class ListMessage
      def self.build(to:, header:, body:, button_text:, sections:)
        {
          messaging_product: "whatsapp",
          to: to,
          type: "interactive",
          interactive: {
            type: "list",
            header: { type: "text", text: header },
            body: { text: body },
            action: { button: button_text, sections: sections }
          }
        }
      end
    end
  end
end
