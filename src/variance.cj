package stats4cj

import stats4cj.exception.*

private func _variance(input: Array<Float64>, sample: Int64): Float64 {
    if (input.size == 0) {
        throw EmptyInputException()
    }

    let m = mean(input)
    var variance = 0.0
    for (n in input) {
        variance += (n - m) * (n - m)
    }

    return variance / Float64((input.size - 1 * sample))
}

public func variance(input: Array<Float64>): Float64 {
    return populationVariance(input)
}

public func populationVariance(input: Array<Float64>): Float64 {
    return _variance(input, 0)
}

public func sampleVariance(input: Array<Float64>): Float64 {
    return _variance(input, 1)
}

public func covariance(data1: Array<Float64>, data2: Array<Float64>): Float64 {
    let l1 = data1.size
    let l2 = data2.size

    if (data1.isEmpty() || data2.isEmpty()) {
        throw EmptyInputException()
    }

    if (l1 != l2) {
        throw SizeException()
    }

    let m1 = mean(data1)
    let m2 = mean(data2)
    var ss = 0.0
    for (i in 0..l1) {
        let delta1 = data1[i] - m1
        let delta2 = data2[i] - m2
        ss += (delta1 * delta2 - ss) / Float64(i + 1)
    }

    return ss * Float64(l1) / Float64(l1 - 1)
}

public func covariancePopulation(data1: Array<Float64>, data2: Array<Float64>): Float64 {
    let l1 = data1.size
    let l2 = data2.size

    if (data1.isEmpty() || data2.isEmpty()) {
        throw EmptyInputException()
    }

    if (l1 != l2) {
        throw SizeException()
    }

    let m1 = mean(data1)
    let m2 = mean(data2)
    var s = 0.0
    for (i in 0..l1) {
        let delta1 = data1[i] - m1
        let delta2 = data2[i] - m2
        s += delta1 * delta2
    }

    return s / Float64(l1)
}
