package stats4cj

import stats4cj.exception.*
import std.random.*
import std.sort.*
import std.time.*

public func sample(input: Array<Float64>, takeNum: Int64, replacement: Bool): Array<Float64> {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let length = input.size
    return if (replacement) {
        let rand = Random(UInt64(unixnano()))
        Array<Float64>(takeNum, item: input[rand.nextInt64(length)])
    } else if (!replacement && takeNum <= length) {
        let perm = perm(length)
        Array<Float64>(takeNum, {i => input[perm[i]]})
    } else {
        throw BoundException()
    }
}

public func stableSample(input: Array<Float64>, takeNum: Int64): Array<Float64> {
    if (input.isEmpty()) {
        throw EmptyInputException()
    }

    let length = input.size
    return if (takeNum <= length) {
        let perm = perm(length)[0..takeNum]
        stableSort(perm)
        Array<Float64>(takeNum, {i => input[perm[i]]})
    } else {
        throw BoundException()
    }
}
