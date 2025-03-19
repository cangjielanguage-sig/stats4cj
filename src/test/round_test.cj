package stats4cj.test

import stats4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleRound() {
    let rounded = round(1.534424, 1)
    println(rounded)
    // Output: 1.5
}

@Test
func testRound() {
    for (test in [(0.1111, 1, 0.1), (-0.1111, 2, -0.11), (5.3253, 3, 5.325), (5.3258, 3, 5.326), (5.3253, 0, 5.0),
            (5.55, 1, 5.6)]) {
        @Assert(test[2],round(test[0], test[1]))
    }
}

@Test
@Configure[baseline: "baseRound"]
class banchmarkRound {
    @Bench
    func baseRound() {
        round(1.0, 1)
    }

    @Bench
    func benchmarkRound() {
        round(0.1111, 1)
    }
}
