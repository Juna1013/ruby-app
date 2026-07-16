require_relative "lib/store"
require_relative "lib/aggregator"
require_relative "lib/headquarters"

stores = []

puts "店舗の売り上げを入力してください（店舗名に q で入力終了）"

loop do
    print "店舗名 > "
    name = gets.chomp
    break if name == "q"

    print "売り上げ > "
    input = gets.chomp

    begin
        sales = Integer(input)
        stores << Store.new(name: name, sales: sales)
    rescue ArgumentError => e
        # Integer() の失敗も Store のバリデーション失敗もここに来る
        puts "⚠️ 入力エラー: #{e.message.include?('invalid') ? '数値を入力してください' : e.message}"
    end
end

aggregator = Aggregator.new(stores)
hq = Headquarters.new(aggregator)
hq.report