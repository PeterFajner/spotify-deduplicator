class SongsController < ApplicationController
  def index
    if session[:spotify_user]
      @spotify_user = RSpotify::User.new(session[:spotify_user])
      @liked_songs = @spotify_user.saved_tracks(limit: 50)
    end
  end
end
