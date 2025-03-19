package stats4cj

import stats4cj.exception.*

public class Quartiles {
    public Quartiles(
        public let Q1: Float64,
        public let Q2: Float64,
        public let Q3: Float64
    ) {}
}

public func quartile(input: Array<Float64>): Quartiles {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let il = input.size
    let copy = input |> sortedCopy
    let (c1, c2) = if (il % 2 == 0) {
        (il / 2, il / 2)
    } else {
        ((il - 1) / 2, (il - 1) / 2 + 1)
    }

    return Quartiles(median(copy[0..c1]), median(copy), median(copy[c2..il]))
}

public func interQuartileRange(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let qs = input |> quartile
    return qs.Q3 - qs.Q1
}

public func midhinge(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let qs = input |> quartile
    return (qs.Q1 + qs.Q3) / 2.0
}

public func trimean(input: Array<Float64>): Float64 {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let q = input |> sortedCopy |> quartile
    return (q.Q1 + q.Q2 * 2.0 + q.Q3) / 4.0
}
