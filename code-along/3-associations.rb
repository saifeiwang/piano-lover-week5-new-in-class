# This is a Rails app and we want to load all the files in the app 
# when running this code.  To do so, your current working directory
# should be the top-level directory (i.e. /workspace/your-app/) and then run:
# rails runner code-along/3-associations.rb

# **************************
# DON'T CHANGE OR MOVE
Contact.destroy_all
# **************************

# - Insert and read contact data for companies in the database
new_contact = Contact.new
new_contact["first_name"] = "Ben"
new_contact["last_name"] = "Block"
new_contact["email"] = "benblock@gmail.com"
new_contact["company_id"] = 87
new_contact.save

new_contact = Contact.new
new_contact["first_name"] = "Saifei"
new_contact["last_name"] = "Wang"
new_contact["email"] = "saifeiwang@gmail.com"
new_contact["company_id"] = 87
new_contact.save

new_contact = Contact.new
new_contact["first_name"] = "Daqian"
new_contact["last_name"] = "Zuo"
new_contact["email"] = "daqianzuo@gmail.com"
new_contact["company_id"] = 87
new_contact.save

puts Company.all.count
puts Contact.all.count

apple = Company.find_by({"name" => "Apple Inc"})
puts apple["id"]
contacts = Contact.where({"company_id" => apple["id"]})



# 1. insert new rows in the contacts table with relationship to a company

# 2. How many contacts work at Apple?
puts "There are #{contacts.count} people working at Apple"
# 3. What is the full name of each contact who works at Apple?
puts "Contacts at Apple: #{contacts.count}"
for contact in contacts
  puts "#{contact["first_name"]} #{contact["last_name"]}"
end