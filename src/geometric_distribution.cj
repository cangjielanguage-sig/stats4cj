package stats4cj

import stats4cj.exception.*
import std.math.*

public func probGeom(a: Int64, b: Int64, p: Float64): Float64 {
    if (a > b || a < 1) {
        throw BoundException()
    }

    var prob = 0.0
    let q = 1.0 - p
    for (k in a + 1..=b) {
        prob += p * pow(q, Float64(k - 1))
    }

    return prob
}

public func expGeom(p: Float64): Float64 {
    if (p > 1.0 || p < 0.0) {
        throw BoundException()
    }

    return 1.0 / p
}

public func varGeom(p: Float64): Float64 {
    if (p > 1.0 || p < 0.0) {
        throw BoundException()
    }

    return (1.0 - p) / pow(p, 2.0)
}
