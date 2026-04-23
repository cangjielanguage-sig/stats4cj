package stats4cj

import std.math.*

let _ = close(1.0, 1.0)
let _ = veryclose(1.0, 1.0)

func tolerance(a: Float64, b: Float64, e: Float64): Bool {
    if (a == b) {
        return true
    }

    let d = abs(a - b)
    var errorTolerance = e
    if (b != 0.0) {
        errorTolerance = abs(e * b)
    }
    return d < errorTolerance
}

func close(a: Float64, b: Float64): Bool {
    return tolerance(a, b, 1e-10)
}

func veryclose(a: Float64, b: Float64): Bool {
    return tolerance(a, b, 4e-14)
}
