package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.math.*

func validateData(dataPointX: Array<Float64>, dataPointY: Array<Float64>) {
    if (dataPointX.isEmpty() || dataPointY.isEmpty()) {
        throw EmptyInputException()
    }

    if (dataPointX.size != dataPointY.size) {
        throw SizeException()
    }
}

public func chebyshevDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64 {
    validateData(dataPointX, dataPointY)
    return 0..dataPointX.size |> map {p => abs(dataPointX[p] - dataPointY[p])} |> collectArray |> max
}

public func euclideanDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64 {
    validateData(dataPointX, dataPointY)
    return 0..dataPointX.size |> fold(0.0) {p, q => p + pow(dataPointX[q] - dataPointY[q], 2.0)} |> sqrt
}

public func manhattanDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64 {
    validateData(dataPointX, dataPointY)
    return 0..dataPointX.size |> fold(0.0) {p, q => p + abs(dataPointX[q] - dataPointY[q])}
}

public func minkowskiDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>, lambda: Float64): Float64 {
    validateData(dataPointX, dataPointY)
    let distance = pow(0..dataPointX.size |> fold(0.0) {p, q => p + pow(abs(dataPointX[q] - dataPointY[q]), lambda)},
        1.0 / lambda)
    return if (distance.isInf()) {
        throw OverflowException()
    } else {
        distance
    }
}
