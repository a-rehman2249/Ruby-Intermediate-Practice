class Product
  attr_reader :name, :price, :category
  attr_accessor :stock

  def initialize(name,price,category,stock)
    @name=name
    @price =price
    @category=category
    @stock=stock
  end
  def add(_name,_price,_catagory,_stock)
    @name=_name
    @price =_price
    @catagory=_catagory
    @stock=_stock
  end
  def to_s
    "#{name} | Rs #{price} | #{category} | stock: #{stock}"
  end
end


class Catalog
  include Enumerable
  def initialize
    @products={}
  end
  def add(product)
    @products[product.name]=product
  end
  def find_by_name(name)
   @products[name]
  end
  def all
    @products.values
  end
  def each
    if block_given?
      @products.each_value do |product|
      yield product
      end
    else
      return enum_for(:each)
    end
  end
  def search(_text)
    text = _text.downcase
    select {|product| product.name.downcase.include?(text)}
  end
  def low_stock(limit)
    select {|product| product.stock < limit}
  end
  def by_category
    group_by {|product| product.category}
  end
end


catalog = Catalog.new
catalog.add(Product.new("pen", 20, "stationery", 10))
catalog.add(Product.new("book", 150, "books", 2))

puts catalog.to_a
p catalog.search("PE").map(&:name)
p catalog.low_stock(5).map(&:name)
p catalog.by_category.transform_values { |list| list.map(&:name) }