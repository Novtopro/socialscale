puts "Seeding database..."

creators_data = [
  { name: "Emma Johnson", email: "emma.johnson@example.com" },
  { name: "Liam Chen", email: "liam.chen@example.com" },
  { name: "Sofia Rodriguez", email: "sofia.rodriguez@example.com" },
  { name: "Marcus Thompson", email: "marcus.thompson@example.com" },
  { name: "Aisha Patel", email: "aisha.patel@example.com" },
  { name: "Jake Morrison", email: "jake.morrison@example.com" },
  { name: "Yuki Tanaka", email: "yuki.tanaka@example.com" }
]

content_data = {
  "instagram" => {
    titles: [
      "Summer Vibes Collection", "Behind the Scenes", "Product Unboxing",
      "Morning Routine", "OOTD Inspiration", "Skincare Haul", "Sunset Session"
    ],
    base_url: "https://www.instagram.com/p"
  },
  "tiktok" => {
    titles: [
      "Dance Challenge", "Life Hack You Need", "Day in My Life",
      "Recipe Tutorial", "Trend Alert", "Get Ready With Me", "POV Skit"
    ],
    base_url: "https://www.tiktok.com/@user/video"
  },
  "youtube" => {
    titles: [
      "Full Product Review", "Weekly Vlog", "Tutorial Series Ep.1",
      "Q&A With Fans", "Travel Diary", "Room Tour 2026", "What I Eat in a Day"
    ],
    base_url: "https://www.youtube.com/watch?v="
  }
}

providers = content_data.keys

creators_data.each do |data|
  creator = Creator.find_or_create_by!(email: data[:email]) do |c|
    c.name = data[:name]
  end

  rand(3..5).times do
    provider = providers.sample
    info = content_data[provider]
    title = info[:titles].sample

    Content.create!(
      creator: creator,
      title: title,
      social_media_url: "#{info[:base_url]}/#{SecureRandom.alphanumeric(11)}",
      social_media_provider: provider
    )
  end
end

Creator.find_each do |creator|
  Creator.reset_counters(creator.id, :contents)
end

puts "Created #{Creator.count} creators and #{Content.count} content records."
puts "Breakdown: #{Content.group(:social_media_provider).count.map { |k, v| "#{k.capitalize}: #{v}" }.join(', ')}"
