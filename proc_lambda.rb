p= proc{|a,b| puts a,b}

i =lambda{|a,b| puts a,b}

p.call(1)

i.call(3,1)