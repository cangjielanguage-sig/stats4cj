package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testMode() {
    for (test in [
            ([2.0, 2.0, 2.0, 2.0], [2.0]),
            ([5.0, 3.0, 4.0, 2.0, 1.0], Array<Float64>()),
            ([5.0, 5.0, 3.0, 3.0, 4.0, 4.0, 2.0, 2.0, 1.0, 1.0], Array<Float64>()),
            ([5.0, 5.0, 3.0, 4.0, 2.0, 1.0], [5.0]),
            ([5.0, 5.0, 3.0, 3.0, 4.0, 2.0, 1.0], [3.0, 5.0]),
            ([1.0], [1.0]),
            ([-50.0, -46.325, -46.325, -0.87, 1.0, 2.1122, 3.20, 5.0, 15.0, 15.0, 15.0001], [-46.325, 15.0]),
            ([1.0, 2.0, 3.0, 4.0, 4.0, 4.0, 4.0, 4.0, 5.0, 3.0, 6.0, 7.0, 5.0, 0.0, 8.0, 8.0, 7.0, 6.0, 9.0, 9.0], [4.0]),
            ([76.0, 76.0, 110.0, 76.0, 76.0, 76.0, 76.0, 119.0, 76.0, 76.0, 76.0, 76.0, 31.0, 31.0, 31.0, 31.0, 83.0,
                    83.0, 83.0, 78.0, 78.0, 78.0, 78.0, 78.0, 78.0, 78.0, 78.0], [76.0])
        ]) {
        @Assert(test[1],mode(test[0]))
    }

    @AssertThrows[EmptyInputException](mode([]))
}

@Test
@Configure[baseline: "baseMode"]
class banchmarkMode {
    @Bench
    func baseMode() {
        1 |> makeFloatSlice |> mode
    }

    @Bench
    func benchmarkModeSmallFloatSlice() {
        5 |> makeFloatSlice |> mode
    }

    @Bench
    func benchmarkModeSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> mode
    }

    @Bench
    func benchmarkModeLargeFloatSlice() {
        100000 |> makeFloatSlice |> mode
    }

    @Bench
    func benchmarkModeLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> mode
    }
}
