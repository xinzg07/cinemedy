class AddQuestionLabelToTags < ActiveRecord::Migration[8.1]
  def change
    add_column :tags, :question_label, :string
  end
end
