# 集計クラス
class Aggregator
    def initialize(stores)
        raise ArgumentError, "店舗データが空です" if stores.empty?

        @stores = stores
    end

    # 平均
    def mean
        @stores.sum(&:sales).to_f / @stores.size
    end

    # 標準偏差
    def stddev
        m = mean
        variance = @stores.sum { |store| (store.sales - m)**2} / @stores.size
        Math.sqrt(variance)
    end

    # 売り上げ降順にソートした Store の配列
    def sorted
        @stores.sort_by { |store| -store.sales }
    end
end