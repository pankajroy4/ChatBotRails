# frozen_string_literal: true

module Whatsapp
  module Handlers
    class BaseHandler
      include Whatsapp::InputValidator
      attr_reader :tenant, :from, :session, :messaging

      def initialize(tenant, from, session)
        @tenant = tenant
        @from = from
        @session = session
        @messaging = Whatsapp::MessagingService.new(tenant)
      end

      def handle_text(_text)
        if session.idle?
          session.show_menu! unless session.menu?
          messaging.send_interactive_greeting_menu(from)
          return
        end

        session.reset! rescue nil
        messaging.send_text(from,  Whatsapp::I18nService.t("responses.invalid_text"))
      end

      def handle_interactive_reply(_payload)
        messaging.send_text(from, Whatsapp::I18nService.t("responses.unknown_choice"))
      end

      protected

      def parse_indices(text)
        text.to_s.split(",").map(&:strip).reject(&:empty?).map(&:to_i)
      end

      def parse_quantities(text)
        text.to_s.split(",").map(&:strip).reject(&:empty?).map(&:to_f)
      end

      def ask_for_dates
        message = <<~MSG
          #{Whatsapp::I18nService.t("date_prompt.body")}

          #{Whatsapp::I18nService.t("date_prompt.single_date")}

          #{Whatsapp::I18nService.t("date_prompt.range_date")}
        MSG
        messaging.send_text(from, message.strip)
      end
    end
  end
end
