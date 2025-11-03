# =================== app/services/webhook_processor_service.rb ====================
class Whatsapp::WebhookProcessorService
  class InvalidPayloadError < StandardError; end

  def self.call(body)
    raise InvalidPayloadError unless body.is_a?(Hash) && body["entry"].present?

    body["entry"].each do |entry|
      tenant = Tenant.find_by(waba_id: entry["id"])
      unless tenant
        WHATSAPP_LOGGER.warn("[WebhookProcessor] Tenant not found for waba_id: #{entry["id"]}")
        next
      end

      changes = Array(entry["changes"])
      changes.each do |change|
        messages = Array(change.dig("value", "messages"))
        messages.each do |message|
          MessageDispatchJob.perform_later(tenant.id, message)
        end
      end
    end
  end
end
