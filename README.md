# README

This README would normally document whatever steps are necessary to get the
application up and running.

Create a Rails backend application where users can be managed with the following requirements:
A User model with attributes: name, email, and password.
Password must be at least 6 characters long.
Email must be properly validated.
A Role association for user roles (e.g., Admin, Candidate).
A JobApplication model associated with users.
Tasks:
Data Seeding via Rails Console (rails c)
Create an admin user.
Create two users with the role of "Candidate," each having two associated job applications.
API Endpoint using Jbuilder
An API to retrieve user details along with their job applications.
Admins can access all users and job applications.
Candidates can only access their own data.
Role-Based Access Control (RBAC) using Policies
Implement authorization to restrict access based on roles.


<!-- pratiksha.palkar@roxiler.com -->

Things you may want to cover:

* Ruby version

ruby 3.4.2 
Rails 8.0.2

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

rails db:migrate
run rails db:seed

get data by users id 
 curl -X GET http://localhost:3000/users/:id
 eg  curl -X GET http://localhost:3000/users/1

get data users name and password

 curl -X GET "http://localhost:3000/get_job_data?email=<--->&password=<--->d"
 curl -X GET "http://localhost:3000/get_job_data?email=admin@gmail.com&password=passwordabc"


