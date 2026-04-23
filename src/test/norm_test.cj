package stats4cj.test

import stats4cj.*
import stats4cj.exception.*
import std.unittest.*
import std.unittest.testmacro.*
import std.math.*

@Test
func testNormPpf() {
    @Assert(0.0,normPpf(0.5,0.0,1.0))
    @Assert(veryclose(-1.2815515655446004,normPpf(0.1, 0.0, 1.0)))
    @Assert(veryclose(-2.817096255323953,normPpf(0.002423, 0.0, 1.0)))
    @Assert(close(2.817096255323956,normPpf(1.0-0.002423, 0.0, 1.0)))

    @Assert(normPpf(1.1, 0.0, 1.0).isNaN())
    @Assert(normPpf(-1.1, 0.0, 1.0).isNaN())
    @Assert(normPpf(0.0,0.0,1.0),-Float64.Inf)
    @Assert(normPpf(1.0,0.0,1.0),Float64.Inf)
}

@Test
func testNormCdf() {
    @Assert(0.5,normCdf(0.0,0.0,1.0))
    @Assert(tolerance(0.6914624612740131, normCdf(0.5,0.0,1.0), 1e-10))
    @Assert(tolerance(0.3085375387259869,normCdf(-0.5,0.0,1.0), 1e-10))
}

@Test
func testNormPdf() {
    @Assert(close(0.35206532676429947,normPdf(0.5,0.0,1.0)))
    @Assert(close(0.3989422804014327,normPdf(0.0,0.0,1.0)))
    @Assert(close(0.35206532676429947,normPdf(-0.5,0.0,1.0)))
}

@Test
func testNormLogPdf() {
    @Assert(close(-0.9189385332046727,normLogPdf(0.0,0.0,1.0)))
}

@Test
func testNormLogCdf() {
    @Assert(tolerance(-0.36894641528865635,normLogCdf(0.5,0.0,1.0), 1e-10))
}

@Test
func testNormIsf() {
    @Assert(0.0,normIsf(0.5,0.0,1.0))
    @Assert(veryclose(1.2815515655446004,normIsf(0.1,0.0,1.0)))
}

@Test
func testNormSf() {
    @Assert(veryclose(0.3085375387259869,normSf(0.5,0.0,1.0)))
}

@Test
func testNormLogSf() {
    @Assert(veryclose(-1.1759117615936185,normLogSf(0.5,0.0,1.0)))
}

@Test
func testNormMoment() {
    @Assert(3.0,normMoment(4,0.0,1.0))
}

@Test
func testNormStats() {
    @Assert([0.0],normStats(0.0, 1.0, "m"))
    @Assert([1.0],normStats(0.0, 1.0, "v"))
    @Assert([0.0],normStats(0.0, 1.0, "s"))
    @Assert([0.0],normStats(0.0, 1.0, "k"))
}

@Test
func testNormEntropy() {
    @Assert(1.4189385332046727,normEntropy(0.0,1.0))
}

@Test
func testNormFit() {
    @Assert([2.25, 1.479019945774904],normFit([0.0, 2.0, 3.0, 4.0]))
}

@Test
func testNormInterval() {
    @Assert([-0.6744897501960818, 0.674489750196082],normInterVal(0.5, 0.0, 1.0))
}

@Test
func testNormMean() {
    @Assert(0.0,normMean(0.0,1.0))
}

@Test
func testNormMedian() {
    @Assert(0.0,normMedian(0.0,1.0))
}

@Test
func testNormVar() {
    @Assert(1.0,normVar(0.0,1.0))
}

@Test
func testNormStd() {
    @Assert(1.0,normStd(0.0,1.0))
}

@Test
func testNormPpfRvs() {
    @Assert(101,normPpfRvs(0.0,1.0,101).size)
}

@Test
func testNormBoxMullerRvs() {
    @Assert(101,normBoxMullerRvs(0.0,1.0,101).size)
}

@Test
func testNcr() {
    @Assert(4, ncr(4,1))
    @Assert(4, ncr(4,3))
}
