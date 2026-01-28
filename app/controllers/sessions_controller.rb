class SessionsController < ApplicationController
  def create
    spotify_user = RSpotify::User.new(request.env["omniauth.auth"])
    session[:spotify_user] = spotify_user.to_hash
    redirect_to songs_path
  end

  def destroy
    session.delete(:spotify_user)
    redirect_to root_path
  end
end
