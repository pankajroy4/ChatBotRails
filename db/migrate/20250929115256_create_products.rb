class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.references :catalog, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.integer :price, null: false           # in smallest unit (paise)
      t.string :currency
      t.string :availability, default: "in stock"
      t.string :image_url
      t.string :whatsapp_product_id
      t.string :retailer_id

      t.timestamps
    end
    add_index :products, :whatsapp_product_id
  end
end
