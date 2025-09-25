require 'tk'
require './calculator'


root = TkRoot.new(title: "Calculator")

display = TkFrame.new(root)
display.pack(side: 'top', fill: 'x')

root.geometry("600x250")

root.resizable(false,false)

entry_var = TkVariable.new
calc_display = TkEntry.new(display) do
    textvariable entry_var
    font "Arial 12 bold"
    pack(padx: 10, pady: 20)
end

calc_display.state = "readonly"

button_frame = TkFrame.new(root)
button_frame.pack(side: 'top', fill: 'both', expand: true)

buttons = [[7, 8, 9], [4, 5, 6], [1, 2, 3], [0]]

#create buttons 0-9
buttons.each_with_index do |row, r|
    row.each_with_index do |i, c|
        TkButton.new(button_frame)do
            text "#{i}"
            command proc {entry_var.value += "#{i}"}
            grid(row:r, column:c, padx:1, pady:1)
        end
    end
end

decimalButton = TkButton.new(button_frame)do
    text "."
    command proc {entry_var.value += "."}
    grid(row: 4, column: 0, padx: 1, pady: 1)
end

btn_add = TkButton.new(button_frame) do
    text "+"
    command proc {entry_var.value += "+"}
    grid(row:0, column:3, padx:1, pady:1)
end

btn_sub = TkButton.new(button_frame) do
    text "-"
    command proc {entry_var.value += "-"}
    grid(row:1, column:3, padx:1, pady:1)
end

btn_mult = TkButton.new(button_frame) do
    text "*"
    command proc {entry_var.value += "*"}
    grid(row:2, column:3, padx:1, pady:1)
end

btn_div = TkButton.new(button_frame) do
    text "/"
    command proc {entry_var.value += "/"}
    grid(row:3, column:3, padx:1, pady:1)
end

btn_abs = TkButton.new(button_frame) do
    text "abs"
    width 7
    command proc {entry_var.value = "abs("}
    grid(row:0, column:4, padx:1, pady:1)
end

btn_leftper = TkButton.new(button_frame) do
    text "("
    command proc {entry_var.value += "("}
    grid(row:3, column:1, padx:1, pady:1)
end

btn_rightper = TkButton.new(button_frame) do
    text ")"
    command proc {entry_var.value += ")"}
    grid(row:3, column:2, padx:1, pady:1)
end

btn_temp = TkButton.new(button_frame) do
    text "temp"
    width 7
    command proc {entry_var.value ="temp("}
    grid(row: 1, column: 4, padx: 1, pady: 1)
end

#factorial
factorialButton = TkButton.new(button_frame)do
    text "!"
    width 3
    command proc {entry_var.value +="!"}
    grid(row: 0, column: 7, padx: 1, pady: 1)
end

#mode
modeButton = TkButton.new(button_frame)do
    text "mode"
    width 7
    command proc {entry_var.value ="mode("}
    grid(row: 2, column: 4, padx: 1, pady: 1)
end

#mean
meanButton = TkButton.new(button_frame)do
    text "mean"
    width 7
    command proc {entry_var.value ="mean("}
    grid(row: 3, column: 4, padx: 1, pady: 1)
end

#maximum
maximumButton = TkButton.new(button_frame)do
    text "maximum"
    command proc {entry_var.value ="maximum("}
    grid(row: 0, column: 5, padx: 1, pady: 1)
end

#space
spaceButton = TkButton.new(button_frame)do
    text " "
    command proc{entry_var.value += " "}
    grid(row:4, column: 1, padx: 1, pady: 1)
end

fibonacciButton = TkButton.new(button_frame)do
    text "Fₙ"
    bg "dark gray"
    command proc{entry_var.value = "Fn("}
    width 3
    grid(row:3, column: 6, padx:1, pady: 1)
end

clearButton = TkButton.new(button_frame)do
    text "C"
    command proc{entry_var.value = ""}
    grid(row: 4, column: 2, padx: 1, pady: 1)
end

