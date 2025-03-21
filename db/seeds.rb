# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


Role.create!(name: "Admin")
Role.create!(name: "Candidate")

admin_role = Role.find_by(name: "Admin")
candidate_role = Role.find_by(name: "Candidate")

admin = User.create!(name: "Admin User", email: "admin@gmail.com", password: "passwordabc", role: admin_role)
candidate1 = User.create!(name: "Candidate One", email: "candidate1@gmail.com", password: "password123", role: candidate_role)
candidate2 = User.create!(name: "Candidate Two", email: "candidate2@gmail.com", password: "password456", role: candidate_role)

candidate1 = User.find_by(email: "candidate1@gmail.com") 
candidate2 = User.find_by(email: "candidate2@gmail.com") 

2.times do |i|
  candidate1.job_applications.create!(title: "Job Application #{i}", description: "Description for job application #{i}")
  candidate2.job_applications.create!(title: "Job Application #{i}", description: "Description for job application #{i}")
end