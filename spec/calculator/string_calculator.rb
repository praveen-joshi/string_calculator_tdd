require 'rails_helper'

RSpec.describe Calculator::StringCalculator do
  describe '#add' do
    it 'returns 0 for empty string' do
      result = described_class.add('')
      expect(result).to eq(0)
    end

		it 'returns the same number for a single number' do
			expect(described_class.add('1')).to eq(1)
			expect(described_class.add('5')).to eq(5)
		end

		it 'returns the sum of two comma seperated numbers' do
			expect(described_class.add('1,5')).to eq(6)
			expect(described_class.add('1,8')).to eq(9)
		end

		it "returns the sum of multiple comma separated numbers" do
      expect(described_class.add("1,3,4")).to eq(8)
		end

		it "should handle newlines between numbers" do
			expect(described_class.add("1\n2,10")).to eq(13)
		end

		it 'returns the sum when a custom delimiter is provided' do
			expect(described_class.add("//;\n1;2")).to eq(3)
		end

		it "raises error on negative numbers" do
			expect { described_class.add("1,-2,10,-5") }.to raise_error("negative numbers not allowed -2,-5")
		end
	end
end