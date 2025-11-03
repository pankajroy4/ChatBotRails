class Api::V1::Admin::ProductsController < ApplicationController
  before_action :set_tenant, :set_catalog
  before_action :set_product, only: [ :edit, :update, :destroy ]

  def index
    @tenant = Tenant.find(params[:tenant_id])
    @products = @catalog.products.order(created_at: :desc)
  end

  def new
    @product = Product.new
  end


  def edit
  end

  def create
    @tenant = Tenant.find(params[:tenant_id])
    attrs = product_params.to_h
    SyncProductJob.perform_later(action: :create, catalog_id: @catalog.id, attrs: attrs)

    redirect_to api_v1_admin_tenant_catalog_products_path(@tenant, @catalog),
                notice: "Product creation queued."
  end

  def update
    SyncProductJob.perform_later(action: :update, catalog_id: @catalog.id, product_id: @product.id, attrs: product_params.to_h)

    redirect_to api_v1_admin_tenant_catalog_products_path(@tenant, @catalog),
                notice: "Product update queued."
  end

  def destroy
    SyncProductJob.perform_later(action: :delete, catalog_id: @catalog.id, product_id: @product.id)

    redirect_to api_v1_admin_tenant_catalog_products_path(@tenant, @catalog),
                notice: "Product deletion queued."
  end

  private

  def set_catalog
    @catalog = @tenant.catalogs.find(params[:catalog_id])
  end

  def set_product
    @product = @catalog.products.find(params[:id])
  end

  def set_tenant
    @tenant = Tenant.find(params[:tenant_id])
  end

  def product_params
    params.require(:product).permit(:name, :description, :price_in_rupees, :price, :currency, :availability, :image_url, :retailer_id)
  end
end
