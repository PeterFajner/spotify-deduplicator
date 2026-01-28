class SongsController < ApplicationController
  def index
    @songs = Song.all
    @duplicate_groups = Song.find_duplicate_groups
    duplicate_ids = @duplicate_groups.flatten.map(&:id).to_set
    @remaining_songs = @songs.reject { |s| duplicate_ids.include?(s.id) }
  end

  def fetch
    unless session[:spotify_user]
      redirect_to root_path, alert: "Please login first"
      return
    end

    spotify_user = RSpotify::User.new(session[:spotify_user])
    offset = 0

    loop do
      batch = spotify_user.saved_tracks(limit: 50, offset: offset)
      break if batch.empty?

      batch.each do |track|
        Song.find_or_create_by(spotify_id: track.id) do |song|
          song.name = track.name
          song.artist = track.artists.map(&:name).join(", ")
          song.album = track.album.name
          song.duration_ms = track.duration_ms
          song.popularity = track.popularity
          song.explicit = track.explicit
          song.preview_url = track.preview_url
          song.uri = track.uri
          song.external_url = track.external_urls["spotify"]
          song.album_image_url = track.album.images.first&.dig("url")
          song.track_number = track.track_number
          song.disc_number = track.disc_number
        end
      end

      offset += 50
      sleep 0.1
    end

    redirect_to songs_path, notice: "Fetched #{Song.count} songs"
  end

  def clear
    Song.destroy_all
    redirect_to songs_path, notice: "All songs cleared"
  end
end
