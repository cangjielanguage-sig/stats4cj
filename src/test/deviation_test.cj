package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testMedianAbsoluteDeviation() {
    @Assert(1.00,round(medianAbsoluteDeviation([1.0,2.0,3.0]),2))
}

@Test
func TestMedianAbsoluteDeviationPopulation() {
    @Assert(1.00,round(medianAbsoluteDeviationPopulation([1.0,2.0,3.0]),2))
    @Assert(3.00,round(medianAbsoluteDeviationPopulation([-2.0, 0.0, 4.0, 5.0, 7.0]),2))
    @AssertThrows[EmptyInputException](medianAbsoluteDeviationPopulation([]))
}

@Test
func testStandardDeviation() {
    @Assert(0.82,round(standardDeviation([1.0,2.0,3.0]),2))
}

@Test
func testStandardDeviationPopulation() {
    @Assert(0.82,round(standardDeviationPopulation([1.0,2.0,3.0]),2))
    @Assert(0.94,round(standardDeviationPopulation([-1.0, -2.0, -3.3]),2))
    @AssertThrows[EmptyInputException](standardDeviationPopulation([]))
}

@Test
func testStandardDeviationSample() {
    @Assert(1.00,round(standardDeviationSample([1.0,2.0,3.0]),2))
    @Assert(1.15,round(standardDeviationSample([-1.0, -2.0, -3.3]),2))
    @AssertThrows[EmptyInputException](standardDeviationSample([]))
}
