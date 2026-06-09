# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Product.destroy_all

for i in 1..676 do
  new_product_title = "#{Faker::Emotion.noun} #{Faker::Commerce.product_name}"
  Product.find_or_create_by!(title: new_product_title, price: Faker::Commerce.price , stock_quantity: Faker::Number.number(digits: 2))
end