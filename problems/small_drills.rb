orders = [
  { id: 1, user: "ali",  total: 250, status: :paid },
  { id: 2, user: "sara", total: 900, status: :failed },
  { id: 3, user: "ali",  total: 400, status: :paid },
  { id: 4, user: "omar", total: 150, status: :paid },
  { id: 5, user: "sara", total: 700, status: :paid }
]

#Task	                  Expected
#1. IDs of paid orders	[1, 3, 4, 5]
#2. ID of the first failed order	2
#3. Total paid revenue	1500
#4. Is any order above 800?	true
#5. Number of orders per status	{paid: 4, failed: 1}
#6. IDs of the two biggest orders and paid	[5,3]
#7. Paid spend per user	{"ali"=>650, "omar"=>150, "sara"=>700}


#1
p orders.select {|odr| odr[:status]==:paid}.map {|odr| odr[:id]}

#2
p orders.find {|odr| odr[:status]==:failed}[:id]

#3
p orders.select {|odr| odr[:status]==:paid}.sum {|odr| odr[:total]}

#4
p orders.select {|odr| odr[:status]==:paid}.all?{|odr| odr[:total]>800}

#5
p orders.map{|odr| odr[:status]}.tally

#6
p orders.select {|odr| odr[:status]==:paid}.max_by(2){_1[:total]}.map{|odr| odr[:id]}

#7
p orders.select {|odr| odr[:status]==:paid}.group_by{_1[:user]}.transform_values{|list| list.sum{_1[:total]}}


