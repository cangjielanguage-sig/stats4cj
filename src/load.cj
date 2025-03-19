package stats4cj

import std.collection.*
import std.convert.*
import std.io.*
import std.time.*

public func loadRawData(raw: Any): Array<Float64> {
    return match (raw) {
        // 数组类型
        case v: Array<UIntNative> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<UInt8> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<UInt16> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<UInt32> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<UInt64> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<Bool> => v |> map {
            p => if (p) {
                Float64(1.0)
            } else {
                Float64(0.0)
            }
        } |> collectArray
        case v: Array<Float64> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<IntNative> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<Int8> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<Int16> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<Int32> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<Int64> => v |> map {p => Float64(p)} |> collectArray
        case v: Array<String> => v |> filterMap {p => Float64.tryParse(p)} |> collectArray
        case v: Array<Duration> => v |> map {p => Float64(p.toSeconds())} |> collectArray

        // Map类型
        case v: HashMap<Int64, IntNative> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Int8> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Int16> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Int32> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Int64> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, String> => v |> filterMap {p => Float64.tryParse(p[1])} |> collectArray
        case v: HashMap<Int64, UIntNative> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, UInt8> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, UInt16> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, UInt32> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, UInt64> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Bool> => v |> map {
            p => if (p[1]) {
                Float64(1.0)
            } else {
                Float64(0.0)
            }
        } |> collectArray
        case v: HashMap<Int64, Float64> => v |> map {p => Float64(p[1])} |> collectArray
        case v: HashMap<Int64, Duration> => v |> map {p => Float64(p[1].toSeconds())} |> collectArray

        // 其他类型
        case v: String => v.split(" ", removeEmpty: true) |> filterMap {p => Float64.tryParse(p)} |> collectArray
        case v: InputStream =>
            let result = ArrayList<Float64>()
            let stringReader = StringReader(v)
            while (let Some(r) <- stringReader.readln()) {
                result.appendAll(r.split(" ", removeEmpty: true) |> filterMap {p => Float64.tryParse(p)} |> collectArray
                )
            }
            result.toArray()
        // Any类型
        case v: Array<Any> => loadAny(v)

        // 不支持数据类型
        case _ => throw IllegalArgumentException("The data type is not supported")
    }
}

private func loadAny(raw: Array<Any>): Array<Float64> {
    let result = ArrayList<Float64>()
    for (data in raw) {
        match (data) {
            case v: IntNative => result.append(Float64(v))
            case v: Int8 => result.append(Float64(v))
            case v: Int16 => result.append(Float64(v))
            case v: Int32 => result.append(Float64(v))
            case v: Int64 => result.append(Float64(v))
            case v: UIntNative => result.append(Float64(v))
            case v: UInt8 => result.append(Float64(v))
            case v: UInt16 => result.append(Float64(v))
            case v: UInt32 => result.append(Float64(v))
            case v: UInt64 => result.append(Float64(v))
            case v: Bool => result.append(if (v) {
                Float64(1.0)
            } else {
                Float64(0.0)
            })
            case v: Float64 => result.append(v)
            case v: Duration => result.append(Float64((v.toSeconds())))
            case v: String =>
                let parse = Float64.tryParse(v)
                if (let Some(parseFloat) <- parse) {
                    result.append(parseFloat)
                }

            case _ => throw IllegalArgumentException("The data type is not supported")
        }
    }
    return result.toArray()
}
