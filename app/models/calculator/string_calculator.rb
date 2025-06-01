module Calculator
  class StringCalculator
    def self.add(numbers)
      return 0 if numbers.empty?
      return numbers.to_i if numbers.size == 1

      delimiter = ","
      all_numbers = numbers
      if numbers.start_with?("//")
        delimiter_line, all_numbers = numbers.split("\n", 2)
        delimiter = delimiter_line[2..-1] # Remove "//" prefix
      end

      all_numbers = all_numbers.gsub(/[\n#{Regexp.escape(delimiter)}]/, ",")
      all_numbers = all_numbers.split(',').map(&:to_i)
      negative_values = all_numbers.select { |n| n < 0 }
      if negative_values.present?
        raise "negative numbers not allowed #{negative_values.join(',')}"
      end

      all_numbers.sum
    end
  end
end