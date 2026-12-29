class Numbers
  include Enumerable

  def initialize
    @numbers=[3,2,5,7,1]
  end
  def each
    @numbers.each do |num|
      yield num
    end
  end
end

numbers= Numbers.new

ans =numbers.select do |num|
  num > 5
end

puts ans