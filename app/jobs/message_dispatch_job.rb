class MessageDispatchJob < ApplicationJob
  def perform(tenant_id, message)
    tenant = Tenant.find_by(id: tenant_id)
    begin
      unless tenant
        WHATSAPP_LOGGER.warn("[MessageDispatchJob] Tenant id=#{tenant_id} not found")
        return
      end

      Whatsapp::MessageDispatcherService.call(tenant, message)
    rescue => e
      WHATSAPP_LOGGER.error("[MessageDispatchJob] Error: #{e.class} - #{e.message} - #{e.backtrace}")
    end
  end
end
