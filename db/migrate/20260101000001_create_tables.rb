class CreateTables < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :email, null: false, index: { unique: true }
      t.string :password_digest, null: false
      t.boolean :centre, null: false, default: false
      t.timestamps
    end
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.string :kind, null: false
      t.string :skill, null: false
      t.text :details
      t.timestamps
    end
    create_table :matches do |t|
      t.references :offer, null: false, foreign_key: { to_table: :posts }
      t.references :request, null: false, index: { unique: true }, foreign_key: { to_table: :posts }
      t.datetime :completed_at
      t.timestamps
    end
  end
end
