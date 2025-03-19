package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.collection.min as stdmin

public func min(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return (input |> stdmin).getOrThrow()
}
