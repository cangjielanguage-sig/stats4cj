package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleSigmoid() {
    let s = sigmoid(3.0, 1.0, 2.1)
    println(s)
    // Output: [0.952574, 0.731059, 0.890903]
}

@Test
func testSigmoidEmptyInput() {
    let empty = Array<Float64>()
    @AssertThrows[EmptyInputException](sigmoid(empty))
}

@Test
func testSigmoid() {
    let sm = sigmoid([-0.54761371, 17.04850603, 4.86054302])
    @Assert(0.3664182235138545,sm[0])
    @Assert(0.9999999605608187,sm[1])
    @Assert(0.9923132671908277,sm[2])
}
