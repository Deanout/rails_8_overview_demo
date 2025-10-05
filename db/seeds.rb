# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

user = User.create!(email: "dean@example.com",
                    password: "password",
                    password_confirmation: "password",
                    username: "dean",
                    role: :admin)

require "faker"

puts "Creating 50 posts..."

50.times do
  title = Faker::Hacker.say_something_smart.truncate(70, omission: "")
  body  = Array.new(6) { Faker::Lorem.paragraph(sentence_count: rand(3..7)) }.join("\n\n")

  Post.create!(
    title: title,
    body:  body,
    user: user,
    created_at: Faker::Time.between(from: 60.days.ago, to: Time.current),
    updated_at: Time.current
  )
end

puts "Done."
