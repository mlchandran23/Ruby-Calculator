class Calculator

    def initialize(input)
        @input = input
    end

    def math_processes()
        string = @input

        # delete spaces for easier parsing
        shrt_string = string.delete(" ")

        # break our string up into an array
        parts = []
        i = 0

        # iterate through each char and put into seperate 
        while i < shrt_string.length
            char = shrt_string[i]

            # digits
            if char =~ /\d/
                num = ""
                while i < shrt_string.length && shrt_string[i] == /[\d\.]/
                    num << shrt_string[i]
                    i += 1
                end
                parts << num
                
            end   
            
            #things like sin, cos, functions
            if char =~ /[a-zA-Z]/
                func = ""
                while i < shrt_string.length || shrt_string[i] != ")"
                    func << shrt_string[i]
                    i += 1
                end
                parts << func
            end 
            
            # everything else could either be an operator or (, , | we can just put char in the list
            parts << char
            i += 1
        end

        puts parts
        # now we can go thru the string and recursively evaluate parantheses using this filled in array
        math_ops(parts)

    end

    def math_ops(expr)

        # we need to handle sin and all that


        # looking for parantheses and from there recursing back again over
        if expr.include?("(") # will check for parantheses still in list if so keep recursing
            expr.each_with_index do |value, i|
                if value == ")"
                    right_para = i
                
                    right_para.downto(0) do |j|
                        if expr[j] == "("
                            left_para = j
                        end
                    end
                    sub = math_ops(expr[left_para+1 .. right_para-1])
                    
                end
            end
        end   

        

        # from here we should be left with just numbers, # work with PEMDAS
        expr.each_with_index do |value, i|
            case value
            
            when "+"
                add(expr[i-1].to_i, expr[i+1].to_i)
            when "-"
                subtract(Integer(expr[i-1]), Integer(expr[i+1]))
            when "*"
                multiply(Integer(expr[i-1]), Integer(expr[i+1]))
            when "/"
                divide(Integer(expr[i-1]), Integer(expr[i+1]))
            when "!"
                factorial(Integer(expr[i-1]), Integer(expr[i+1]))

            end
        end
    end

    def add(a,b)
        return a + b
    end

    def subtract(a,b)
        return a - b  
    end

    def multiply(a,b)
        return a * b  
    end

    def divide(a, b)
        if(b.equals(0) == false) 
            a / b
        end
    end

    def exponent(a , b)
        return a ** b
    end

    def absolute(a)
        if a < 0
            a = a * -1
        
        return a
        end
    end

    def percentage(a,b) # b is the smaller number here
        return (b/a) * 10
    end

    def factorial(a)
        i = 1
        result = 1
        (i..a).each do |x|
            result = result * x
        end

        result
    end

    def median(data) # is it sorted
        sorted_data = data.sort
        if sorted_data.length % 2 == 1
            return sorted_data[(sorted_data.length / 2) + 1]
        else
            return (sorted_data[(sorted_data.length / 2)] * sorted_data[(sorted_data.length / 2) + 1]) / 2
        end
    end

	def mode(data) #returns the mode
		return nil if data.empty?
		mode = data[0]

		frequency = Hash.new(0)
		data.each do |num|
			frequency[num]+=1
		end

		frequency.each do |num, occurances|
			if occurances > frequency[mode]		 
				mode = num
			end	
		end

		return mode

	end

	def maximum(data)
		return data.max
	end

	def gen_fibonacci(limit)
		file = File.open("fibonacci.txt", "w")
		a = 0
	        b = 1
		
		while a <= limit
			file.write("%d ", a)
			a, b = b, a + b
		end
		file.close	
	end	


    def is_prime(a) #returns whether the given number is prime or not
        if a <= 1
            return false
        elsif a == 2 || a ==3
            return true
        elsif a % 2 == 0 || a % 3 == 0
            return false
        else
            x = 5
            while x * x <= a
                return false if a % x == 0 || a % (x + 2) == 0
                x += 6
            end

            
        end
        true 
    end

    def gen_prime(a) #prints to a file all prime numbers less than a
        file = File.open("primes.txt", "w")
        (2..a).each do |x|
            if(is_prime(x) == true)
                file.write("%d ", x)
            end
        end
        file.close
    end

    def gen_even(a,b) #prints to a file all even numbers within the range a to b
        file = File.open("evens.txt", "w")
        (a...b).each do |x|
            if(x % 2 == 0)
                file.write("%d ", x)
            end
        end
        file.close
    end

    def gen_odd(a,b) #prints to a file all odd numbers within the range a to b
	file = File.open("odd.txt", "W")
	(a...b).each do |x|
		if (x % 2 == 1)
			file.write("%d", x)
		end
	end
	file.close
    end

    def gen_sqrs(a,b) #prints all square numbers within the range a to b to a file
        file = File.open("squares.txt", "w")
        (a...b).each do |x|
            if(Math.sqrt(x).integer? == true)
                file.write("%d ", x)
            end
        end
        file.close
    end

    def far_to_cel(a) #converts a temperature from farenheit to celsius
        (((a - 32) * 5) / 9)
    end


end
