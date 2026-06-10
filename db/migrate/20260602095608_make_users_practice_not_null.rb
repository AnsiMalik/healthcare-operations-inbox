class MakeUsersPracticeNotNull < ActiveRecord::Migration[7.2]
  
  def change
    change_column_null :users, :practice_id, false, Practice.first&.id
  end
end
