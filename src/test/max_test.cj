package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleMax() {
    let d = [1.1, 2.3, 3.2, 4.0, 4.01, 5.09]
    let a = max(d)
    println(a)
    // Output: 5.09
}

@Test
func testMax() {
    for (test in [([1.0, 2.0, 3.0, 4.0, 5.0], 5.0), ([10.5, 3.0, 5.0, 7.0, 9.0], 10.5), ([-20.0, -1.0, -5.5], -1.0),
            ([-1.0], -1.0)]) {
        @Assert(test[1],max(test[0]))
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](max(empty))
}

@Test
@Configure[baseline: "baseMax"]
class banchmarkMax {
    @Bench
    func baseMax() {
        1 |> makeFloatSlice |> max
    }

    @Bench
    func benchmarkMaxSmallFloatSlice() {
        5 |> makeFloatSlice |> max
    }

    @Bench
    func benchmarkMaxSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> max
    }

    @Bench
    func benchmarkMaxLargeFloatSlice() {
        100000 |> makeFloatSlice |> max
    }

    @Bench
    func benchmarkMaxLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> max
    }
}
