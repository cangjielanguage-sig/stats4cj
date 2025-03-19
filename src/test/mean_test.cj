package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testMean() {
    for (test in [([1.0, 2.0, 3.0, 4.0, 5.0], 3.0), ([1.0, 2.0, 3.0, 4.0, 5.0, 6.0], 3.5), ([1.0], 1.0)]) {
        @Assert(test[1],mean(test[0]))
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](mean(empty))
}

@Test
func testGeometricMean() {
    for (test in [([2.0, 18.0], 6.0), ([10.0, 51.2, 8.0], 16.0), ([1.0, 3.0, 9.0, 27.0, 81.0], 9.0)]) {
        let gm = round(geometricMean(test[0]), 0)
        @Assert(test[1], gm)
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](geometricMean(empty))
}

@Test
func testHarmonicMean() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let s2 = [10.0, -51.2, 8.0]
    let s3 = [1.0, 0.0, 9.0, 27.0, 81.0]
    let empty = Array<Float64>()

    @Assert(2.0, round(harmonicMean(s1), 0))
    @AssertThrows[NegativeException](harmonicMean(s2))
    @AssertThrows[ZeroException](harmonicMean(s3))
    @AssertThrows[EmptyInputException](harmonicMean(empty))
}

@Test
@Configure[baseline: "baseMean"]
class banchmarkMean {
    @Bench
    func baseMean() {
        1 |> makeFloatSlice |> mean
    }

    @Bench
    func benchmarkMeanSmallFloatSlice() {
        5 |> makeFloatSlice |> mean
    }

    @Bench
    func benchmarkMeanSmallRandFloatSlice() {
        5 |> makeRandFloatSlice |> mean
    }

    @Bench
    func benchmarkMeanLargeFloatSlice() {
        100000 |> makeFloatSlice |> mean
    }

    @Bench
    func benchmarkMeanLargeRandFloatSlice() {
        100000 |> makeRandFloatSlice |> mean
    }
}
