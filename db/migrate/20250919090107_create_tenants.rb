class CreateTenants < ActiveRecord::Migration[8.0]
  def change
    create_table :tenants do |t|

      t.string :name, null: false
      t.string :business_id
      t.string :waba_id
      t.string :app_id
      t.string :phone_number_id, null: false
      t.string :access_token
      t.string :app_secret
      t.string :webhook_verify_token

      t.timestamps
    end
     add_index :tenants, :phone_number_id, unique: true
  end
end
