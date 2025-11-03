# =================== app/services/whatsapp/signature_verifier_service.rb ======================
class Whatsapp::SignatureVerifierService
  def self.call(payload, signature_header, phone_number_id:)
    return false if signature_header.blank? || payload.blank? || phone_number_id.blank?

    begin
      tenant = Tenant.find_by(phone_number_id: phone_number_id)
      unless tenant
        WHATSAPP_LOGGER.warn("[SignatureVerifierService] No tenant found for phone_number_id=#{phone_number_id}")
        return false
      end

      secret = tenant.app_secret
      if secret.blank?
        WHATSAPP_LOGGER.warn("[SignatureVerifierService] Missing app_secret for tenant #{tenant.id}")
        return false
      end

      scheme, signature = signature_header.split("=", 2)
      return false unless scheme == "sha256" && signature.present?

      digest = OpenSSL::HMAC.hexdigest("sha256", secret, payload)

      # constant-time comparison to prevent timing attacks
      ActiveSupport::SecurityUtils.secure_compare(digest, signature)
    rescue => e
      WHATSAPP_LOGGER.error("[SignatureVerifierService] Error: #{e.class} - #{e.message}")
      false
    end
  end
end
