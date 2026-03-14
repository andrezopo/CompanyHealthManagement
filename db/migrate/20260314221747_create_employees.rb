class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :name
      t.string :cpf
      t.date :date_of_birth
      t.integer :sex
      t.string :department
      t.string :job_title
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
    add_index :employees, :cpf, unique: true
  end
end
