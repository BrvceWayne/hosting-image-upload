puts "Cleaning database..."
Booking.destroy_all
Room.destroy_all
Hotel.destroy_all

puts "Creating hotels..."
hotel1 = Hotel.create!(name: "Le Grand Hôtel", address: "123 rue de Paris, 75001 Paris")
hotel2 = Hotel.create!(name: "Hôtel de la Plage", address: "45 boulevard de la Mer, 06400 Nice")

puts "Creating rooms..."
Room.create!(capacity: 2, daily_price: 100, hotel: hotel1)
Room.create!(capacity: 4, daily_price: 180, hotel: hotel1)
Room.create!(capacity: 1, daily_price: 75, hotel: hotel1)

Room.create!(capacity: 2, daily_price: 120, hotel: hotel2)
Room.create!(capacity: 3, daily_price: 150, hotel: hotel2)

puts "Done! Created #{Hotel.count} hotels and #{Room.count} rooms."
