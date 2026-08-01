# frozen_string_literal: true
TRANSACTIONS = [
  { symbol: "AAPL", type: :buy,  price: 150.0, qty: 100, date: "2024-01-10" },
  { symbol: "GOOG", type: :buy,  price: 140.0, qty: 50,  date: "2024-01-11" },
  { symbol: "AAPL", type: :sell, price: 165.0, qty: 50,  date: "2024-01-15" },
  { symbol: "MSFT", type: :buy,  price: 380.0, qty: 25,  date: "2024-01-16" },
  { symbol: "AAPL", type: :buy,  price: 158.0, qty: 75,  date: "2024-01-17" },
  { symbol: "GOOG", type: :sell, price: 155.0, qty: 30,  date: "2024-01-18" },
  { symbol: "MSFT", type: :sell, price: 395.0, qty: 10,  date: "2024-01-20" },
  { symbol: "AAPL", type: :sell, price: 170.0, qty: 80,  date: "2024-01-22" },
]

class PortfolioAnalyzer

  def initialize(transactions)
    @transactions=transactions
  end

  def net_position(symbol)
    bought=@transactions
    .select{|transaction| transaction[:symbol]==symbol && transaction[:type]==:buy}
    .sum{|transaction| transaction[:qty]}

    sold=@transactions
    .select{|transaction| transaction[:symbol]==symbol && transaction[:type]==:sell}
    .sum{|transaction| transaction[:qty]}

    bought-sold
  end

  def top_symbols_by_sell_revenue(n)
    sell_transactions=@transactions.select { |transaction| transaction[:type]==:sell }

    grouped=sell_transactions.group_by{ |transaction| transaction[:symbol]}
    
    revenues=grouped.map do |symbol,transactions|
      revenue =transactions.sum do |transaction|
        transaction[:price]*transaction[:qty]
      end

      [symbol,revenue]
    end

    sorted = revenues.sort_by {  |symbol,revenue| -revenue}
      sorted.first(n).map { |symbol,revenue| symbol}
  end


  def daily_volume
    grouped=@transactions.group_by{|transaction| transaction[:date]}

    daily = grouped.map do |date,transactions|
         volume=transactions.sum do |transaction| 
          transaction[:qty]
         end

         [date,volume]
    end

    daily.to_h
  end


  def department_stats
    grouped = @transactions.group_by { |transaction| transaction[:symbol] }

    grouped.map do |symbol,transactions|
      buy_count = transactions.select { |transaction| transaction[:type] == :buy }.count
      sell_count = transactions.select { |transaction| transaction[:type] == :sell }.count

      total_invested=transactions
      .select{|transaction| transaction[:type]==:buy}
      .sum{|transaction| transaction[:price]*transaction[:qty]}

      total_returned=transactions
      .select{|transaction| transaction[:type]==:sell}
      .sum{|transaction| transaction[:price]*transaction[:qty]}

      {
        symbol: symbol,
        buy_count: buy_count,
        sell_count: sell_count,
        total_invested: total_invested,
        total_returned: total_returned
    }
    end.sort_by{ |item| item[:symbol]}
  end
end


analyzer = PortfolioAnalyzer.new(TRANSACTIONS)

puts "Net position:"
p analyzer.net_position("AAPL")

puts "\nTop 2 Symbols by Sell Revenue:"
p analyzer.top_symbols_by_sell_revenue(2)

puts "\nDaily Volume:"
p analyzer.daily_volume

puts "\nDepartment Stats:"
p analyzer.department_stats



