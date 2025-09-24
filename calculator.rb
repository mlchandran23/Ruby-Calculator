class Calculator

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
        if(b.equals(0) == false) do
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

    def percentage(a,b) # b is the smaller number here
        return (b/a) * 10
    end

    def factorial(a)
        i = 1
        result = 1
        for i..a do
            result = result * i
        end

        return result
    end

    def median(data) # is it sorted
        sorted_data = data.sort
        if sorted_data.length % 2 == 1
            return sorted_data[(sorted_data.length / 2) + 1]
        else
            return (sorted_data[(sorted_data.length / 2)] * orted_data[(sorted_data.length / 2) + 1]) / 2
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
