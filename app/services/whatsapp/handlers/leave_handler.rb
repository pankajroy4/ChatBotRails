# frozen_string_literal: true

module Whatsapp
  module Handlers
    class LeaveHandler < BaseHandler
      def start
        session.leave_request!
        ask_for_dates
      end

      def handle_text(text)
        if session.leave_request?
          ok, date_str = Whatsapp::InputValidator.validate_date_input(text)
          return messaging.send_text(from, date_str) unless ok

          # TODO: Do actual leaves validation.
          session.reset!
          messaging.send_text(from,  Whatsapp::I18nService.t("leave.confirmed", date: date_str))
        end
      end
    end
  end
end
