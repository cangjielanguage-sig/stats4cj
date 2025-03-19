package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
func exampleProbGeom() {
    let p = 0.5
    let a = 1
    let b = 2
    let chance = probGeom(a, b, p)
    println(chance)
    // Output: 0.25
}

@Test
func testProbGeomLarge() {
    let p = 0.5
    let a = 1
    let b = 10000
    @Assert(0.5,probGeom(a, b, p))
}

@Test
func testErrBoundsProbGeom() {
    let p = 0.5
    let a = -1
    let b = 4
    @AssertThrows[BoundException](probGeom(a, b, p))
}

@Test
func exampleExpGeom() {
    let p = 0.5
    let exp = expGeom(p)
    println(exp)
    // Output: 2.0
}

@Test
func testExpGeom() {
    let p = 0.5
    @Assert(2.0,expGeom(p))
}

@Test
func testErrExpGeom() {
    let p = -1.0
    @AssertThrows[BoundException](expGeom(p))
}

@Test
func exampleVarGeom() {
    let p = 0.5
    let vari = varGeom(p)
    println(vari)
    // Output: 2.0
}

@Test
func testVarGeom() {
    let p = 0.25
    @Assert(12.0,varGeom(p))
}

@Test
func testErrVarGeom() {
    let p = -1.0
    @AssertThrows[BoundException](varGeom(p))
}
