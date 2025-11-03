class CreateCatalogs < ActiveRecord::Migration[8.0]
  def change
    create_table :catalogs do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :name
      t.string :whatsapp_catalog_id

      t.timestamps
    end
    add_index :catalogs, :whatsapp_catalog_id
  end
end
