require 'tk'


root = TkRoot.new(title: "Calculator", padx: 300, pady: 200)

#create buttons 0-9
(0..9).each do |i|
    button = TkButton.new(root){
        text "#{i}"
        command proc {puts "#{i}"}
        pack
    }
end

btn_add = TkButton.new(root) do
    text "+"
    


Tk.mainloop
