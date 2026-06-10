class AddPracticeToUsers < ActiveRecord::Migration[7.2]
  def change
    add_reference :users, :practice, foreign_key: true, null: true
  end
end
