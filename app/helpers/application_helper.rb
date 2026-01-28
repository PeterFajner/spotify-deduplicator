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
end
