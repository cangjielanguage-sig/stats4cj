package stats4cj

import std.collection.*
import std.math.*
import std.random.*

public func normPpfRvs(loc: Float64, scale: Float64, size: Int64): Array<Float64> {
    let rand = Random(UInt64(unixnano()))
    return Array<Float64>(size, {_ => normPdf(rand.nextFloat64(), loc, scale)})
}

public func normBoxMullerRvs(loc: Float64, scale: Float64, size: Int64): Array<Float64> {
    let rand = Random(UInt64(unixnano()))
    let toReturn = ArrayList<Float64>()
    for (i in 0..Int64(Float64(size / 2) + Float64(size % 2))) {
        let u1 = rand.nextFloat64()
        let u2 = rand.nextFloat64()

        let x1 = loc + (scale * (sqrt(-2.0 * log(u1)) * cos(2.0 * Float64.getPI() * u2)))
        toReturn.add(x1)
        if ((i + 1) * 2 <= size) {
            let x2 = loc + (scale * (sqrt(-2.0 * log(u1)) * sin(2.0 * Float64.getPI() * u2)))
            toReturn.add(x2)
        }
    }

    return toReturn.toArray()
}

public func normPdf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return exp(-pow(x - loc, 2) / 2.0 * pow(scale, 2)) / (scale * sqrt(2.0 * Float64.getPI()))
}

public func normLogPdf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return normPdf(x, loc, scale) |> log
}

public func normCdf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return 0.5 * (1.0 + erf((x - loc) / (scale * sqrt(2.0))))
}

public func normLogCdf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return normCdf(x, loc, scale) |> log
}

public func normSf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return 1.0 - normCdf(x, loc, scale)
}

public func normLogSf(x: Float64, loc: Float64, scale: Float64): Float64 {
    return normSf(x, loc, scale) |> log
}

public func normPpf(p: Float64, loc: Float64, scale: Float64): Float64 {
    const a1 = -3.969683028665376e1
    const a2 = 2.209460984245205e2
    const a3 = -2.759285104469687e2
    const a4 = 1.383577518672690e2
    const a5 = -3.066479806614716e1
    const a6 = 2.506628277459239e0

    const b1 = -5.447609879822406e1
    const b2 = 1.615858368580409e2
    const b3 = -1.556989798598866e2
    const b4 = 6.680131188771972e1
    const b5 = -1.328068155288572e1

    const c1 = -7.784894002430293e-3
    const c2 = -3.223964580411365e-1
    const c3 = -2.400758277161838e0
    const c4 = -2.549732539343734e0
    const c5 = 4.374664141464968e0
    const c6 = 2.938163982698783e0

    const d1 = 7.784695709041462e-3
    const d2 = 3.224671290700398e-1
    const d3 = 2.445134137142996e0
    const d4 = 3.754408661907416e0
    const plow = 0.02425
    const phigh = 1.0 - plow

    if (p < 0.0 || p > 1.0) {
        return Float64.NaN
    } else if (p == 0.0) {
        return -Float64.Inf
    } else if (p == 1.0) {
        return Float64.Inf
    }

    var x = if (p < plow) {
        let q = sqrt(-2.0 * log(p))
        (((((c1 * q + c2) * q + c3) * q + c4) * q + c5) * q + c6) / ((((d1 * q + d2) * q + d3) * q + d4) * q + 1.0)
    } else if (phigh < p) {
        let q = sqrt(-2.0 * log(1.0 - p))
        -(((((c1 * q + c2) * q + c3) * q + c4) * q + c5) * q + c6) / ((((d1 * q + d2) * q + d3) * q + d4) * q + 1.0)
    } else {
        let q = p - 0.5
        let r = q * q
        (((((a1 * r + a2) * r + a3) * r + a4) * r + a5) * r + a6) * q / (((((b1 * r + b2) * r + b3) * r + b4) * r + b5) *
            r + 1.0)
    }

    let e = 0.5 * (1.0 - erf(-x / sqrt(2.0))) - p
    let u = e * sqrt(2.0 * Float64.getPI()) * exp(x * x / 2.0)
    x = x - u / (1.0 + x * u / 2.0)

    return x * scale + loc
}

public func normIsf(p: Float64, loc: Float64, scale: Float64): Float64 {
    return -normPpf(p, loc, scale)
}

public func normMoment(n: Int64, loc: Float64, scale: Float64): Float64 {
    return 0..=n |> filter {p => (n - p) % 2 == 0} |>
        fold(0.0) {
        p, q => p + Float64(ncr(n, q)) * (pow(loc, Float64(q))) * (pow(scale, Float64(n - q))) * (Float64(factorial(
            n - q)) / ((pow(2.0, Float64((n - q) / 2))) * Float64(factorial((n - q) / 2))))
    }
}

public func normStats(loc: Float64, scale: Float64, moments: String): Array<Float64> {
    let toReturn = ArrayList<Float64>()
    if (moments.contains("m")) {
        toReturn.add(loc)
    }

    if (moments.contains("v")) {
        toReturn.add(pow(scale, 2.0))
    }

    if (moments.contains("s")) {
        toReturn.add(0.0)
    }

    if (moments.contains("k")) {
        toReturn.add(0.0)
    }

    return toReturn.toArray()
}

public func normEntropy(loc: Float64, scale: Float64): Float64 {
    let _ = loc
    return log(scale * sqrt(2.0 * Float64.getPI() * Float64.getE()))
}

public func normFit(data: Array<Float64>): Array<Float64> {
    // let mean = (data |> fold(0.0) {p, q => p + q}) / Float64(data.size)
    // let stdNumerator = data |> fold(0.0) {p, q => p + pow(q - mean, 2.0)}
    let mean = (data.iterator().fold(0.0) {p, q => p + q}) / Float64(data.size)
    let stdNumerator = data.iterator().fold(0.0) {p, q => p + pow(q - mean, 2.0)}

    return [mean, sqrt(stdNumerator / Float64(data.size))]
}

public func normMedian(loc: Float64, scale: Float64): Float64 {
    let _ = scale
    return loc
}

public func normMean(loc: Float64, scale: Float64): Float64 {
    let _ = scale
    return loc
}

public func normVar(loc: Float64, scale: Float64): Float64 {
    let _ = loc
    return pow(scale, 2.0)
}

public func normStd(loc: Float64, scale: Float64): Float64 {
    let _ = loc
    return scale
}

public func normInterVal(alpha: Float64, loc: Float64, scale: Float64): Array<Float64> {
    let q1 = (1.0 - alpha) / 2.0
    let q2 = (1.0 + alpha) / 2.0
    let a = normPpf(q1, loc, scale)
    let b = normPpf(q2, loc, scale)
    return [a, b]
}

func factorial(x: Int64): Int64 {
    if (x == 0) {
        return 1
    }
    return x * factorial(x - 1)
}

func ncr(n: Int64, r: Int64): Int64 {
    if (n <= 1 || r == 0 || n == r) {
        return 1
    }

    let newR = min(n - r, r)
    if (newR == 1) {
        return n
    }

    var ret = n - r + 1
    var i = ret + 1
    for (j in 2..=r) {
        ret *= i / j
        i++
    }
    return ret
}
