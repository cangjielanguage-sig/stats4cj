package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleCumulativeSum() {
    let data = [1.0, 2.1, 3.2, 4.823, 4.1, 5.8]
    let csum = cumulativeSum(data)
    println(csum)
    // Output: [1.000, 3.100, 6.300, 11.123, 15.223, 21.023]
}

@Test
func testCumulativeSum() {
    for (test in [
            ([1.0, 2.0, 3.0], [1.0, 3.0, 6.0]),
            ([1.0, 1.1, 1.2, 2.2], [1.0, 2.1, 3.3, 5.5]),
            ([-1.0, -1.0, 2.0, -3.0], [-1.0, -2.0, 0.0, -3.0])
        ]) {
        @Assert(test[1],cumulativeSum(test[0]))
    }

    @AssertThrows[EmptyInputException](cumulativeSum([]))
}

@Test
@Configure[baseline: "baseCumulativeSum"]
class banchmarkCumulativeSum {
    @Bench
    func baseCumulativeSum() {
        1 |> makeFloatSlice |> cumulativeSum
    }

    @Bench
    func benchmarkCumulativeSumSmallFloatSlice() {
        5 |> makeFloatSlice |> cumulativeSum
    }

    @Bench
    func benchmarkCumulativeSumSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> cumulativeSum
    }

    @Bench
    func benchmarkCumulativeSumLargeFloatSlice() {
        100000 |> makeFloatSlice |> cumulativeSum
    }

    @Bench
    func benchmarkCumulativeSumLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> cumulativeSum
    }
}
