# This is a Rails app and we want to load all the files in the app 
# when running this code.  To do so, your current working directory
# should be the top-level directory (i.e. /workspace/your-app/) and then run:
# rails runner code-along/2-models.rb

# **************************
# DON'T CHANGE OR MOVE
Company.destroy_all
# **************************

# - Insert, read, update, and delete rows in companies table
#   (i.e. full CRUD of company data).

# 1a. check out the schema file
# 1b. check out the model file

# 2. insert new rows in companies table
new_company = Company.new
# p new_company

new_company["name"] = "Apple"
new_company["city"] = "Los Angeles"
new_company["state"] = "CA"
new_company["url"] = "https://apple.com"
# p new_company

new_company.save
p new_company

new_company = Company.new
# p new_company

new_company["name"] = "Amazon"
new_company["city"] = "San Diego"
new_company["state"] = "CA"
# new_company["url"] = "https://amazon.com"
# p new_company

new_company.save
p new_company

new_company = Company.new
# p new_company

new_company["name"] = "Chipotle"
new_company["city"] = "Chicago"
new_company["state"] = "IL"
new_company["url"] = "https://chipotle.com"
# p new_company

new_company.save
p new_company


puts "There are #{Company.all.count} companies"

company = Company.where({"state" => "CA", "name" => "Apple"})[0]
# puts company.inspect
# puts company.class

puts company.name
puts company.url
puts "Visit the #{company["name"]} website at #{company["url"]}"

amazon = Company.find_by({"name" => "Amazon"})
# amazon["url"] = "https://www.amazon.com"
# amazon.save

# 3. query companies table to find all row with California company

cali_companies = Company.where({"state" => "CA"})
puts "California Companies: #{cali_companies.count}"

# 4. query companies table to find single row for Apple

# apple = Company.where({"name" => "Apple"})[0]
apple = Company.find_by({"name" => "Apple"})
p apple

# 5. read a row's column value

p apple["name"]

# 6. update a row's column value
apple ["name"] = "Apple Inc"
# p apple
# p apple = Company.find_by({"name" => "Apple"})
apple.save
p apple
# p apple = Company.find_by({"name" => "Apple"})


# 7. delete a row
# apple.destroy
# puts "Companies: #{Company,all.count"

# 1. create 2 new companies, in a new state
# 2. write code to display each of the company's name, city, state, url

# -------------------------------------
# All companies: 5
# Wisconsion companies: 2
# Acme, Milwaukee, WI, https://acme.com
# Other, Milwaukee, https://other.com


new_company = Company.new
# p new_company

new_company["name"] = "Acne Studio"
new_company["city"] = "Boston"
new_company["state"] = "MA"
new_company["url"] = "https://acnestudio.com"
# p new_company

new_company.save
p new_company

new_company = Company.new
# p new_company

new_company["name"] = "lululemon"
new_company["city"] = "New York"
new_company["state"] = "NY"
new_company["url"] = "https://lululemon.com"
# p new_company

new_company.save
p new_company

puts "All companies:#{Company.all.count}"
companies = Company.all

# loop
for zebra in companies
  puts "#{zebra["name"]} - #{zebra["url"]}"
end

amazon["url"] = "https://www.amazon.com"
amazon.save

company = Company.find_by({"name" => "Amazon"})
puts company.inspect

company = Company.new
company["name"] = "Tesler"
company.save

tesler = Company.find_by({"name" => "Tesler"})
# puts Company.all.count

tesler.destroy
puts Company.all.count

# insert contact
new_contact = Contact.new
new_contact["first_name"] = "Ben"
new_contact["last_name"] = "Block"
new_contact["email"] = "benblock@gmail.com"
new_contact["company_id"] = 1
new_contact.save

puts Contact.all.count