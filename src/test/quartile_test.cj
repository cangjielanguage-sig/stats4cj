package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testQuartile() {
    let s1 = [6.0, 7.0, 15.0, 36.0, 39.0, 40.0, 41.0, 42.0, 43.0, 47.0, 49.0]
    let s2 = [7.0, 15.0, 36.0, 39.0, 40.0, 41.0]

    for (test in [(s1, 15.0, 40.0, 43.0), (s2, 15.0, 37.5, 40.0)]) {
        let quartiles = quartile(test[0])
        @Assert(quartiles.Q1,test[1])
        @Assert(quartiles.Q2,test[2])
        @Assert(quartiles.Q3,test[3])
    }

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](quartile(empty))
}

@Test
func testInterQuartileRange() {
    let s1 = [102.0, 104.0, 105.0, 107.0, 108.0, 109.0, 110.0, 112.0, 115.0, 116.0, 118.0]
    @Assert(10.0, interQuartileRange(s1))

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](interQuartileRange(empty))
}

@Test
func testMidhinge() {
    let s1 = [1.0, 3.0, 4.0, 4.0, 6.0, 6.0, 6.0, 6.0, 7.0, 7.0, 7.0, 8.0, 8.0, 9.0, 9.0, 10.0, 11.0, 12.0, 13.0]
    @Assert(7.5, midhinge(s1))

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](midhinge(empty))
}

@Test
func testTrimean() {
    let s1 = [1.0, 3.0, 4.0, 4.0, 6.0, 6.0, 6.0, 6.0, 7.0, 7.0, 7.0, 8.0, 8.0, 9.0, 9.0, 10.0, 11.0, 12.0, 13.0]
    @Assert(7.25, trimean(s1))

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](trimean(empty))
}
