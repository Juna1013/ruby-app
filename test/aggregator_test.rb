require "minitest/autorun"
require_relative "../lib/store"
require_relative "../lib/aggregator"

class AggregatorTest < Minitest::Test
    def setup
        @stores = [
            Store.new(name: "A店", sales: 10),
            Store.new(name: "B店", sales: 20),
            Store.new(name: "C店", sales: 30)
        ]
        @aggregator = Aggregator.new(@stores)
    end

    def test_mean
        assert_equal 20.0, @aggregator.mean
    end

    def test_stddev
        assert_in_delta 8.1649, @aggregator.stddev, 0.001
    end

    def test_sorted_is_descending
        assert_equal ["C店", "B店", "A店"], @aggregator.sorted.map(&:name)
    end

    def test_empty_stores_raises_error
        assert_raises(ArgumentError) { Aggregator.new([]) }
    end

    def test_nagative_sales_raises_error
        assert_raises(ArgumentError) { Store.new(name: "X店", sales: -1) }
    end
end
