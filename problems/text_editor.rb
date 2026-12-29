
text = ""
undo = []
redo_stack = []

while true
  p "Type"
  name = gets.chomp

  undo << text
  text += name

  p "undo(1), redo(2), continue(4)"
  command = Integer(gets)

  case command
  when 1
    if !undo.empty?
      redo_stack << text
      text = undo[undo.length - 1]
      p text
      undo.pop
    else
      p "Nothing to undo"
    end

  when 2
    if !redo_stack.empty?
      undo << text
      text = redo_stack[redo_stack.length - 1]
      p text
      redo_stack.pop
    else
      p "Nothing to redo"
    end

  when 4
    p text
  end
end
