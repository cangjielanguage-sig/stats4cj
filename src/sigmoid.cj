package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.math.*

public func sigmoid(input: Array<Float64>): Array<Float64> {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return Array<Float64>(input.size, {i => 1.0 / (1.0 + exp(-input[i]))})
}
