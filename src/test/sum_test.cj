package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleSum() {
    let a = sum([1.1, 2.2, 3.3])
    println(a)
    // Output: 6.6
}

@Test
func testSum() {
    for (test in [([0.0, 1.0, 2.0, 3.0], 6.0), ([1.0, 1.1, 1.2, 2.2], 5.5), ([1.0, -1.0, 2.0, -3.0], -1.0)]) {
        @Assert(test[1],sum(test[0]))
    }

    let empty: Array<Float64> = []
    @AssertThrows[EmptyInputException](sum(empty))
}

@Test
@Configure[baseline: "baseSum"]
class banchmarkSum {
    @Bench
    func baseSum() {
        1 |> makeFloatSlice |> sum
    }

    @Bench
    func benchmarkSumSmallFloatSlice() {
        5 |> makeFloatSlice |> sum
    }

    @Bench
    func BenchmarkSumLargeFloatSlice() {
        100000 |> makeFloatSlice |> sum
    }
}
