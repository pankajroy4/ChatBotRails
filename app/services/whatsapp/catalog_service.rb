class Whatsapp::CatalogService
  GRAPH_BASE = "https://graph.facebook.com/v23.0"
  BUSINESS_ID = "796304380013286" # Business Manager ID

  CATALOG_API_TOKEN = "EAAU5YcWjogUBPqSi5gjSWtqNwUM43hqXEXdYSVZB9S0PvQj63J4ljL7RZA8DivMOwkFecfgJocZA8EMNVYS7RMMftg54Aj3MTWYkMhCbtROMqxXMvzD5Q2ekFDmutAV29MMaErxOZCCqRGQ4zOZAvNJctBW4CiBun8SzOIYMaZBtuOOUSNTd7OHTN6nywEoltcY11gHzDuxqBnEotMflGdgn6ZBRn5lg9SqDKYidnsW"


  # system _user = "EAAU5YcWjogUBPgZBarnrFs2odnbM7PYZB81nPyLpS6UQXLa1L11pcE63ncv5Dr7qrWUd2EnzojZCI48fDIHBVqjgRjRGYFkve8kxRkpST6KMWvXpWFN6ojvpT4NKd77ebHk2f4mgH8x5MEAAuJtMSEXAhdTzpANFkdNdON3r8aZCVwjaQca76ypj4QMTzfTrPdcGWVfTZBcRZA6tptDUmx6n4QZABqu4NTKZCORMeeZAh"
  def initialize(tenant)
    @tenant = tenant
    @catalog_headers = { "Authorization" => "Bearer #{CATALOG_API_TOKEN}" }
  end

  def create_catalog(name:, vertical: "commerce")
    url = "#{GRAPH_BASE}/#{BUSINESS_ID}/owned_product_catalogs"
    response = HTTParty.post(url, headers: @catalog_headers, body: { name:, vertical: })
    raise_api_error(response, "create_catalog") unless response.success?
    response.parsed_response
  end

  def update_catalog(catalog_id:, attrs:)
    url = "#{GRAPH_BASE}/#{catalog_id}"
    response = HTTParty.post(url, headers: @catalog_headers, body: attrs)
    raise_api_error(response, "update_catalog") unless response.success?
    response.parsed_response
  end

  def delete_catalog(catalog_id:)
    url = "#{GRAPH_BASE}/#{catalog_id}"
    response = HTTParty.delete(url, headers: @catalog_headers)
    raise_api_error(response, "delete_catalog") unless response.success?
    response.parsed_response
  end

  def add_product(catalog_id:, attrs:)
    url = "#{GRAPH_BASE}/#{catalog_id}/products"
    response = HTTParty.post(url, headers: @catalog_headers, body: attrs)
    raise_api_error(response, "add_product") unless response.success?
    response.parsed_response
  end

  def update_product(product_id:, attrs:)
    url = "#{GRAPH_BASE}/#{product_id}"
    response = HTTParty.post(url, headers: @catalog_headers, body: attrs)
    raise_api_error(response, "update_product") unless response.success?
    response.parsed_response
  end

  def delete_product(product_id:)
    url = "#{GRAPH_BASE}/#{product_id}"
    response = HTTParty.delete(url, headers: @catalog_headers)
    raise_api_error(response, "delete_product") unless response.success?
    response.parsed_response
  end

  def link_catalog(catalog_id:)
    unlink_existing_catalog(catalog_id: catalog_id)
    url = "#{GRAPH_BASE}/#{@tenant.waba_id}/product_catalogs"
    response = HTTParty.post(url, headers: @catalog_headers, body: { catalog_id: catalog_id })
    raise_api_error(response, "link_catalog") unless response.success?
    response.parsed_response
  end

  def unlink_catalog(catalog_id:)
    url = "#{GRAPH_BASE}/#{@tenant.waba_id}/product_catalogs"
    response = HTTParty.delete(url, headers: @catalog_headers, body: { catalog_id: catalog_id })
    raise_api_error(response, "unlink_catalog") unless response.success?
    response.parsed_response
  end

  def current_catalog
    url = "#{GRAPH_BASE}/#{@tenant.waba_id}/product_catalogs"
    response = HTTParty.get(url, headers: @catalog_headers)
    raise_api_error(response, "current_catalog") unless response.success?
    (response.parsed_response["data"] || []).first
  end

  private

  def unlink_existing_catalog(catalog_id:)
    current = current_catalog
    return unless current
    unlink_catalog(catalog_id: current["id"]) if current["id"].to_s != catalog_id.to_s
  end

  def raise_api_error(response, action)
    Rails.logger.error("[WhatsApp Catalog API Error][#{action}] #{response.code} #{response.body}")
    raise StandardError, "WhatsApp API failed in #{action}: #{response.code}"
  end
end
