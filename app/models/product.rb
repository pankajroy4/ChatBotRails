class Product < ApplicationRecord
  # Virtual attribute for price in rupees
  attribute :price_in_rupees, :decimal
  belongs_to :catalog

  validates :name, :whatsapp_product_id, :retailer_id, :price, presence: true

  def price_in_rupees
    price ? (price.to_f / 100).round(2) : nil
  end
end
