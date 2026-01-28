# Spotify Deduplicator

This app scans your Spotify library for potential duplicates and lets you delete them.

# Installation

This is a Ruby on Rails app, intended to be run locally.

1. Get a Spotify app token. As of December 2025, Spotify is no longer issuing new ones.
2. In the management dashboard for your Spotify app:
  1. Whitelist your email.
  2. Add `http://127.0.0.1:3000/auth/spotify/callback` as a redirect URL. Other localhost-equivalent IPs will also work, but `localhost` will not.
3. Copy `.env.example` to `.env` and fill in your Spotify app and account information.
4. Run the setup script: `bin/setup`
5. Start the development server: `bin/rails server`
6. Visit `http://127.0.0.1` (this should match your redirect URL that you set above) and login with Spotify.


# Screenshots

<img width="1254" height="1020" alt="Screenshot 2026-01-28 at 16 24 42" src="https://github.com/user-attachments/assets/95d625e7-3344-462f-b1d7-f4242babdb97" />
<img width="1229" height="888" alt="Screenshot 2026-01-28 at 16 24 58" src="https://github.com/user-attachments/assets/79b625cf-56f9-41ee-9bf3-db340854da3b" />
