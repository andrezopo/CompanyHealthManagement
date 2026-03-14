class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name, null: false
      t.string :cnpj, null: false

      t.timestamps
    end
    add_index :companies, :cnpj, unique: true
  end
end
