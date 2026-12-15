module ShowtimesHelper
  def screening_time(value)
    Time.strptime(value, "%H:%M").strftime("%-l:%M %p").downcase
  end
end
