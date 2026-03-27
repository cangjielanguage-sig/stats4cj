package stats4cj

import stats4cj.exception.*
import std.collection.*

public func cumulativeSum(input: Array<Float64>): Array<Float64> {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let cumSun = Array<Float64>(input.size, repeat: 0.0)
    for (i in 0..input.size) {
        if (i == 0) {
            cumSun[i] = input[i]
        } else {
            cumSun[i] = input[i] + cumSun[i - 1]
        }
    }
    return cumSun
}
