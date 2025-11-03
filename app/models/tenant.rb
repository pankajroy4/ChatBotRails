class Tenant < ApplicationRecord
  has_many :sessions
  has_many :catalogs

  encrypts :access_token, deterministic: true
  encrypts :app_secret, deterministic: true
  encrypts :webhook_verify_token, deterministic: true

  validates :name, :phone_number_id, :access_token, :webhook_verify_token, presence: true

  validates :phone_number_id, uniqueness: true
end
