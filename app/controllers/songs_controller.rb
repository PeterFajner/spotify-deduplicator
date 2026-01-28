class SongsController < ApplicationController
  def index
    @songs = current_user_songs
    @duplicate_groups = Song.find_duplicate_groups(@songs)
    duplicate_ids = @duplicate_groups.flatten.map(&:id).to_set
    @remaining_songs = @songs.reject { |s| duplicate_ids.include?(s.id) }
  end

  def fetch
    unless session[:spotify_user]
      redirect_to root_path, alert: "Please login first"
      return
    end

    spotify_user = RSpotify::User.new(session[:spotify_user])
    uid = spotify_user_id
    offset = 0

    loop do
      batch = spotify_user.saved_tracks(limit: 50, offset: offset)
      break if batch.empty?

      records = batch.map do |track|
        {
          spotify_id: track.id,
          user_id: uid,
          name: track.name,
          artist: track.artists.map(&:name).join(", "),
          album: track.album.name,
          duration_ms: track.duration_ms,
          popularity: track.popularity,
          explicit: track.explicit,
          preview_url: track.preview_url,
          uri: track.uri,
          external_url: track.external_urls["spotify"],
          album_image_url: track.album.images.first&.dig("url"),
          track_number: track.track_number,
          disc_number: track.disc_number
        }
      end
      Song.upsert_all(records, unique_by: [ :spotify_id, :user_id ])

      offset += 50
      sleep 0.1
    end

    redirect_to songs_path, notice: "Fetched #{current_user_songs.count} songs"
  end

  def bulk_delete
    unless session[:spotify_user]
      redirect_to root_path, alert: "Please login first"
      return
    end

    ids = params[:song_ids] || []
    songs = current_user_songs.where(id: ids)
    spotify_ids = songs.pluck(:spotify_id).compact

    if spotify_ids.any?
      spotify_user = RSpotify::User.new(session[:spotify_user])
      spotify_ids.each_slice(50) do |batch|
        tracks = RSpotify::Track.find(batch)
        spotify_user.remove_tracks!(tracks) if tracks.any?
      end
    end

    count = songs.destroy_all.size
    redirect_to songs_path, notice: "Removed #{count} songs from your library"
  end

  def clear
    current_user_songs.destroy_all
    redirect_to songs_path, notice: "All songs cleared"
  end

  private

  def spotify_user_id
    session.dig(:spotify_user, "id")
  end

  def current_user_songs
    Song.where(user_id: spotify_user_id)
  end
end
