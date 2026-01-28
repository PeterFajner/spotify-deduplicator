class AddUserIdToSongs < ActiveRecord::Migration[8.1]
  def change
    add_column :songs, :user_id, :string
  end
end
