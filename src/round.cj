package stats4cj

import std.math.*

public func round(input: Float64, places: Int64): Float64 {
    let precision = pow(10.0, Float64(places))
    let digit = input * precision
    let rounded = round(digit)
    return rounded / precision
}
