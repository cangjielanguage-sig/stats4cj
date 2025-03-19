package stats4cj

import stats4cj.exception.*
import std.collection.*

public struct Outliers {
    public Outliers(
        public let mild: Array<Float64>,
        public let extreme: Array<Float64>
    ) {}
}

public func quartileOutliers(input: Array<Float64>): Outliers {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let copy = sortedCopy(input)
    let qs = quartile(copy)
    let iqr = interQuartileRange(copy)

    let lif = qs.Q1 - (1.5 * iqr)
    let uif = qs.Q3 + (1.5 * iqr)
    let lof = qs.Q1 - (3.0 * iqr)
    let uof = qs.Q3 + (3.0 * iqr)

    let extreme = copy |> filter {p => p < lof || p > uof} |> collectArray
    let mild = copy |> filter {p => p > lof && p < lif || p > uif && p < uof} |> collectArray

    return Outliers(mild, extreme)
}
