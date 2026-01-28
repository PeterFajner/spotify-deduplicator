class CreateSongs < ActiveRecord::Migration[8.1]
  def change
    create_table :songs do |t|
      t.string :spotify_id
      t.string :name
      t.string :artist
      t.string :album

      t.timestamps
    end
  end
end
