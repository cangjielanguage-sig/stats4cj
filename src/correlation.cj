package stats4cj

import stats4cj.exception.*
import std.math.*

public func correlation(data1: Array<Float64>, data2: Array<Float64>): Float64 {
    let l1 = data1.size
    let l2 = data2.size
    if (l1 == 0 || l2 == 0) {
        throw EmptyInputException()
    }

    if (l1 != l2) {
        throw SizeException()
    }

    let sdev1 = standardDeviationPopulation(data1)
    let sdev2 = standardDeviationPopulation(data2)
    if (sdev1 == 0.0 || sdev2 == 0.0) {
        return 0.0
    }

    return covariancePopulation(data1, data2) / (sdev1 * sdev2)
}

public func pearson(data1: Array<Float64>, data2: Array<Float64>): Float64 {
    return correlation(data1, data2)
}

public func autoCorrelation(data: Array<Float64>, lags: Int64): Float64 {
    if (data.isEmpty()) {
        throw EmptyInputException()
    }

    let mean = mean(data)
    var result = 0.0
    var q = 0.0
    for (_ in 0..lags) {
        var v = pow((data[0] - mean), 2.0)
        for (i in 1..data.size) {
            let delta0 = data[i - 1] - mean
            let delta1 = data[i] - mean
            q += (delta0 * delta1 - q) / Float64(i + 1)
            v += (delta1 * delta1 - v) / Float64(i + 1)
        }
        result = q / v
    }
    return result
}
