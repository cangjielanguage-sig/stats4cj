package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.math.*

public func mean(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return (input |> fold(0.0) {p, q => p + q}) / Float64(input.size)
}

public func geometricMean(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let p = input |> filter {p => p != 0.0} |> fold(1.0) {p, q => q * p}
    return pow(p, 1.0 / Float64(input.size))
}

public func harmonicMean(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    var p = 0.0
    for (n in input) {
        if (n < 0.0) {
            throw NegativeException()
        } else if (n == 0.0) {
            throw ZeroException()
        }

        p += (1.0 / n)
    }

    return Float64(input.size) / p
}
