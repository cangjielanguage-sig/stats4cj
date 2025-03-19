package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleEntropy() {
    let data = [1.1, 2.2, 3.3]
    let e = entropy(data)
    println(e)
    // Output: 1.011404
}

@Test
func testEntropy() {
    for (test in [
            ([4.0, 8.0, 5.0, 1.0], 1.2110440167801229),
            ([0.8, 0.01, 0.4], 0.6791185708986585),
            ([0.8, 1.1, 0.0, 5.0], 0.7759393943707658)
        ]) {
        @Assert(veryclose(test[1],entropy(test[0])))
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](entropy(empty))
}

@Test
@Configure[baseline: "baseEntropy"]
class banchmarkEntropy {
    @Bench
    func baseEntropy() {
        1 |> makeFloatSlice |> entropy
    }

    @Bench
    func benchmarkEntropySmallFloatSlice() {
        5 |> makeFloatSlice |> entropy
    }

    @Bench
    func benchmarkEntropySmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> entropy
    }

    @Bench
    func benchmarkEntropyLargeFloatSlice() {
        100000 |> makeFloatSlice |> entropy
    }

    @Bench
    func benchmarkEntropyLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> entropy
    }
}
