package stats4cj

import std.collection.*
import std.math.*

public func entropy(input: Array<Float64>): Float64 {
    let normalizeInput = input |> normalize
    return -(normalizeInput |> filter {p => p != 0.0} |> fold(0.0) {p, q => p + q * log(q)})
}

public func normalize(input: Array<Float64>): Array<Float64> {
    let sum = sum(input)
    return input |> map {p => p / sum} |> collectArray
}
