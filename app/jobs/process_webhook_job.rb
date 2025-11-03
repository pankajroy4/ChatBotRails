class ProcessWebhookJob < ApplicationJob
  def perform(raw_post)
    body = JSON.parse(raw_post)
    Whatsapp::WebhookProcessorService.call(body)
  rescue JSON::ParserError => e
    WHATSAPP_LOGGER.error("[ProcessWebhookJob] Invalid JSON: #{e.message}")
  rescue => e
    WHATSAPP_LOGGER.error("[ProcessWebhookJob] Error: #{e.class} - #{e.message} - #{e.backtrace}")
  end
end
