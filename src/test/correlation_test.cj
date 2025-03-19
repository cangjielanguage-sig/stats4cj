package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleCorrelation() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let s2 = [1.0, 2.0, 3.0, 5.0, 6.0]
    let rounded = round(correlation(s1, s2), 5)
    println(rounded)
    // Output: 0.99124
}

@Test
func testCorrelation() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let s2 = [10.0, -51.2, 8.0]
    let s3 = [1.0, 2.0, 3.0, 5.0, 6.0]
    let s4 = Array<Float64>()
    let s5 = [0.0, 0.0, 0.0]
    @Assert(veryclose(0.9912407071619302,correlation(s1,s3)))
    @Assert(veryclose(0.00,correlation(s5,s5)))

    @AssertThrows[EmptyInputException](correlation(s4,s4))
    @AssertThrows[SizeException](correlation(s1,s2))
}

@Test
func testPearson() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let s2 = [10.0, -51.2, 8.0]
    let s3 = [1.0, 2.0, 3.0, 5.0, 6.0]
    let s4 = Array<Float64>()
    let s5 = [0.0, 0.0, 0.0]
    @Assert(veryclose(0.9912407071619302,pearson(s1,s3)))
    @Assert(veryclose(0.00,pearson(s5,s5)))

    @AssertThrows[EmptyInputException](pearson(s4,s4))
    @AssertThrows[SizeException](pearson(s1,s2))
}

@Test
func exampleAutoCorrelation() {
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    let a = autoCorrelation(s1, 1)
    println(a)
    // Output: 0.4
}

@Test
func testAutoCorrelation(){
    let s1 = [1.0, 2.0, 3.0, 4.0, 5.0]
    @Assert(0.4,autoCorrelation(s1,1))

    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](autoCorrelation(empty,1))
}