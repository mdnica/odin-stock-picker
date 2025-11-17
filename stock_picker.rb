#!/usr/bin/env ruby

def stock_picker(prices)
    best_buy_day = 0
    best_sell_day = 1
    max_profit = prices[1] - prices[0]


    prices.each_with_index do |buy_price, buy_day| 
        prices.each_with_index do |sell_price, sell_day|
            next if sell_day <= buy_day # can't sell before you buy

            profit = sell_price - buy_price

            if profit > max_profit
                max_profit = profit
                best_buy_day = buy_day
                best_sell_day = sell_day
            end
        end
    end

    [best_buy_day, best_sell_day]
end


# TEst example
puts stock_picker([17,3,6,9,15,8,6,1,10]).inspects