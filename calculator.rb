class Calculator

=begin  i dont know if we really need these methods
    def add(a,b)
            return a + b
        end

        def subtract(a,b)
            return a - b  
        end

        def multiply(a,b)
            return a * b  
        end
=end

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

    

end
