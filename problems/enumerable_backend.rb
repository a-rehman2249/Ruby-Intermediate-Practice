#Implementing how enumerables works on bak end
#Create an Employees class and implement:
#1. each – Iterate through all employees.
#2. select – Find employees earning more than 50,000.
#3. map – Return an array containing only employee names.
#4. find – Find an employee by name.

class Employees
  def initialize
    @employees=[
      { name: "Ali", salary: 30000 },
      { name: "Ahmed", salary: 60000 },
      { name: "Sara", salary: 45000 },
      { name: "Usman", salary: 80000 }
    ]
  end
  def each
    @employees.each do |idx|
      yield idx
    end
  end
  def select
    result=[]
    each do |idx|
      if yield(idx)
        result<< idx
      end
    end
    return result
  end
  def map 
    result=[]
    each do |idx|
      result<<yield(idx)
    end
    result
  end
  def find 
    each do |idx|
      if yield(idx)
        return idx[:name]
      end
    end
    nil
  end

end

employees = Employees.new

p employees.select { |emp| emp[:salary] > 50000 }

p employees.map { |emp| emp[:name] }

p employees.find { |emp| emp[:name] == "Ali" }