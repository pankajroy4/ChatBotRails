# frozen_string_literal: true

module Whatsapp
  class ErrorHandler
    def self.handle(tenant, from, error)
      begin
        session = Session.find_or_create_by!(tenant: tenant, phone: from)
        session.reset! rescue nil

         Whatsapp::I18nService.with_locale(session.locale) do
          Whatsapp::MessagingService.new(tenant).send_text(
            from,
            Whatsapp::I18nService.t("responses.unknown_choice")
          )
         end
      rescue => e
        Rails.logger.error("[Whatsapp::ErrorHandler] Recovery failed: #{e.message}")
      end
    end
  end
end
