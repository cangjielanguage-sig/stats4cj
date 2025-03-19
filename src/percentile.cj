package stats4cj

import stats4cj.exception.*
import std.math.*

public func percentile(input: Array<Float64>, percent: Float64): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    if (input.size == 1) {
        return input[0]
    }

    if (percent <= 0.0 || percent > 100.0) {
        throw BoundException()
    }

    let c = sortedCopy(input)
    let index = (percent / 100.0) * Float64(c.size)

    return if (index == Float64(Int64(index))) {
        c[Int64(index) - 1]
    } else if (index > 1.0) {
        mean([c[Int64(index) - 1], c[Int64(index)]])
    } else {
        throw BoundException()
    }
}

public func percentileNearestRank(input: Array<Float64>, percent: Float64): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    if (percent < 0.0 || percent > 100.0) {
        throw BoundException()
    }

    let c = sortedCopy(input)
    let il = input.size

    if (percent == 100.0) {
        return c[il - 1]
    }

    let or = Int64(Float64(il) * percent / 100.0 |> ceil)
    return if (or == 0) {
        c[0]
    } else {
        c[or - 1]
    }
}
