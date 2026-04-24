require 'faker'

City.destroy_all
Doctor.destroy_all
Patient.destroy_all
Appointment.destroy_all
Specialty.destroy_all

10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

cities = City.all

10.times do
  Doctor.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    zip_code: Faker::Address.zip_code,
    city: cities.sample
  )
end

10.times do
  Patient.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    city: cities.sample
  )
end

5.times do
  Specialty.create!(name: Faker::Job.field)
end

Doctor.all.each do |doctor|
  doctor.specialties << Specialty.all.sample(2)
end

20.times do
  Appointment.create!(
    date: Faker::Time.forward(days: 30),
    doctor: Doctor.all.sample,
    patient: Patient.all.sample,
    city: cities.sample
  )
end