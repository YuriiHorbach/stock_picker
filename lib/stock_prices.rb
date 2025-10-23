require 'byebug'

max_profit = 0
best_days = [0, 0]

def stock_picker_fast(prices)
  max_profit = 0
  min_price_so_far = prices.first
  best_buy_index = 0
  best_days = [0, 0]

  prices.each_with_index do |price, sell_ind|

    new_profit = price - min_price_so_far
    if new_profit > max_profit
      max_profit = new_profit
      best_days = [best_buy_index, sell_ind]
    end

    if price < min_price_so_far
      min_price_so_far = price
      best_buy_index = sell_ind
    end

  end

  best_days
end
