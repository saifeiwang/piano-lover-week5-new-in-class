# This is a Rails app and we want to load all the files in the app 
# when running this code.  To do so, your current working directory
# should be the top-level directory (i.e. /workspace/your-app/) and then run:
# rails runner code-along/0-classes.rb

my_favorite_food = "ice cream"
puts my_favorite_food

your_favorite_food = "tacos"
puts your_favorite_food

puts my_favorite_food.class
puts your_favorite_food.class

puts my_favorite_food.capitalize
puts my_favorite_food.upcase

class Dog
  def speak
    puts "woof!"
  end
end

teddy = Dog.new
teddy.speak

samoyed = Dog.new
samoyed.speak

# String Class

# String Methods