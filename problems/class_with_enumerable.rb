#1. Include Enumerable.
#2. Implement only each.
#3. Use Ruby's built-in select, map, and find.

class Employees
  include Enumerable
  def initialize
    @employees=[
      { name: "Ali", salary: 30000 },
      { name: "Ahmed", salary: 60000 },
      { name: "Sara", salary: 45000 },
      { name: "Usman", salary: 80000 }
    ]
  end
  def each
    @employees.each do |emp|
      yield emp
    end
  end
end

employees = Employees.new

p employees.select { |emp| emp[:salary] > 50000 }

p employees.map { |emp| emp[:name] }

p employees.find { |emp| emp[:name] == "Ali" }