require 'tk'


root = TkRoot.new(title: "Calculator")

display = TkFrame.new(root)
display.pack(side: 'top', fill: 'x')

root.geometry("300x200")

root.resizable(false,false)

entry_var = TkVariable.new
calc_display = TkEntry.new(display) do
    textvariable entry_var
    font "Arial 12 bold"
    pack(padx: 10, pady: 20)
end

button_frame = TkFrame.new(root)
button_frame.pack(side: 'top', fill: 'both', expand: true)

#create buttons 0-9
(0..9).each do |i|
    button = TkButton.new(button_frame){
        text "#{i}"
        command proc {entry_var.value += "#{i}"}
        grid(row:1, column:i, padx:1, pady:1)
    }
end

btn_add = TkButton.new(button_frame) do
    text "+"
    command proc {entry_var.value += "+"}
    grid(row:2, column:1, padx:1, pady:1)
end

btn_sub = TkButton.new(button_frame) do
    text "-"
    command proc {entry_var.value += "-"}
    grid(row:2, column:2, padx:1, pady:1)
end

btn_mult = TkButton.new(button_frame) do
    text "*"
    command proc {entry_var.value += "*"}
    grid(row:2, column:3, padx:1, pady:1)
end

btn_div = TkButton.new(button_frame) do
    text "/"
    command proc {entry_var.value += "/"}
    grid(row:2, column:4, padx:1, pady:1)
end

btn_abs = TkButton.new(button_frame) do
    text "abs"
    command proc {entry_var.value += "|"}
    grid(row:2, column:5, padx:1, pady:1)
end

btn_leftper = TkButton.new(button_frame) do
    text "("
    command proc {entry_var.value += "("}
    grid(row:2, column:6, padx:1, pady:1)
end

btn_rightper = TkButton.new(button_frame) do
    text ")"
    command proc {entry_var.value += ")"}
    grid(row:2, column:7, padx:1, pady:1)
end

btn_temp = TkButton.new(button_frame) do
    text "temp"
    command proc {entry_var.value +="temp("}
    grid(row: 2, column: 8, padx: 1, pady: 1)
end

#factorial
factorialButton = TkButton.new(button_frame)do
    text "!"
    command proc {entry_var.value +="!"}
    grid(row: 3, column: 0, padx: 1, pady: 1)
end

#mode
modeButton = TkButton.new(button_frame)do
    text "mode"
    command proc {entry_var.value +="mode("}
    grid(row: 3, column: 3, padx: 1, pady: 1)
end

#mean
meanButton = TkButton.new(button_frame)do
    text "mean"
    command proc {entry_var.value +="mean("}
    grid(row: 3, column: 4, padx: 1, pady: 1)
end

#maximum
maximumButton = TkButton.new(button_frame)do
    text "maximum"
    command proc {entry_var.value +="maximum("}
    grid(row: 3, column: 5, padx: 1, pady: 1)
end















Tk.mainloop
