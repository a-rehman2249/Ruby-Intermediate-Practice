#Input
LOG = <<~TEXT
  09:00 ali LOGIN ok
  09:01 sara LOGIN fail
  09:02 ali LOGIN fail
  09:03 sara LOGIN fail
  09:04 ali LOGIN fail
  09:05 sara LOGIN ok
  09:06 ali LOGIN fail
  09:07 omar LOGIN maybe
  09:08 sara LOGIN fail
  09:09 omar LOGIN fail
TEXT

#output:
#ali: ok=1 fail=3 FLAGGED
#sara: ok=1 fail=3
#omar: ok=0 fail=1


lines=LOG.split("\n")


lines_seperator = lines.map{|idx| idx.split(" ")}

#p lines_seperator

data=[]

lines_seperator.each do |line|
  user= line[1]
  if data.find_index{|idx| idx[:name]== user}
    index = data.find_index{|idx| idx[:name]== user}
    data[index][:name]=user
    if(line[3]=="fail")
      data[index][:fail] += 1
      data[index][:continous_fail] +=1
    else
      data[index][:ok] +=1
      data[index][:continous_fail]=0
    end
    if (data[index][:continous_fail] == 3)
      data[index][:flagged]=true
    end
  else
    data << { name: user , fail: 0 , ok: 0 ,flagged: false,continous_fail:0}
  end
  
end

data.each do |user|
  output = "#{user[:name]}: ok=#{user[:ok]} fail=#{user[:fail]}"

  output += " FLAGGED" if user[:flagged]

  puts output
end
