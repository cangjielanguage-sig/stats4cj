package stats4cj

import stats4cj.exception.*
import std.collection.*

public func mode(input: Array<Float64>): Array<Float64> {
    let l = input.size
    if (l == 1) {
        return input
    } else if (l == 0) {
        throw EmptyInputException()
    }

    let c = sortedCopyDif(input)
    let mode = ArrayList<Float64>(5)
    var (cnt, maxCnt) = (1, 1)
    for (i in 1..l) {
        if (c[i] == c[i - 1]) {
            cnt++
        } else if (cnt == maxCnt && maxCnt != 1) {
            mode.append(c[i - 1])
            cnt = 1
        } else if (cnt > maxCnt) {
            mode.clear()
            mode.append(c[i - 1])
            (maxCnt, cnt) = (cnt, 1)
        } else {
            cnt = 1
        }
    }

    if (cnt == maxCnt) {
        mode.append(c[l - 1])
    } else if (cnt > maxCnt) {
        mode.clear()
        mode.append(c[l - 1])
        maxCnt = cnt
    }

    if (maxCnt == 1 || mode.size * maxCnt == l && maxCnt != l) {
        return []
    }

    return mode.toArray()
}
