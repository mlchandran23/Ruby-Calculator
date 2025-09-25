class Calculator

    def initialize(input)
        @input = input
    end        

    def math_ops(expr)

        if expr.count("(") != expr.count(")")
            return "Invalid Expression"
        end



        # looking for parantheses and from there recursing back again over
        while expr.include?("(") # will check for parantheses still in list if so keep recursing
            right_para = expr.index(")")
            left_para = right_para.downto(0).find { |i| expr[i] == "("}

            sub = math_ops(expr[left_para + 1 .. right_para - 1]) # recurse on the sub array 

            expr[left_para..right_para] = sub # fill in our old array with the finished sub, after math operations have been done on it
        end   

        

    
        # passed recursion, now we need to send actual math 
        
        # for each operator make sure to do it in order as long as we have + and - before / and * we are good
        i = 0
        while i < expr.length
            case expr[i]
            when "*"
                result = multiply(expr[i-1].to_i, expr[i+1].to_i)
                expr[i-1..i+1] = result.to_s
                i = 0 # restart 
            when "/"
                result = divide(expr[i-1].to_i, expr[i+1].to_i)
                expr[i-1..i+1] = result.to_s
                i = 0
            when "+"
                result = add(expr[i-1].to_i, expr[i+1].to_i)
                expr[i-1..i+1] = result.to_s
                i = 0
            when "-"
                result = subtract(expr[i-1].to_i, expr[i+1].to_i)
                expr[i-1..i+1] = result.to_s
                i = 0
            else
                i += 1
            end
            
        end

        return expr[0]
        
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
        if(b != 0) 
            return a / b
        else
            return "divide by zero error"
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

    def percentage(a,b) 
        return (a/b) * 100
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
            return sorted_data[(sorted_data.length / 2)]
        else
            return (sorted_data[(sorted_data.length / 2) - 1] * sorted_data[(sorted_data.length / 2)]) / 2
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
		return nil if data.empty?

		max = data[0]

		data.each do |num|
			if max < num
				max = num
			end	
		end

		return max
	end

	def gen_fibonacci(limit)
		file = File.open("fibonacci.txt", "w")
		a = 0
	        b = 1
		
		while a <= limit
			file.write(" ", a)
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
        (2...a).each do |x|
            if(is_prime(x) == true)
                file.write(" ", x)
            end
        end
        file.close
    end

    def gen_even(a,b) #prints to a file all even numbers within the range a to b
        file = File.open("evens.txt", "w")
        (a..b).each do |x|
            if(x % 2 == 0)
                file.write(" ", x)
            end
        end
        file.close
    end

    def gen_odd(a,b) #prints to a file all odd numbers within the range a to b
	file = File.open("odd.txt", "w")
	(a..b).each do |x|
		if (x % 2 == 1)
			file.write(" ", x)
		end
	end
	file.close
    end

    def gen_sqrs(a,b) #prints all square numbers within the range a to b to a file
        file = File.open("squares.txt", "w")
        (a...b).each do |x|
            if(Math.sqrt(x) % 1 == 0)
                file.write(" ", x)
            end
        end
        file.close
    end

    def far_to_cel(a) #converts a temperature from farenheit to celsius
        (((a - 32) * 5) / 9)
    end

    def mean(data)
        num = 0
        data.each do |x|
            num += x
        end
        num / (data.length())
    end 

    def minimum(data) 
        return nil if data.empty?

		min = data[0]

		data.each do |num|
			if min > num
				min = num
			end	
		end

		return min
    end

    def process() 
        
        #check the first 4 indeces to see if it is a dataset function
        substr = @input[0, 3]
        isData = /(mea|max|mod|min|med)/

        if(substr =~ isData)
            data_processes()
        else
            math_processes()
        end

    end

    def math_processes() 
        theData = /abs|tem|!|Fn|isp|odd|eve|pri|per|squ|exp|sqr|cbr|log|tan|sin|cos|bin|oct|hex/
        if(@input =~ (theData))
            case @input
            when /abs/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                absolute(num)
            when /tem/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                far_to_cel(num)
            when /!/
                text = @input.split('!').first
                num = text.to_f
                factorial(num)
            when /Fn/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                gen_fibonacci(num)
                temp = "generating fibonnacci sequence"
            when /isp/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                answ = is_prime(num)
                if (answ == true)
                    return "true"
                else
                    return "false"
                end
            when /odd/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_i)
                gen_odd(numArr[0], numArr[1])
                temp = "generating odds"
            when /eve/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_i)
                gen_even(numArr[0], numArr[1])
                temp = "generating evens"
            when /pri/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                gen_prime(num)
                temp = "generating primes"
            when /per/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_f)
                text = percentage(numArr[0], numArr[1])
                ans = text.to_s
                ans += "%"
            when /squ/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_i)
                gen_sqrs(numArr[0], numArr[1])
                temp = "generating squares"
            when /exp/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_i)
                exponent(numArr[0], numArr[1])
            when /sqr/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                Math.sqrt(num)
            when /cbr/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                Math.cbrt(num)
            when /log/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0]
                strArr = num.split(' ')
                numArr = strArr.map(&:to_i)
                Math.log(numArr[1], numArr[0])
            when /sin/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                Math.sin(num)
            when /cos/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                Math.cos(num)
            when /tan/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_f
                Math.tan(num)
            when /bin/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_i
                num.to_s(2)
            when /oct/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_i
                num.to_s(8)
            when /hex/
                vals = @input.scan(/\((.*?)\)/)
                num = vals[0][0].to_i
                num.to_s(16)
            end
        else
            string = @input
            #puts string 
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
                    while i < shrt_string.length && shrt_string[i] =~ /[\d\.]/
                        num << shrt_string[i]
                        i += 1
                    end
                    parts << num
                  
            
                #things like sin, cos, functions
                elsif char =~ /[a-zA-Z]/
                       func = ""
                        while i < shrt_string.length && shrt_string[i] != ")"
                            func << shrt_string[i]
                            i += 1
                        end

                        func << shrt_string[i]
                        i += 1 # get that last closing parantheses

                        parts << func 

                else
                    # everything else could either be an operator or (, , | we can just put char in the list
                    parts << char
                    i += 1
                end
            end

            #puts parts
            # now we can go thru the string and recursively evaluate parantheses using this filled in array
            math_ops(parts)

        end
        
    end
    

    def data_processes() #checks first 3 letters of the text, grabs the numbers from the string and converts to an integer array, sends the array to the appropriate method
        substr = @input[0,3]
        case substr
        when "med"
            subVal = @input[7..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_f)
            median(numArr)
        when "mod"
            subVal = @input[5..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_f)
            mode(numArr)
        when "mea"
            subVal = @input[5..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_f)
            mean(numArr)
        when "min"
            subVal = @input[8..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_f)
            minimum(numArr)
        when "max"
            subVal = @input[8..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_f)
            maximum(numArr)
        end
    end



end
