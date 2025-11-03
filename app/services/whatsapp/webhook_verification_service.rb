class Whatsapp::WebhookVerificationService
  def self.call(params)
    mode = params["hub.mode"]
    token = params["hub.verify_token"]
    challenge = params["hub.challenge"]

    return nil if mode.blank? || token.blank? || challenge.blank?

    tenant = Tenant.find_by(webhook_verify_token: token)
    return nil unless tenant.present?

    if mode == "subscribe" && ActiveSupport::SecurityUtils.secure_compare(token.to_s, tenant.webhook_verify_token.to_s)
      challenge
    else
      nil
    end
  rescue => e
    WHATSAPP_LOGGER.error("[WebhookVerificationService] Error: #{e.class} - #{e.message}")
    nil
  end
end
