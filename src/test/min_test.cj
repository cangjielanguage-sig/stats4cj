package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

// @Test
// func exampleMin() {
//     let d :Array<Any> = [1.1, "2", 3.0, 4, "5"] |> loadRawData
//     let a = min(d)
//     println(a)
//     // Output: 1.1
// }

@Test
func testMin() {
    for (test in [([1.1, 2.0, 3.0, 4.0, 5.0], 1.1), ([10.534, 3.0, 5.0, 7.0, 9.0], 3.0), ([-5.0, 1.0, 5.0], -5.0),
            ([5.0], 5.0)]) {
        @Assert(test[1],min(test[0]))
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](min(empty))
}

@Test
@Configure[baseline: "baseMin"]
class banchmarkMin {
    @Bench
    func baseMin() {
        1 |> makeFloatSlice |> min
    }

    @Bench
    func benchmarkMinSmallFloatSlice() {
        5 |> makeFloatSlice |> min
    }

    @Bench
    func benchmarkMinSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> min
    }

    @Bench
    func benchmarkMinLargeFloatSlice() {
        100000 |> makeFloatSlice |> min
    }

    @Bench
    func benchmarkMinLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> min
    }
}
