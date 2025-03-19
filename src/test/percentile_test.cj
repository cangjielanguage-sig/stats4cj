package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testPercentile() {
    @Assert(64.0,percentile([43.0, 54.0, 56.0, 61.0, 62.0, 66.0],90.0))
    @Assert(43.0,percentile([43.0],90.0))
    @Assert(5.0,percentile([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0],50.0))
    @Assert(9.5,percentile([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0],99.9))
    @Assert(10.0,percentile([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0],100.0))

    @AssertThrows[EmptyInputException](percentile([],99.9))
    @AssertThrows[BoundException](percentile([1.0, 2.0, 3.0, 4.0, 5.0],0.0))
    @AssertThrows[BoundException](percentile([1.0, 2.0, 3.0, 4.0, 5.0],0.13))
    @AssertThrows[BoundException](percentile([1.0, 2.0, 3.0, 4.0, 5.0],101.0))
}

@Test
func testPercentileNearestRank() {
    let f1 = [35.0, 20.0, 15.0, 40.0, 50.0]
    let f2 = [20.0, 6.0, 7.0, 8.0, 8.0, 10.0, 13.0, 15.0, 16.0, 3.0]
    let f3 = makeFloatSlice(101)

    for (test in [
            (f1, 30.0, 20.0),
            (f1, 40.0, 20.0),
            (f1, 50.0, 35.0),
            (f1, 75.0, 40.0),
            (f1, 95.0, 50.0),
            (f1, 99.0, 50.0),
            (f1, 99.9, 50.0),
            (f1, 100.0, 50.0),
            (f2, 25.0, 7.0),
            (f2, 50.0, 8.0),
            (f2, 75.0, 15.0),
            (f2, 100.0, 20.0),
            (f3, 1.0, 100.0),
            (f3, 99.0, 9900.0),
            (f3, 100.0, 10000.0),
            (f3, 0.0, 0.0)
        ]) {
        @Assert(test[2],percentileNearestRank(test[0],test[1]))
    }

    @AssertThrows[EmptyInputException](percentileNearestRank([],50.0))
    @AssertThrows[BoundException](percentileNearestRank([1.0, 2.0, 3.0, 4.0, 5.0],-0.01))
    @AssertThrows[BoundException](percentileNearestRank([1.0, 2.0, 3.0, 4.0, 5.0],110.0))
}

@Test
@Configure[baseline: "basePercentile"]
class banchmarkPercentile {
    @Bench
    func basePercentile() {
        percentile(makeFloatSlice(1), 50.0)
    }

    @Bench
    func benchmarkPercentileSmallFloatSlice() {
        percentile(makeFloatSlice(5), 50.0)
    }

    @Bench
    func benchmarkPercentileLargeFloatSlice() {
        percentile(makeFloatSlice(100000), 50.0)
    }
}
