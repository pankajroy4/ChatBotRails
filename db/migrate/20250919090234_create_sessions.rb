class CreateSessions < ActiveRecord::Migration[8.0]
  def change
    create_table :sessions do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :phone
      t.string :locale, default: "en"
      t.string :state, default: "idle"
      t.jsonb :data, default: {}

      t.timestamps
    end
  end
end
