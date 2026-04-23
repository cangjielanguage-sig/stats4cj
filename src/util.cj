package stats4cj

import std.sort.*
import std.time.*

func float64ToInt(input: Float64): Int64 {
    return Int64(round(input, 0))
}

func unixnano(): Int64 {
    return DateTime.nowUTC().nanosecond
}

func copyslice(input: Array<Float64>): Array<Float64> {
    return input.clone()
}

func sortedCopy(input: Array<Float64>): Array<Float64> {
    let copy = copyslice(input)
    sort(copy, stable: true)
    return copy
}

func sortedCopyDif(input: Array<Float64>): Array<Float64> {
    if (float64sAreSorted(input)) {
        return input
    }

    return sortedCopy(input)
}
