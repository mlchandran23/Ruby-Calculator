class Calculator

    def initialize(input)
        @input = input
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
		return nil if data.empty 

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

    def mean(data)
        num = 0
        data.each do |x|
            num += x
        end
        num / (data.length() -1)
    end 

    def minimum(data) 
        sortedData = data.sort
        sortedData[0]
    end

    def process() 
<<<<<<< HEAD
        
        #check the first 4 indeces to see if it is a dataset function
        substr = @input[0, 3]
        isData = /(mean|maxi|mode|mini|medi)/

        if(substr =~ isData)
            data_processes()
        else
            math_processes()
        end

=======
        substr = @input[0, 4]
        54
>>>>>>> main
    end

    def data_processes() #checks first 3 letters of the text, grabs the numbers from the string and converts to an integer array, sends the array to the appropriate method
        substr = @input[0,3]
        case substr
        when "med"
            subVal = @input[7..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_i)
            median(numArr)
        when "mod"
            subVal = @input[5..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_i)
            mode(numArr)
        when "mea"
            subVal = @input[5..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_i)
            mean(numArr)
        when "min"
            subVal = @input[8..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_i)
            minimum(numArr)
        when "max"
            subVal = @input[8..-2]
            strArr = subVal.split(' ')
            numArr = strArr.map(&:to_i)
            maximum(numArr)
        end
    end



end
