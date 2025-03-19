package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleMedian() {
    let data = [1.0, 2.1, 3.2, 4.823, 4.1, 5.8]
    data |> median |> println
    // Output: 3.65
}

@Test
func testMedian() {
    for (test in [([5.0, 3.0, 4.0, 2.0, 1.0], 3.0), ([6.0, 3.0, 2.0, 4.0, 5.0, 1.0], 3.5), ([1.0], 1.0)]) {
        @Assert(test[1],median(test[0]))
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](median(empty))
}

@Test
@Configure[baseline: "baseMedian"]
class banchmarkMedian {
    @Bench
    func baseMedian() {
        1 |> makeFloatSlice |> median
    }

    @Bench
    func benchmarkMedianSmallFloatSlice() {
        5 |> makeFloatSlice |> median
    }

    @Bench
    func benchmarkMedianSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> median
    }

    @Bench
    func benchmarkMedianLargeFloatSlice() {
        100000 |> makeFloatSlice |> median
    }

    @Bench
    func benchmarkMedianLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> median
    }
}
