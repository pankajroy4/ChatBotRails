class SyncCatalogJob < ApplicationJob
  queue_as :default

  def perform(action:, tenant_id:, attrs: {}, catalog_id: nil)
    tenant = Tenant.find(tenant_id)
    service = Whatsapp::CatalogService.new(tenant)

    case action.to_sym
    when :create
      result = service.create_catalog(name: attrs[:name], vertical: attrs[:vertical] || "commerce")
      Catalog.create!(
        tenant: tenant,
        name: attrs[:name],
        # vertical: attrs[:vertical] || "commerce",
        whatsapp_catalog_id: result["id"],
      )
    when :update
      catalog = Catalog.find(catalog_id)
      service.update_catalog(catalog_id: catalog.whatsapp_catalog_id, attrs: attrs)
      catalog.update!(attrs)
    when :delete
      catalog = Catalog.find(catalog_id)
      service.delete_catalog(catalog_id: catalog.whatsapp_catalog_id)
      catalog.destroy!
    else
      raise ArgumentError, "Unsupported action: #{action}"
    end
  rescue => e
    Rails.logger.error("[SyncCatalogJob] Failed #{action} for tenant #{tenant_id} - #{e.class}: #{e.message}")
    raise
  end
end
