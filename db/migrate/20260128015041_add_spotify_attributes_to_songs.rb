class AddSpotifyAttributesToSongs < ActiveRecord::Migration[8.1]
  def change
    add_column :songs, :duration_ms, :integer
    add_column :songs, :popularity, :integer
    add_column :songs, :explicit, :boolean
    add_column :songs, :preview_url, :string
    add_column :songs, :uri, :string
    add_column :songs, :external_url, :string
    add_column :songs, :album_image_url, :string
    add_column :songs, :track_number, :integer
    add_column :songs, :disc_number, :integer
  end
end
