package stats4cj

import std.collection.*
import std.random.*
import std.time.*

let _ = makeFloatSlice(1)
let _ = makeRandFloatSlice(1)

func makeFloatSlice(c: Int64): Array<Float64> {
    return Array<Float64>(c, {i => Float64(i * 100)})
}

func makeRandFloatSlice(c: Int64): Array<Float64> {
    let rand = Random(UInt64(unixnano()))
    return Array<Float64>(c, {_ => Float64(rand.nextInt64(c) * 100)})
}

// else
public func float64sAreSorted(input: Array<Float64>): Bool {
    for (i in 1..input.size) {
        if (input[i] < input[i - 1]) {
            return false
        }
    }
    return true
}

public func perm(n: Int64): Array<Int64> {
    let m = Array(n, {i => i})
    let rand = Random(UInt64(unixnano()))
    for (i in n - 1..0 : -1) {
        let j = rand.nextInt64(i + 1)
        (m[i], m[j]) = (m[j], m[i])
    }

    return m
}
