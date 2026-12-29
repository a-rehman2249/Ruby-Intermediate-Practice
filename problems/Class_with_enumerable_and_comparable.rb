

class Student
  include Enumerable
  include Comparable

  attr_reader :name, :marks

  def initialize(_name,_marks)
    @name=_name
    @marks=_marks
  end

  def each
    yield @name
    yield @marks
  end

  def <=> (other)
    @marks<=> other.marks
  end
end

students = []

students << Student.new("ali",13)
students << Student.new("umer",9)
students << Student.new("asad",36)

students.each {|idx| puts idx.name,idx.marks}

p students.min.marks
