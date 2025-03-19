package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleLinearRegression() {
    let data = [Coordinate(1.0, 2.3), Coordinate(2.0, 3.3), Coordinate(3.0, 3.7)]
    data |> linearRegression |> println
    // Output: [Coordinate{1.000000 2.400000}, Coordinate{2.000000 3.100000}, Coordinate{3.000000 3.800000}]
}

@Test
func testLinearRegression() {
    let data = [Coordinate(1.0, 2.3), Coordinate(2.0, 3.3), Coordinate(3.0, 3.7), Coordinate(4.0, 4.3),
        Coordinate(5.0, 5.3)]

    let r = data |> linearRegression
    @Assert(close(2.3800000000000026,r[0].Y))
    @Assert(veryclose(3.0800000000000014,r[1].Y))
    @Assert(3.7800000000000002,r[2].Y)
    @Assert(veryclose(4.479999999999999,r[3].Y))
    @Assert(veryclose(5.179999999999998,r[4].Y))

    let empty = Array<Coordinate>()
    @AssertThrows[EmptyInputException](empty|>linearRegression)
}

@Test
func testExponentialRegression() {
    let data = [Coordinate(1.0, 2.3), Coordinate(2.0, 3.3), Coordinate(3.0, 3.7), Coordinate(4.0, 4.3),
        Coordinate(5.0, 5.3)]

    let r = data |> exponentialRegression
    @Assert(2.515,round(r[0].Y,3))
    @Assert(3.032,round(r[1].Y,3))
    @Assert(3.655,round(r[2].Y,3))
    @Assert(4.407,round(r[3].Y,3))
    @Assert(5.313,round(r[4].Y,3))

    let empty = Array<Coordinate>()
    @AssertThrows[EmptyInputException](empty|>exponentialRegression)
}

@Test
func testExponentialRegressionYCoordErr() {
    let data = [Coordinate(1.0, -5.0), Coordinate(4.0, 25.0), Coordinate(6.0, 5.0)]
    @AssertThrows[YCoordException](data|>exponentialRegression)
}

@Test
func testLogarithmicRegression() {
    let data = [Coordinate(1.0, 2.3), Coordinate(2.0, 3.3), Coordinate(3.0, 3.7), Coordinate(4.0, 4.3),
        Coordinate(5.0, 5.3)]

    let r = data |> logarithmicRegression
    @Assert(close(2.1520822363811702,r[0].Y))
    @Assert(veryclose(3.3305559222492214,r[1].Y))
    @Assert(veryclose(4.019918836568674,r[2].Y))
    @Assert(veryclose(4.509029608117273,r[3].Y))
    @Assert(veryclose(4.888413396683663,r[4].Y))

    let empty = Array<Coordinate>()
    @AssertThrows[EmptyInputException](empty|>logarithmicRegression)
}
