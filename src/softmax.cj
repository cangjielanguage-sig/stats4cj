package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.math.*

public func softmax(input: Array<Float64>): Array<Float64> {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let c = max(input)
    // let s = input |> fold(0.0) {p, q => p + exp(q - c)}
    let s = input.iterator().fold(0.0) {p, q => p + exp(q - c)}
    return Array<Float64>(input.size, {i => exp(input[i] - c) / s})
}
