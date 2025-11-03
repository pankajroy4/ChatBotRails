module Whatsapp
  class MessageDispatcherService
    def self.call(tenant, message)
      msg_id = message["id"]
      from = message["from"]

      return unless msg_id && from

      Whatsapp::DedupService.process_once(tenant.id, msg_id) do
        normalized_message = normalize_message(message)

        RouterService.call(tenant: tenant, from: from, message: normalized_message)
      end
    rescue => e
      Rails.logger.error("[Whatsapp::MessageDispatcherService] #{e.class}: #{e.message}")
      Whatsapp::ErrorHandler.handle(tenant, from, e)
    end

    private_class_method

    def self.normalize_message(message)
      case message["type"]
      when "text"
        {
          "type" => "text",
          "text" => { "body" => message.dig("text", "body").to_s.strip }
        }
      when "interactive"
        normalize_interactive(message)
      when "button"
        {
          "type" => "interactive",
          "interactive" => {
            "type" => "button_reply",
            "button_reply" => {
              "id" => message.dig("button", "payload"),
              "title" => message.dig("button", "text")
            }
          }
        }
      else
        { "type" => "unknown" }
      end
    end

    def self.normalize_interactive(message)
      interactive = message["interactive"]

      case interactive["type"]
      when "button_reply"
        id = interactive.dig("button_reply", "id")

        if %w[SHIFT_MORNING SHIFT_EVENING SHIFT_BOTH].include?(id)
          shift_map = { "SHIFT_MORNING" => "morning", "SHIFT_EVENING" => "evening", "SHIFT_BOTH" => "both" }
          { "type" => "text", "text" => { "body" => shift_map[id] } }
        else
          message
        end
      when "list_reply"
        message
      else
        message
      end
    end
  end
end
