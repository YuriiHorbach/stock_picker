require_relative '../lib/stock_prices'
require 'spec_helper'

RSpec.describe '#stock_prices' do
  let (:max_profit) { 0 }
  let (:prices) { [17,3,6,9,15,8,6,1,10] }
  let (:min_price_so_far) {prices.first}
  let (:best_buy_index) { 0 }
  let (:best_days) { [0,0] }

  it "found best days for stock picking" do
    expect(stock_picker_fast(prices)).to eq([1,4])
  end

  it "finds max profit when prices are always increasing" do
    expect(stock_picker_fast([1, 2, 3, 4, 5])).to eq([0, 4])
  end

  it "finds the smallest loss when prices are always decreasing" do
    expect(stock_picker_fast([10, 8, 5, 2])).to eq([0, 0])
  end

  it "handles a low mid-price that yields max profit" do
    expect(stock_picker_fast([10, 1, 5, 3])).to eq([1, 2])
  end

  it "returns [0, 0] for an array with only one price" do
    expect(stock_picker_fast([5])).to eq([0, 0])
  end
end
