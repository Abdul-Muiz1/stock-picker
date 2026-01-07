def stock_picker(prices)
  # We start with 0 profit.
  # best_days will hold the pair of indices [buy, sell]
  max_profit = 0
  best_days = [0, 0]

  # Loop 1: Pick a day to BUY (buy_day)
  prices.each_with_index do |buy_price, buy_day|
    
    # Loop 2: Pick a day to SELL (sell_day)
    prices.each_with_index do |sell_price, sell_day|
      
      # RULE: We can only sell AFTER we buy.
      # If sell_day is before or same as buy_day, skip it.
      next if sell_day <= buy_day

      # Calculate potential profit
      profit = sell_price - buy_price

      # If this is the best profit we've seen so far, save it!
      if profit > max_profit
        max_profit = profit
        best_days = [buy_day, sell_day]
      end
    end
  end

  # Return the winning pair of days
  best_days
end

# --- TEST IT ---
# Expected result: [1, 4] (Buy at 3, Sell at 15 for profit of 12)
p stock_picker([17,3,6,9,15,8,6,1,10])
