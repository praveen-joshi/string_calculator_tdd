require 'rails_helper'

RSpec.describe Calculator::StringCalculator do
  describe '#add' do
    it 'returns 0 for empty string' do
      result = described_class.add('')
      expect(result).to eq(0)
    end
  end
end