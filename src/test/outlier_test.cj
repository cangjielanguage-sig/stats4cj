package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testQuartileOutliers() {
    let s1 = [-1000.0, 1.0, 3.0, 4.0, 4.0, 6.0, 6.0, 6.0, 6.0, 7.0, 8.0, 15.0, 18.0, 100.0]
    let o = quartileOutliers(s1)
    @Assert(15.0,o.mild[0])
    @Assert(18.0,o.mild[1])
    @Assert(-1000.0,o.extreme[0])
    @Assert(100.0,o.extreme[1])

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](quartileOutliers(empty))
}
