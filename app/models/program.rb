module Program
  DAYS = {
    "friday" => ["Friday", "Jan 8"],
    "saturday" => ["Saturday", "Jan 9"],
    "sunday" => ["Sunday", "Jan 10"]
  }.freeze

  FILMS = [
    {
      slug: "last-light", title: "The Last Light", genre: "Drama", runtime: "94 min",
      still_alt: "A lighthouse with a glowing lantern above a slate-blue sea at dusk",
      summary: "A lighthouse keeper on her final shift waits for a ferry that may never arrive.",
      times: { "friday" => %w[16:10 20:30], "saturday" => %w[13:10 18:20], "sunday" => %w[14:40 19:30] }
    },
    {
      slug: "paper-city", title: "Paper City", genre: "Documentary", runtime: "82 min",
      still_alt: "A red steel stairway beside a green train at an elevated station",
      summary: "An archivist follows a trail of handmade maps through a city whose streets are changing.",
      times: { "friday" => %w[15:20 19:45], "saturday" => %w[15:10 20:00], "sunday" => %w[13:45 18:00] }
    },
    {
      slug: "blue-orchard", title: "The Blue Orchard", genre: "Drama", runtime: "108 min",
      still_alt: "A person in a blue coat walking through an orchard in bloom",
      summary: "A daughter returns to the family orchard as the trees start to bloom.",
      times: { "friday" => %w[18:40 21:15], "saturday" => %w[17:35 20:50], "sunday" => %w[16:25 19:05] }
    }
  ].freeze

  def self.film(slug)
    FILMS.find { |film| film.fetch(:slug) == slug }
  end
end
