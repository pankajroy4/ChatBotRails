require "sidekiq/web"
Rails.application.routes.draw do
  root "api/v1/admin/tenants#index"
  namespace :api do
    namespace :v1 do
      post "/webhook", to: "webhooks#receive"
      get "/webhook", to: "webhooks#verify"

      namespace :admin do
        resources :tenants do
          resources :catalogs do
            resources :products
            collection do
              get :link_catalog_form, path: "link_catalog"
              post :link_catalog, path: "link_catalog"
            end
          end
        end
      end
    end
  end

  mount Sidekiq::Web => "/sidekiq"
end
