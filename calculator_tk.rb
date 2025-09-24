require 'tk'


root = TkRoot.new(title: "Calculator", padx: 300, pady: 200)

display = TkLabel.new(root){
    text " "
    font "Arial 12 bold"
    pack
}

#create buttons 0-9
(0..9).each do |i|
    button = TkButton.new(root){
        text "#{i}"
        command proc {display.text += "#{i}"}
        pack
    }
end

btn_add = TkButton.new(root) do
    text "+"
    command proc {display.text += "+"}
    pack
end

btn_sub = TkButton.new(root) do
    text "-"
    command proc {display.text += "-"}
    pack
end

btn_mult = TkButton.new(root) do
    text "+"
    command proc {display.text += "*"}
    pack
end

btn_div = TkButton.new(root) do
    text "/"
    command proc {display.text += "/"}
    pack
end

btn_abs = TkButton.new(root) do
    text "abs"
    command proc {display.text += "|"}
    pack
end

btn_



    


Tk.mainloop
