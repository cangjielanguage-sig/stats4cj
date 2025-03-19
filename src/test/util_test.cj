package stats4cj.test

import stats4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testFloat64ToInt() {
    @Assert(234,float64ToInt(234.0234))
    @Assert(-234,float64ToInt(-234.0234))
    @Assert(1,float64ToInt(1.0))
}
