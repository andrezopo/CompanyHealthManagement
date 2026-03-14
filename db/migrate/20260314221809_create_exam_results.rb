class CreateExamResults < ActiveRecord::Migration[8.1]
  def change
    create_table :exam_results do |t|
      t.references :health_assessment, null: false, foreign_key: true
      t.string :exam_key
      t.decimal :value
      t.string :unit
      t.integer :score

      t.timestamps
    end
  end
end
