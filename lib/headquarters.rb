# 本社クラス
class Headquarters
    def initialize(aggregator)
        @aggregator = aggregator
    end

    def report
        puts "===== 売り上げ集計結果 ====="
        @aggregator.sorted.each_with_index do |store, i|
            puts format("%2d位: %10s %12s円", i+1, store.name, comma(store.sales))
        end
        puts "-" * 30
        puts format("平均: %12s円", comma(@aggregator.mean.round))
        puts format("標準偏差: %12s円", comma(@aggregator.stddev.round))
    end

    private

    # 3桁区切り
    def comma(num)
        num.to_s.gsub(/(\d)(?=(\d{3})+$)/, '\1,')
    end
end