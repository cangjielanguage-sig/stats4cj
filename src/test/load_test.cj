package stats4cj.test

import stats4cj.*
import std.collection.*
import std.io.*
import std.time.*
import std.unittest.*
import std.unittest.testmacro.*

// Any类型：混合类型
@Test
func testAny() {
    let arr00: Array<Any> = [1.0, "2", 3.0, UInt8(4), "-4.0", 5, Duration.minute]
    @Assert([1.0,2.0,3.0,4.0,-4.0,5.0,60.0],loadRawData(arr00))

    let arr01: Array<Any> = ["-345", "223", "-654.4", "194", "898.3"]
    @Assert([-345.0, 223.0, -654.4, 194.0, 898.3],loadRawData(arr01))

    let arr02: Array<Any> = [7862, 4234, 9872.1, 8794]
    @Assert([7862.0, 4234.0, 9872.1, 8794.0],loadRawData(arr02))

    let arr03: Array<Any> = [true, false, true, true, false]
    @Assert([1.0, 0.0, 1.0, 1.0, 0.0],loadRawData(arr03))

    let arr04: Array<Any> = [14.3, 26, 17.7, "shoe"]
    @Assert([14.3,26.0,17.7],loadRawData(arr04))

    let a: IntNative = 1
    let b: UIntNative = 2
    let arr05: Array<Any> = [a, b, 3i8, 4i16, 5i32, 6u8, 7u16, 8u32, 9u64]
    @Assert([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0],loadRawData(arr05))

    let arr06: Array<Any> = [14.3, 26, 17.7, (1, 2)]
    @AssertThrows[IllegalArgumentException](loadRawData(arr06))
}
// 非混合类型:数组
@Test
func testArr() {
    let arr1: Array<Bool> = [true, false, true, false, false]
    @Assert([1.0,0.0,1.0,0.0,0.0],loadRawData(arr1))

    let arr2: Array<Float64> = [10230.9823, 93432.9384, 23443.945, 12374.945]
    @Assert([10230.9823, 93432.9384, 23443.945, 12374.945],loadRawData(arr2))

    let arr3: Array<Duration> = [Duration.second, Duration.minute, Duration.hour, Duration.day]
    @Assert([1.0,60.0,3600.0,86400.0],loadRawData(arr3))

    let arr4: Array<String> = ["-843.2", "923", "hello", "-398", "1000.5"]
    @Assert([-843.2, 923.0, -398.0, 1000.5],loadRawData(arr4))

    let arr5: Array<UIntNative> = [34, 12, 65, 230, 30]
    @Assert([34.0, 12.0, 65.0, 230.0, 30.0],loadRawData(arr5))

    let arr6: Array<UInt8> = [34, 12, 65, 23, 255]
    @Assert([34.0, 12.0, 65.0, 23.0, 255.0],loadRawData(arr6))

    let arr7: Array<UInt16> = [34, 12, 65, 230, 65535]
    @Assert([34.0, 12.0, 65.0, 230.0, 65535.0],loadRawData(arr7))

    let arr8: Array<UInt32> = [34, 12, 65, 230, 4294967295]
    @Assert([34.0, 12.0, 65.0, 230.0, 4294967295.0],loadRawData(arr8))

    let arr9: Array<UInt64> = [34, 12, 65, 230, 18446744073709551615]
    @Assert([34.0, 12.0, 65.0, 230.0, 18446744073709551615.0],loadRawData(arr9))

    let arr10: Array<IntNative> = [-843, 923, -398, 1000]
    @Assert([-843.0, 923.0, -398.0, 1000.0],loadRawData(arr10))

    let arr11: Array<Int8> = [-43, 23, -128, 127]
    @Assert([-43.0, 23.0, -128.0, 127.0],loadRawData(arr11))

    let arr12: Array<Int16> = [-843, 923, -32768, 32767]
    @Assert([-843.0, 923.0, -32768.0, 32767.0],loadRawData(arr12))

    let arr13: Array<Int32> = [-843, 923, -2147483648, 2147483647]
    @Assert([-843.0, 923.0, -2147483648.0, 2147483647.0],loadRawData(arr13))

    let arr14: Array<Int64> = [-843, 923, -9223372036854775808, 9223372036854775807, 9223372036854775800]
    @Assert([-843.0, 923.0, -9223372036854775808.0, 9223372036854775807.0, 9223372036854775800.0],loadRawData(arr14))
}
// 非混合类型：Map   
@Test
func testMap() {
    let map1: HashMap<Int64, Bool> = HashMap([(0, true), (1, true), (2, false), (3, true), (4, false)])
    @Assert([1.0, 1.0, 0.0, 1.0, 0.0],loadRawData(map1))

    let map2: HashMap<Int64, Float64> = HashMap([(0, 68.6), (1, 72.1), (2, -33.3), (3, -99.2)])
    @Assert([68.6, 72.1, -33.3, -99.2],loadRawData(map2))

    let map4: HashMap<Int64, Duration> = HashMap(
        [(0, Duration.second), (1, Duration.minute), (3, Duration.hour), (4, Duration.day)])
    @Assert([1.0,60.0,3600.0,86400.0],loadRawData(map4))

    let map5: HashMap<Int64, String> = HashMap(
        [(0, "456"), (1, "758"), (2, "-9874"), (3, "-1981"), (4, "68.6"), (5, "72.1"), (6, "-33.3"), (7, "-99.2")])
    @Assert([456.0, 758.0, -9874.0, -1981.0, 68.6, 72.1, -33.3, -99.2],loadRawData(map5))

    let map6: HashMap<Int64, UIntNative> = HashMap<Int64, UIntNative>([(0, 4567), (1, 7580), (2, 98742), (3, 19817)])
    @Assert([4567.0, 7580.0, 98742.0, 19817.0],loadRawData(map6))

    let map7: HashMap<Int64, UInt8> = HashMap<Int64, UInt8>([(0, 34), (1, 12), (2, 65), (3, 23), (4, 255)])
    @Assert([34.0, 12.0, 65.0, 23.0, 255.0],loadRawData(map7))

    let map8: HashMap<Int64, UInt16> = HashMap<Int64, UInt16>([(0, 34), (1, 12), (2, 65), (3, 23), (4, 65535)])
    @Assert([34.0, 12.0, 65.0, 23.0, 65535.0],loadRawData(map8))

    let map9: HashMap<Int64, UInt32> = HashMap<Int64, UInt32>([(0, 34), (1, 12), (2, 65), (3, 23), (4, 4294967295)])
    @Assert([34.0, 12.0, 65.0, 23.0, 4294967295.0],loadRawData(map9))

    let map10: HashMap<Int64, UInt64> = HashMap<Int64, UInt64>([(0, 34), (1, 12), (2, 65), (3, 23),
        (4, 18446744073709551615)])
    @Assert([34.0, 12.0, 65.0, 23.0, 18446744073709551615.0],loadRawData(map10))

    let map11: HashMap<Int64, IntNative> = HashMap<Int64, IntNative>([(0, 456), (1, 758), (2, -9874), (3, -1981)])
    @Assert([456.0, 758.0, -9874.0, -1981.0],loadRawData(map11))

    let map12: HashMap<Int64, Int8> = HashMap<Int64, Int8>([(0, -43), (1, 23), (2, -128), (3, 127)])
    @Assert([-43.0, 23.0, -128.0, 127.0],loadRawData(map12))

    let map13: HashMap<Int64, Int16> = HashMap<Int64, Int16>([(0, -843), (1, 923), (2, -32768), (3, 32767)])
    @Assert([-843.0, 923.0, -32768.0, 32767.0],loadRawData(map13))

    let map14: HashMap<Int64, Int32> = HashMap<Int64, Int32>([(0, -843), (1, 923), (2, -2147483648), (3, 2147483647)])
    @Assert([-843.0, 923.0, -2147483648.0, 2147483647.0],loadRawData(map14))

    let map15: HashMap<Int64, Int64> = HashMap<Int64, Int64>(
        [(0, -843), (1, 923), (2, -9223372036854775808), (3, 9223372036854775807), (4, 9223372036854775800)])
    @Assert([-843.0, 923.0, -9223372036854775808.0, 9223372036854775807.0, 9223372036854775800.0],loadRawData(map15))
}

// 其他类型
@Test
func testOther() {
    let other1: String = "1 2 3.3 4.4"
    @Assert([1.0,2.0,3.3,4.4],loadRawData(other1))

    let other2 = ByteArrayStream()
    other2.write("1\n\n2 3.3\n  4.4".toArray())
    @Assert([1.0,2.0,3.3,4.4],loadRawData(other2))

    let other3 = (1, 2)
    @AssertThrows[IllegalArgumentException](loadRawData(other3))
}
