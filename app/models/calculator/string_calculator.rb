module Calculator
  class StringCalculator
    def self.add(numbers)
      return 0 if numbers.empty?
      return numbers.to_i if numbers.size == 1

      all_numbers = parse_all_numbers(numbers)
      validate_numbers(all_numbers)
      all_numbers.sum
    end

    private

    def self.validate_numbers(numbers)
      negative_values = numbers.select { |n| n < 0 }
      if negative_values.present?
        raise "negative numbers not allowed #{negative_values.join(',')}"
      end
    end

    def self.parse_all_numbers(numbers)
      all_numbers = numbers
      delimiter = ","

      if numbers.start_with?("//")
        delimiter_line, all_numbers = numbers.split("\n", 2)
        delimiter = delimiter_line[2..-1] # Remove "//" prefix
      end

      all_numbers = all_numbers.gsub(/[\n#{Regexp.escape(delimiter)}]/, ",")
      all_numbers.split(',').map(&:to_i)
    end
  end
end