# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Appointment.destroy_all
User.destroy_all

User.create!(
  name: "Dr Martin",
  email: "martin@doc.com",
  password: "123456",
  role: "doctor",
  specialty: "Cardiologue",
  price: 50,
  phone: "0600000001"
)

User.create!(
  name: "Dr Dupont",
  email: "dupont@doc.com",
  password: "123456",
  role: "doctor",
  specialty: "Généraliste",
  price: 25,
  phone: "0600000002"
)

User.create!(
  name: "Alice",
  email: "alice@test.com",
  password: "123456",
  role: "patient"
)

# Récupère les users déjà créés
patient = User.find_by(email: "alice@test.com")
doc1 = User.find_by(email: "dupont@doc.com")

Appointment.create!(
  user: patient,
  doctor: doc1,
  date: DateTime.now + 2.days,
  motif: "Douleurs thoraciques",
  age: 35
)

puts "✅ #{Appointment.count} RDV créés"
puts "✅ #{User.doctors.count} docteurs créés"
puts "✅ #{User.patients.count} patients créés"
