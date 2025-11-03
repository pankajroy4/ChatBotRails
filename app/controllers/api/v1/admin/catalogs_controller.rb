class Api::V1::Admin::CatalogsController < ApplicationController
  before_action :set_tenant
  before_action :set_catalog, only: [ :edit, :update, :destroy ]

  def index
    @catalogs = @tenant.catalogs.order(created_at: :desc)
  end

  def new
    @catalog = @tenant.catalogs.build
  end

  def edit
  end

  def create
    name = params.require(:catalog).permit(:name)[:name]
    SyncCatalogJob.perform_later(action: :create, tenant_id: @tenant.id, attrs: { name: name })

    redirect_to api_v1_admin_tenant_catalogs_path(@tenant),
                notice: "Catalog creation queued. It may take a few seconds to appear."
  end

  def update
    SyncCatalogJob.perform_later(action: :update, tenant_id: @tenant.id, catalog_id: @catalog.id, attrs: catalog_params.to_h)

    redirect_to api_v1_admin_tenant_catalogs_path(@tenant),
                notice: "Catalog update queued."
  end

  def destroy
    SyncCatalogJob.perform_later(action: :delete, tenant_id: @tenant.id, catalog_id: @catalog.id)

    redirect_to api_v1_admin_tenant_catalogs_path(@tenant),
                notice: "Catalog deletion queued."
  end

  def link_catalog_form
    @catalogs = @tenant.catalogs
  end

  def link_catalog
    catalog_id = params.require(:link).permit(:catalog_id)[:catalog_id]
    LinkCatalogJob.perform_later(@tenant.id, catalog_id)

    redirect_to api_v1_admin_tenant_catalogs_path(@tenant), notice: "Linking catalog queued. You'll be notified on completion."
  end

  private

  def set_tenant
    @tenant = Tenant.find(params[:tenant_id])
  end

  def set_catalog
    @catalog = @tenant.catalogs.find(params[:id])
  end

  def catalog_params
    params.require(:catalog).permit(:name)
  end
end
