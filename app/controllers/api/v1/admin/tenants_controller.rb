module Api
  module V1
    module Admin
      class TenantsController < ApplicationController
        before_action :set_tenant, only: [ :edit, :update, :destroy, :show ]

        def index
          @tenants = Tenant.all
        end

        def show
          @tenant = Tenant.find_by(id: params[:id])
        end

        def new
          @tenant = Tenant.new
        end

        def create
          @tenant = Tenant.new(tenant_params)
          if @tenant.save
            redirect_to api_v1_admin_tenants_path, notice: "Tenant created successfully."
          else
            render :new, status: :unprocessable_entity
          end
        end

        def edit; end

        def update
          if @tenant.update(tenant_params)
            redirect_to api_v1_admin_tenants_path, notice: "Tenant updated successfully."
          else
            render :edit, status: :unprocessable_entity
          end
        end

        def destroy
          @tenant.destroy
          redirect_to api_v1_admin_tenants_path, notice: "Tenant deleted."
        end

        private

        def set_tenant
          @tenant = Tenant.find(params[:id])
        end

        def tenant_params
          params.require(:tenant).permit(:name, :business_id, :app_id, :app_secret, :waba_id, :phone_number_id, :access_token, :webhook_verify_token)
        end
      end
    end
  end
end
