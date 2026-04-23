package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.math.*

public type Series = Array<Coordinate>

public class Coordinate <: ToString {
    public Coordinate(
        public let X: Float64,
        public let Y: Float64
    ) {}

    public override func toString(): String {
        return "Coordinate{${X} ${Y}}"
    }
}

public func linearRegression(s: Series): Series {
    if (s.isEmpty()) {
        throw EmptyInputException()
    }

    let sum = Array<Float64>(5, repeat: 0.0)
    s |> forEach {
        p =>
        sum[0] += p.X
        sum[1] += p.Y
        sum[2] += p.X * p.X
        sum[3] += p.X * p.Y
        sum[4] += p.X * p.Y
    }

    let f = Float64(s.size)
    let gradient = (f * sum[3] - sum[0] * sum[1]) / (f * sum[2] - sum[0] * sum[0])
    let intercept = (sum[1] / f) - (gradient * sum[0] / f)

    return s |> map {p => Coordinate(p.X, p.X * gradient + intercept)} |> collectArray
}

public func exponentialRegression(s: Series): Series {
    if (s.isEmpty()) {
        throw EmptyInputException()
    }

    let sum = Array<Float64>(6, repeat: 0.0)
    s |> inspect {
        p => if (p.Y < 0.0) {
            throw YCoordException()
        }
    } |>
        forEach {
        p =>
        sum[0] += p.X
        sum[1] += p.Y
        sum[2] += p.X * p.X * p.Y
        sum[3] += p.Y * log(p.Y)
        sum[4] += p.X * p.Y * log(p.Y)
        sum[5] += p.X * p.Y
    }

    let denominator = (sum[1] * sum[2] - sum[5] * sum[5])
    let a = exp((sum[2] * sum[3] - sum[5] * sum[4]) / denominator)
    let b = (sum[1] * sum[4] - sum[5] * sum[3]) / denominator
    return s |> map {p => Coordinate(p.X, a * exp(b * p.X))} |> collectArray
}

public func logarithmicRegression(s: Series): Series {
    if (s.isEmpty()) {
        throw EmptyInputException()
    }

    let sum = Array<Float64>(4, repeat: 0.0)
    s |> forEach {
        p =>
        sum[0] += log(p.X)
        sum[1] += p.Y * log(p.X)
        sum[2] += p.Y
        sum[3] += pow(log(p.X), 2)
    }

    let f = Float64(s.size)
    let a = (f * sum[1] - sum[2] * sum[0]) / (f * sum[3] - sum[0] * sum[0])
    let b = (sum[2] - a * sum[0]) / f
    return s |> map {p => Coordinate(p.X, a * log(p.X) + b)} |> collectArray
}
