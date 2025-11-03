# frozen_string_literal: true

module Whatsapp
  module Messaging
    class MenuMessagingService < BaseMessagingService
      HEADER_IMAGE_LINK = "https://play-lh.googleusercontent.com/NJ1Yz93X4DKMEssUnNt2upiTiSgSi6goIpU4ko7J2IIcUwVZc5p_XzgzXgzUNuqOUnyg"
      def send_interactive_greeting_menu(to)
        buttons = [
          { id: "CANCEL_ORDER", title: t("buttons.cancel_order") },
          { id: "CHANGE_ORDER", title: t("buttons.change_order") },
          { id: "MORE_ACTION", title: t("buttons.more_action") }
        ]

        send_buttons(
          to,
          body: t("greeting.welcome", shop_name: tenant.name),
          buttons: buttons,
          footer: t("greeting.footer", shop_name: tenant.name),
          image_link: HEADER_IMAGE_LINK
        )
      end

      def send_interactive_more_menu(to)
        buttons = [
          { id: "VIEW_CATALOG", title: t("buttons.view_catalog") },
          { id: "REQUEST_LEAVE", title: t("buttons.request_leave") },
          { id: "ORDER_BOOKING", title: t("buttons.order_booking") }
        ]
        send_buttons(
          to,
          body: t("greeting.welcome", shop_name: tenant.name),
          buttons: buttons,
          footer: t("greeting.footer", shop_name: tenant.name),
          image_link: HEADER_IMAGE_LINK
        )
      end
    end
  end
end
