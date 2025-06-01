module Calculator
  class StringCalculator
    def self.add(numbers)
      return 0 if numbers.empty?
      return numbers.to_i if numbers.size == 1
      all_numbers = numbers.gsub("\n", ",") # Replace newlines with commas
      all_numbers = all_numbers.split(',').map(&:to_i)
      all_numbers.sum
    end
  end
end