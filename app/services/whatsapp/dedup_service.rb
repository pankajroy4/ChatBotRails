class Whatsapp::DedupService
  TTL_SECONDS = 2.days.to_i

  def self.process_once(tenant_id, message_id)
    key = "whatsapp:#{tenant_id}:msg:#{message_id}"
    inserted = $redis.set(key, "1", nx: true, ex: TTL_SECONDS)

    if inserted
      yield
    else
      Rails.logger.info("\n***** Duplicate message #{message_id} skipped *****")
      WHATSAPP_LOGGER.info("***** [WhatsApp - #{tenant_id}] Response: #{message_id} *****\n")
    end
  end
end