minimumButton = TkButton.new(button_frame)do
    text "minimum"
    command proc{entry_var.value = "minimum("}
    grid(row: 1, column: 5, padx: 1, pady: 1)
end

isPrimeButton = TkButton.new(button_frame)do
    text "prime?"
    width 7
    command proc{entry_var.value = "isprime?("}
    grid(row: 2, column: 5, padx: 1, pady: 1)
end

oddButton = TkButton.new(button_frame)do
    text "odd"
    bg "dark gray"
    width 3
    command proc{entry_var.value = "odd("}
    grid(row: 0, column: 6, padx: 1, pady: 1)
end

evenButton = TkButton.new(button_frame)do
    text "even"
    bg "dark gray"
    width 3
    command proc{entry_var.value = "even("}
    grid(row: 1, column: 6, padx: 1, pady: 1)
end

genPrimeButton = TkButton.new(button_frame)do
    text "prime"
    bg "dark gray"
    width 3
    command proc{entry_var.value = "prime("}
    grid(row: 2, column: 6, padx: 1, pady: 1)
end

medianButton = TkButton.new(button_frame)do
    text "median"
    width 7
    command proc{entry_var.value = "median("}
    grid(row: 4, column: 4, padx: 1, pady: 1)
end

percentButton = TkButton.new(button_frame)do
    text "%"
    width 7
    command proc{entry_var.value = "percentage("}
    grid(row: 3, column: 5, padx: 1, pady: 1)
end

#handles the entry
enterButton = TkButton.new(button_frame)do
    text "="
    command proc{entry_var.value = "="}
    command proc{entry_var.value = Calculator.new(entry_var.value).math_processes()}

    grid(row: 4, column: 3, padx: 1, pady: 1)

end

genSquareButton = TkButton.new(button_frame)do
    text "square"
    bg "dark gray"
    width 3
    command proc{entry_var.value = "square("}
    grid(row: 4, column: 6, padx: 1, pady: 1)
end

exponentButton = TkButton.new(button_frame)do
    text "aᵇ"
    width 7
    command proc{entry_var.value = "exponent("}    
    grid(row: 4, column: 5, padx: 1, pady: 1)
end

sqrtButton = TkButton.new(button_frame)do
    text "√x"
    width 3
    command proc{entry_var.value = "sqrt("}    
    grid(row: 1, column: 7, padx: 1, pady: 1)
end

cubicButton = TkButton.new(button_frame)do
    text "∛x"
    width 3
    command proc{entry_var.value = "cbrt("}    
    grid(row: 2, column: 7, padx: 1, pady: 1)
end

logButton = TkButton.new(button_frame)do
    text "log"
    width 3
    command proc{entry_var.value = "log("}    
    grid(row: 3, column: 7, padx: 1, pady: 1)
end

tanButton = TkButton.new(button_frame)do
    text "tan"
    width 3
    command proc{entry_var.value = "tan("}    
    grid(row: 4, column: 7, padx: 1, pady: 1)
end

sinButton = TkButton.new(button_frame)do
    text "sin"
    width 3
    command proc{entry_var.value = "sin("}    
    grid(row: 0, column: 8, padx: 1, pady: 1)
end

cosButton = TkButton.new(button_frame)do
    text "cos"
    width 3
    command proc{entry_var.value = "cos("}    
    grid(row: 1, column: 8, padx: 1, pady: 1)
end

binButton = TkButton.new(button_frame)do
    text "bin"
    width 3
    command proc{entry_var.value = "bin("}    
    grid(row: 2, column: 8, padx: 1, pady: 1)
end

octButton = TkButton.new(button_frame)do
    text "oct"
    width 3
    command proc{entry_var.value = "oct("}    
    grid(row: 3, column: 8, padx: 1, pady: 1)
end

hexButton = TkButton.new(button_frame)do
    text "hex"
    width 3
    command proc{entry_var.value = "hex("}    
    grid(row: 4, column: 8, padx: 1, pady: 1)
end

Tk.mainloop
