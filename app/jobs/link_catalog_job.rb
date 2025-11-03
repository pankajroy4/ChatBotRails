class LinkCatalogJob < ApplicationJob
  queue_as :default

  def perform(tenant_id, whatsapp_catalog_id)
    tenant = Tenant.find(tenant_id)
    service = Whatsapp::CatalogService.new(tenant)
    # This performs the API call: POST /{waba_id}/catalogs with body { catalog_id }
    service.link_catalog(catalog_id: whatsapp_catalog_id)

    # Optionally store the association in DB - you may want to mark catalog as linked:
    cat = Catalog.find_by(tenant: tenant, whatsapp_catalog_id: whatsapp_catalog_id)
    if cat
      cat.update!(linked: true) if cat.respond_to?(:linked)
    end
  rescue => e
    Rails.logger.error("[LinkCatalogJob] failed: #{e.class}: #{e.message}")
    # optionally notify tenant or admin
    raise
  end
end
