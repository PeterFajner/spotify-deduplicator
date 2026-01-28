module ApplicationHelper
  def format_duration(ms)
    return "—" unless ms
    total_seconds = ms / 1000
    minutes = total_seconds / 60
    seconds = total_seconds % 60
    "#{minutes}:#{seconds.to_s.rjust(2, '0')}"
  end

  def group_property_matches(group)
    names = group.map { |s| s.name.to_s.downcase.strip }.uniq
    artists_lists = group.map(&:artists_list)
    shared_artists = artists_lists.reduce(:&)
    durations = group.map(&:duration_ms).compact.uniq

    {
      name: names.size == 1,
      artist: shared_artists.any?,
      duration: durations.size == 1 && durations.first.present?
    }
  end

  # Name and artist and duration match (song very likely to be a duplicate)
  def full_match?(matches)
    matches[:name] && matches[:artist] && matches[:duration]
  end

  # Auto-select songs where name, artist, and duration all match
  def auto_select?(song, group, matches)
    return false unless full_match?(matches)
    oldest = group.min_by(&:id)
    song.id != oldest.id
  end
end
