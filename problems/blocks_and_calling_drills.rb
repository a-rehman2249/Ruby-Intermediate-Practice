#1. Chaining. Turn [" ruby ", nil, "rails "] into "RAILS, RUBY" in one chain.

arr = [" ruby ", nil, "rails "]
p arr.compact.map{|idx| idx.strip}.map{|idx| idx.upcase}.sort.join(", ")

#2. Safe navigation. Write city(user), using &.
#city({ address: { city: "lahore" } }) 

def city(user)
  p user&.dig(:address,:city)&.upcase || "UNKNOWN"
end

city({ address: { city: "lahore" } })  # => "LAHORE"
city({ address: { city: nil } })       # => "UNKNOWN"
city({})                               # => "UNKNOWN"
city(nil)                              # => "UNKNOWN"

#3. keyword arguments
# => 1 x tea = 50
# => 3 x tea = 150

def bill(item, price:, qty: 1)
  total = price * qty
  "#{qty} x #{item} = #{total}"
end

puts bill("tea", price: 50)
# => 1 x tea = 50

puts bill("tea", qty: 3, price: 50)
# => 3 x tea = 150