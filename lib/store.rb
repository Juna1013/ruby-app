# 店舗クラス
class Store
    attr_reader :name, :sales

    def initialize(name:, sales:)
        raise ArgumentError, "店舗名が空です" if name.to_s.strip.empty?
        raise ArgumentError, "売り上げは0以上の数値にしてください" if sales.negative?

        @name = name
        @sales = sales
    end
end
