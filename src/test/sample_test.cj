package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testSample() {
    @AssertThrows[EmptyInputException](sample([],10,false))
    @AssertThrows[BoundException](sample([0.1,0.2],10,false))
}

@Test
func testSampleWithoutReplacement() {
    let arr = [0.1, 0.2, 0.3, 0.4, 0.5]
    let result = sample(arr, 5, false)
    let checks = HashSet<Float64>()

    if (result |> any {p => !checks.add(p)}) {
        @Fail("There are same numbers in sample")
    }
}

@Test
func testSampleWithReplacement() {
    let arr = [0.1, 0.2, 0.3, 0.4, 0.5]
    let numsamples = 100
    let result = sample(arr, numsamples, true)
    @Assert(numsamples,result.size)
}

@Test
func testStableSample() {
    @AssertThrows[EmptyInputException](stableSample([],10))
    @AssertThrows[BoundException](stableSample([1.0,2.0],10))

    let arr = [1.0, 3.0, 2.0, -1.0, 5.0]
    let locations = HashMap([(1.0, 0), (3.0, 1), (2.0, 2), (-1.0, 3), (5.0, 4)])
    let ret = stableSample(arr, 3)
    @Assert(3,ret.size)
    for (i in 1..3) {
        if (locations[ret[i]] < locations[ret[i - 1]]) {
            @Fail("doesn't keep order")
        }
    }
}
