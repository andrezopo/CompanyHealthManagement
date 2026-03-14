class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string  :email,           null: false
      t.string  :password_digest, null: false
      t.integer :role,            null: false, default: 0
      t.string  :name,            null: false
      # doctor não pertence a nenhuma empresa; company_id é opcional
      t.references :company, foreign_key: true

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
