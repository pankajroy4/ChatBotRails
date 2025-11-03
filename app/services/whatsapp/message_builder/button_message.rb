# frozen_string_literal: true

module Whatsapp
  module MessageBuilder
    class ButtonMessage
      def self.build(to:, body:, buttons:, header: nil, footer: nil, image_link: nil)
        interactive = {
          type: "button",
          body: { text: body },
          action: { buttons: buttons.map { |b| { type: "reply", reply: { id: b[:id], title: b[:title] } } } }
        }

        interactive[:footer] = { text: footer } if footer

        if image_link
          interactive[:header] = { type: "image", image: { link: image_link } }
        elsif header
          interactive[:header] = { type: "text", text: header }
        end

        {
          messaging_product: "whatsapp",
          recipient_type: "individual",
          to: to,
          type: "interactive",
          interactive: interactive
        }
      end
    end
  end
end
