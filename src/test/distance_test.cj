package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

let minkowskiDistanceTestMatrix = [
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 1.0, 24.0),
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 2.0, 10.583005244258363),
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 99.0, 6.042156326301)
]
let distanceTestMatrix = [
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 6.0, chebyshevDistance),
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 24.0, manhattanDistance),
    ([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0], [8.0, 7.0, 6.0, 5.0, 4.0, 3.0, 2.0], 10.583005244258363, euclideanDistance)
]

@Test
func testMinkowskiDistance() {
    for (test in minkowskiDistanceTestMatrix) {
        @Assert(veryclose(test[3],minkowskiDistance(test[0],test[1],test[2])))
    }

    @AssertThrows[EmptyInputException](minkowskiDistance([],[],3.0))
    @AssertThrows[SizeException](minkowskiDistance([1.0,2.0,3.0],[1.0,4.0],3.0))
    @AssertThrows[OverflowException](minkowskiDistance([999.0,999.0,999.0],[1.0,1.0,1.0],1000.0))
}

@Test
func testDataSetDistances() {
    for (test in distanceTestMatrix) {
        @Assert(test[2],test[3](test[0],test[1]))

        @AssertThrows[EmptyInputException](test[3]([],[]))
        @AssertThrows[SizeException](test[3]([1.0,2.0,3.0],[1.0,4.0]))
    }
}
