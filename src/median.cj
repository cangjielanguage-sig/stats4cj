package stats4cj

import stats4cj.exception.*

public func median(input: Array<Float64>): Float64 {
    let c = sortedCopy(input)

    let l = c.size
    return if (c.isEmpty()) {
        throw EmptyInputException()
    } else if (l % 2 == 0) {
        mean(c[(l / 2 - 1)..(l / 2 + 1)])
    } else {
        c[l / 2]
    }
}
