class Song < ApplicationRecord
  validates :spotify_id, presence: true, uniqueness: { scope: :user_id }

  def artists_list
    artist.to_s.split(", ").map(&:strip).map(&:downcase)
  end

  # Does this song match a different one? Must share two of: name, artist (at least one), duration
  #
  # +other+ - Song object
  def matches?(other)
    same_name = name.to_s.downcase.strip == other.name.to_s.downcase.strip
    shared_artist = (artists_list & other.artists_list).any?
    same_duration = duration_ms.present? && other.duration_ms.present? && duration_ms == other.duration_ms

    (same_name && shared_artist) ||
      (same_name && same_duration) ||
      (shared_artist && same_duration)
  end

  # Group songs into potential duplicates
  def self.find_duplicate_groups(scope = all)
    songs = scope.to_a
    visited = Set.new
    groups = []

    songs.each_with_index do |song, i|
      next if visited.include?(song.id)

      group = [ song ]
      songs[(i + 1)..].each do |other|
        next if visited.include?(other.id)
        if group.any? { |member| member.matches?(other) }
          group << other
          visited << other.id
        end
      end

      if group.size > 1
        visited << song.id
        groups << group
      end
    end

    groups
  end
end
