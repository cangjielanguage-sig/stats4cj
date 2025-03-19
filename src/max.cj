package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.collection.max as stdMax

public func max(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return (input |> stdMax).getOrThrow()
}
