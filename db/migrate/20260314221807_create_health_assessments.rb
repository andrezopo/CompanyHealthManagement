class CreateHealthAssessments < ActiveRecord::Migration[8.1]
  def change
    create_table :health_assessments do |t|
      t.references :employee, null: false, foreign_key: true
      # assessed_by aponta para users (técnico que preencheu os exames)
      t.references :assessed_by, null: false, foreign_key: { to_table: :users }
      t.datetime :completed_at

      t.timestamps
    end
  end
end
