class Catalog < ApplicationRecord
  belongs_to :tenant
  has_many :products, dependent: :destroy

  validates :name, presence: true
  validates :whatsapp_catalog_id, presence: true
end
