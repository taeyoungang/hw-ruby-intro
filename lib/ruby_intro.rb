# When done, submit this entire file to the autograder.

# Part 1

def sum(arr)
  # YOUR CODE HERE
  if arr.length == 0
    return 0
  else 
    return arr.sum
  end
end

def max_2_sum(arr)
  # YOUR CODE HERE
  if arr.length == 0
    return 0
  else
    return arr.max(2).sum; 
  end
end

def sum_to_n?(arr, n)
  # YOUR CODE HERE
  seen = {}

  arr.each do |number|
    if seen[n - number] 
      return true
    else 
      seen[number] = true
    end
  end
  return false
end

# Part 2

def hello(name)
  # YOUR CODE HERE
  return "Hello, #{name}"
end

def starts_with_consonant?(s)
  # YOUR CODE HERE
  return s.match?(/\A[^aeiou\W\d_]/i)
end

def binary_multiple_of_4?(s)
  # YOUR CODE HERE
  return s.match?(/\A(0|[01]*00)\z/)
end

# Part 3

class BookInStock
  # YOUR CODE HERE
  attr_accessor :isbn, :price

  def initialize(isbn, price)
    if isbn.length == 0 || price <= 0
      raise ArgumentError
    end
    @isbn = isbn
    @price = price
  end

  def price_as_string()
    return "$%.2f" % price
  end
end
