package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func testDescribeValidDataset() {
    describe([1.0, 2.0, 3.0], false, [25.0, 50.0, 75.0])
}

@Test
func testDescribeEmptyDataset() {
    @AssertThrows[EmptyInputException](describe([], false, []))
}

@Test
func testDescribeValidDatasetNaN() {
    let description = describe([1.0, 2.0, 3.0], false, [25.0, 50.0, 75.0])
    @Assert(!description.max.isNaN())
}

@Test
func testDescribeValues() {
    let dataset = [1.0, 2.0, 3.0]
    let percentiles = [25.0, 50.0, 75.0]
    let description = describe(dataset, true, percentiles)
    @Assert(dataset.size, description.count)
    @Assert(percentiles.size, description.descriptionPercentiles.size)
    @Assert(max(dataset), description.max)
    @Assert(min(dataset), description.min)
    @Assert(mean(dataset), description.mean)
    @Assert(standardDeviation(dataset), description.std)
}

@Test
func testDescribeString() {
    let description = describe([1.0, 2.0, 3.0], true, [25.0, 50.0, 75.0])
    @Assert("count\t3\nmean\t2.00\nstd\t0.82\nmax\t3.00\nmin\t1.00\n25.00%\tnan\n50.00%\t1.50\n75.00%\t2.50\nnan OK\ttrue", description.string(2))
}
