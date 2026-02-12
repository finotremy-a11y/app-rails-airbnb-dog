# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

puts "Cleaning database..."
Stroll.destroy_all
Dog.destroy_all
Dogsitter.destroy_all
City.destroy_all

puts "Creating cities..."
cities = []
10.times do
  cities << City.create(city_name: Faker::Address.city)
end

puts "Creating dogs and dogsitters per city..."
dogs = []
dogsitters = []

cities.each do |city|
  # 3 à 6 dogs par ville
  rand(3..6).times do
    dogs << Dog.create(
      name: Faker::Creature::Dog.name,
      race: Faker::Creature::Dog.breed,
      city: city
    )
  end

  # 2 à 4 dogsitters par ville
  rand(2..4).times do
    dogsitters << Dogsitter.create(
      first_name: Faker::Name.first_name,
      last_name: Faker::Name.last_name,
      city: city
    )
  end
end

puts "Creating strolls..."
50.times do
  city = cities.sample

  city_dogs = dogs.select { |d| d.city == city }
  city_sitters = dogsitters.select { |s| s.city == city }

  next if city_dogs.empty? || city_sitters.empty?

  Stroll.create(
    date: Faker::Time.forward(days: 10, period: :day),
    dog: city_dogs.sample,
    dogsitter: city_sitters.sample,
    city: city
  )
end

puts "Done! 🌱"
