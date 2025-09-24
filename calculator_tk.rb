require 'tk'


root = TkRoot.new(title: "Calculator", padx: 300, pady: 200)


display = TkLabel.new(root){
    text " "
    font "Arial 12 bold"
    borderwidth=2, 
    relief="solid"
    grid(row: 0, column: 0)
}

#create buttons 0-9
(0..9).each do |i|
    button = TkButton.new(root){
        text "#{i}"
        command proc {display.text += "#{i}"}
        grid(row: 1, column:i, padx: 5, pady: 5)
    }
end

 #space
 spaceButton = TkButton.new(root){
     text " "
     command proc {display.text += " "}
     grid(row: 1, column: 10, padx: 5, pady: 5)
 }


#factorial
factorialButton = TkButton.new(root){
    text "!"
    command proc {display.text += "!"}
    grid(row: 2, column: 0, padx: 5, pady: 5)
}

#mode
modeButton = TkButton.new(root){
    text "mode"
    command proc {display.text += "mode("}
    grid(row: 2, column: 3, padx: 5, pady: 5)
}

#mean
meanButton = TkButton.new(root){
    text "mean"
    command proc {display.text += "mean("}
    grid(row: 2, column: 4, padx: 5, pady: 5)
}

#maximum
maximumButton = TkButton.new(root){
    text "maximum"
    command proc {display.text += "maximum("}
    grid(row: 2, column: 5, padx: 5, pady: 5)
}













Tk.mainloop
