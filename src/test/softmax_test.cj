package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleSoftMax() {
    let sm = softmax([3.0, 1.0, 0.2])
    println(sm)
    // Output: [0.836019, 0.113143, 0.050838]
}

@Test
func testSoftMaxEmptyInput() {
    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](softmax(empty))
}

@Test
func testSoftMax() {
    let sm = softmax([3.0, 1.0, 0.2])
    @Assert(0.8360188027814407,sm[0])
    @Assert(0.11314284146556013,sm[1])
    @Assert(0.05083835575299916,sm[2])
}
