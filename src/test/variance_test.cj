package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testVariance() {
    variance(loadRawData([1, 2, 3]))
}

@Test
func testPopulationVariance() {
    let empty: Array<Float64> = []
    @AssertThrows[EmptyInputException](populationVariance(empty))

    let pv = populationVariance([1.0, 2.0, 3.0])
    let a = round(pv, 1)
    @Assert(0.7,a)
}

@Test
func testSampleVariance() {
    let empty: Array<Float64> = []
    @AssertThrows[EmptyInputException](sampleVariance(empty))

    let m = sampleVariance([1.0, 2.0, 3.0])
    @Assert(1.0,m)
}

@Test
func testCovariance() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let s2 = [10.0, -51.2, 8.0]
    let s3 = [1.0, 2.0, 3.0, 5.0, 6.0]
    let s4 = Array<Float64>()

    @AssertThrows[SizeException](covariance(s1,s2))
    @Assert(3.2499999999999996,covariance(s1,s3))
    @AssertThrows[EmptyInputException](covariance(s4,s3))
}

@Test
func testCovariancePopulation() {
    let s1 = [1.0, 2.0, 3.5, 3.7, 8.0, 12.0]
    let s2 = [10.0, -51.2, 8.0]
    let s3 = [0.5, 1.0, 2.1, 3.4, 3.4, 4.0]
    let s4 = Array<Float64>()

    @AssertThrows[SizeException](covariancePopulation(s1,s2))
    @Assert(4.191666666666666,covariancePopulation(s1,s3))
    @AssertThrows[EmptyInputException](covariancePopulation(s4,s3))
}
