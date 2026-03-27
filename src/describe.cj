package stats4cj

import stats4cj.exception.*
import std.collection.*
import std.convert.*
import std.math.*

public class Description {
    public var descriptionPercentiles: Array<DescriptionPercentile>
    public Description(
        public let count: Int64,
        public let mean: Float64,
        public let std: Float64,
        public let max: Float64,
        public let min: Float64,
        public let allowedNaN: Bool
    ) {
        descriptionPercentiles = Array<DescriptionPercentile>()
    }

    public func string(decimals: Int64): String {
        let builder = StringBuilder()

        builder.append("count\t${count}\n")
        builder.append("mean\t${mean.format(".${decimals}")}\n")
        builder.append("std\t${std.format(".${decimals}")}\n")
        builder.append("max\t${max.format(".${decimals}")}\n")
        builder.append("min\t${min.format(".${decimals}")}\n")
        descriptionPercentiles |>
            forEach {
            p => builder.append("${p.percentile.format(".2")}%\t${p.value.format(".${decimals}")}\n")
        }
        builder.append("nan OK\t${allowedNaN}")
        return builder.toString()
    }
}

public class DescriptionPercentile {
    public DescriptionPercentile(
        public let percentile: Float64,
        public let value: Float64
    ) {}
}

public func describe(input: Array<Float64>, allowNaN: Bool, percentiles: Array<Float64>): Description {
    return describePercentileFunc(input, allowNaN, percentiles, percentile)
}

func describePercentileFunc(input: Array<Float64>, allowNaN: Bool, percentiles: Array<Float64>,
    percentileFunc: (Array<Float64>, Float64) -> Float64): Description {
    if (input.isEmpty() && !allowNaN) {
        throw EmptyInputException()
    }

    let description = Description(
        input.size,
        mean(input),
        standardDeviation(input),
        max(input),
        min(input),
        allowNaN
    )

    let descriptionPercentiles = ArrayList<DescriptionPercentile>()
    percentiles |>
        forEach {
        p: Float64 => try {
            let value = percentileFunc(input, p)
            if (allowNaN) {
                descriptionPercentiles.add(DescriptionPercentile(p, value))
            }
        } catch (e: Exception) {
            if (allowNaN) {
                descriptionPercentiles.add(DescriptionPercentile(p, Float64.NaN))
            }
        }
    }
    description.descriptionPercentiles = descriptionPercentiles.toArray()
    return description
}
