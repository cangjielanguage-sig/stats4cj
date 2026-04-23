package stats4cj

import stats4cj.exception.*
import std.math.*

public func medianAbsoluteDeviation(input: Array<Float64>): Float64 {
    return medianAbsoluteDeviationPopulation(input)
}

func medianAbsoluteDeviationPopulation(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let m = input |> copyslice |> median
    // return input |> map {p => abs(p - m)} |> collectArray |> median
    return input.map{p: Float64 => abs(p - m)}.toArray() |> median
}

public func standardDeviation(input: Array<Float64>): Float64 {
    return standardDeviationPopulation(input)
}

public func standardDeviationPopulation(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return input |> populationVariance |> sqrt
}

public func standardDeviationSample(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    return input |> sampleVariance |> sqrt
}
