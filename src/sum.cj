package stats4cj

import stats4cj.exception.*
import std.collection.*

public func sum(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return input |> fold(0.0) {p, q => p + q}
}
