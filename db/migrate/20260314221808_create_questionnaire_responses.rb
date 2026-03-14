class CreateQuestionnaireResponses < ActiveRecord::Migration[8.1]
  def change
    create_table :questionnaire_responses do |t|
      t.references :health_assessment, null: false, foreign_key: true
      t.string :question_key
      t.string :answer_key
      t.integer :score

      t.timestamps
    end
  end
end
