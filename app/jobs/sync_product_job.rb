class SyncProductJob < ApplicationJob
  queue_as :default

  # action: :create, :update, :delete
  def perform(action:, catalog_id:, attrs: {}, product_id: nil)
    attrs[:price] = ((attrs[:price_in_rupees]).to_f * 100).to_i if attrs[:price_in_rupees]
    catalog = Catalog.find(catalog_id)
    service = Whatsapp::CatalogService.new(catalog.tenant)

    case action.to_sym
    when :create
      result = service.add_product(catalog_id: catalog.whatsapp_catalog_id, attrs: attrs)
      catalog.products.create!(name: attrs[:name], description: attrs[:description], price: attrs[:price], retailer_id: attrs[:retailer_id], currency: attrs[:currency], availability: attrs[:availability], image_url: attrs[:image_url], whatsapp_product_id: result["id"])
    when :update
      product = catalog.products.find(product_id)
      service.update_product(product_id: product.whatsapp_product_id, attrs: attrs)
      product.update!(attrs)
    when :delete
      product = catalog.products.find(product_id)
      service.delete_product(product_id: product.whatsapp_product_id)
      product.destroy!
    else
      raise ArgumentError, "Unsupported action: #{action}"
    end
  rescue => e
    Rails.logger.error("[SyncProductJob] Failed #{action} for catalog #{catalog_id} - #{e.class}: #{e.message}")
    raise
  end
end
