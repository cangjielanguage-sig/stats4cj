# stats4cj 库

### 介绍

stats4cj是一个仓颉实现的数学统计库，包括总体/样本均值、总体/样本方差、分位数、统计分布等多种数理统计函数。

### 1 主要接口
#### 1.1 自定义类
```cangjie
public class Description{
    /*
    * 数据数量
    */
    public let count: Int64
    /*
    * 数据均值
    */
    public let mean: Float64
    /*
    * 数据标准差
    */
    public let std: Float64
    /*
    * 数据最大值
    */
    public let max: Float64
    /*
    * 数据最小值
    */
    public let min: Float64
    /*
    * 是否允许nan值
    */
    public let allowedNaN: Bool
    /*
    * 数据中的各百分位取值
    */
    public var descriptionPercentiles: Array<DescriptionPercentile>

    /*
    * 将当前对象按照指定精度转换为字符串
    * 参数decimals 指定精度
    */
    public func string(decimals: Int64): String
}

public class DescriptionPercentile {
    /*
    * 百分位位标
    */
    public let percentile: Float64
    /*
    * 百分位值
    */
    public let value: Float64
}

public struct Outliers {
    /*
    * 温和异常值数组
    */
    public let mild: Array<Float64>
    /*
    * 极度异常值数组
    */
    public let extreme: Array<Float64>
}

public class Quartiles {
    /*
    * 第一四分位数
    */
    public let Q1: Float64
    /*
    * 第二四分位数
    */
    public let Q2: Float64
    /*
    * 第三四分位数
    */
    public let Q3: Float64
}
```
#### 1.2 函数接口

```cangjie
/*
* 接受任意类型的参数，将其转换成Float64数组；参数非法时抛出IllegalArgumentException异常
* 参数raw 原始数据 支持整型、浮点型、布尔值、字符串、Duration和上述混合类型及其数组
*/
public func loadRawData(raw: Any): Array<Float64>

/*
* 计算两组非空的长度相同的数据的相关系数；参数非法时抛出EmptyInputException和SizeException异常
* 参数data1 第一个数据集
* 参数data2 第二个数据集
*/
public func correlation(data1: Array<Float64>, data2: Array<Float64>): Float64 

/*
* 计算两组非空的长度相同的数据的皮尔逊相关系数；参数非法时抛出EmptyInputException和SizeException异常
* 参数data1 第一个数据集
* 参数data2 第二个数据集
*/
public func pearson(data1: Array<Float64>, data2: Array<Float64>): Float64 

/*
* 计算一个非空时间序列 data 在不同滞后阶数 lags 下的自相关系数；参数非法时抛出EmptyInputException异常
* 参数data 数据时间序列
* 参数lags 滞后阶数
*/
public func autoCorrelation(data: Array<Float64>, lags: Int64): Float64 

/*
* 计算一个非空数组的累积和数组；参数非法时抛出EmptyInputException异常
* 参数input 计算原始数组
*/
public func cumulativeSum(input: Array<Float64>): Array<Float64>

/*
* 判断一个数组是否是从小到大有序的
* 参数input 原始数组
*/
public func float64sAreSorted(input: Array<Float64>): Bool 

/*
* 获得[0,n-1]的随机全排列数组
* 参数n 数组大小（数据大小上限）
*/
public func perm(n: Int64): Array<Int64>

/*
* 获得一组数据的各种指标的描述对象
* 参数input 原始数组
* 参数allowNaN 是否允许结果中出现nan值
* 参数percentiles 需要得到的百分数
*/
public func describe(input: Array<Float64>, allowNaN: Bool, percentiles: Array<Float64>): Description

/*
* 计算输入数组的总体绝对中位差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func medianAbsoluteDeviation(input: Array<Float64>): Float64 

/*
* 计算输入数组的总体标准差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func standardDeviation(input: Array<Float64>): Float64 

/*
* 计算输入数组的总体标准差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func standardDeviationPopulation(input: Array<Float64>): Float64 

/*
* 计算输入数组的样本标准差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func standardDeviationSample(input: Array<Float64>): Float64

/*
* 计算两个数据点之间的切比雪夫距离; 参数非法时抛出EmptyInputException和SizeException异常
* 参数dataPointX 第一个数据点
* 参数dataPointY 第二个数据点
*/
public func chebyshevDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64

/*
* 计算两个数据点之间的欧几里得距离; 参数非法时抛出EmptyInputException和SizeException异常
* 参数dataPointX 第一个数据点
* 参数dataPointY 第二个数据点
*/
public func euclideanDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64

/*
* 计算两个数据点之间的曼哈顿距离; 参数非法时抛出EmptyInputException和SizeException异常
* 参数dataPointX 第一个数据点
* 参数dataPointY 第二个数据点
*/
public func manhattanDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>): Float64

/*
* 计算两个数据点之间的闵可夫斯基距离; 参数非法时抛出EmptyInputException和SizeException异常
* 参数dataPointX 第一个数据点
* 参数dataPointY 第二个数据点
*/
public func minkowskiDistance(dataPointX: Array<Float64>, dataPointY: Array<Float64>, lambda: Float64): Float64

/*
* 计算输入数组的信息熵； 参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func entropy(input: Array<Float64>): Float64

/*
* 将输入数组中的数据进行归一化； 参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func normalize(input: Array<Float64>): Array<Float64> 

/*
* 计算几何分布在区间[a, b]内的概率； 参数非法时抛出BoundException异常
* 参数a 区间左值
* 参数b 区间右值
* 参数p 几何分布参数
*/
public func probGeom(a: Int64, b: Int64, p: Float64): Float64

/*
* 计算几何分布的期望； 参数非法时抛出BoundException异常
* 参数p 几何分布参数
*/
public func expGeom(p: Float64): Float64 

/*
* 计算几何分布的方差； 参数非法时抛出BoundException异常
* 参数p 几何分布参数
*/
public func varGeom(p: Float64): Float64 

/*
* 计算一组数据的最大值；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func max(input: Array<Float64>): Float64

/*
* 计算一组数据的平均数；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func mean(input: Array<Float64>): Float64

/*
* 计算一组数据中所有非零元素的几何平均数；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func geometricMean(input: Array<Float64>): Float64 

/*
* 计算一组数据元素的调和平均数；参数非法时抛出EmptyInputException、NegativeException和ZeroException异常
* 参数input 原始数组
*/
public func harmonicMean(input: Array<Float64>): Float64 

/*
* 计算一组数据的中位数；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func median(input: Array<Float64>): Float64 

/*
* 计算一组数据的最小值；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func min(input: Array<Float64>): Float64 

/*
* 计算一组数据的众数；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func mode(input: Array<Float64>): Array<Float64> 

/*
* 生成指定数量的符合正态分布的随机数
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
* 参数size 生成数据的数量
*/
public func normPpfRvs(loc: Float64, scale: Float64, size: Int64): Array<Float64>

/*
* 生成指定数量的使用Box-Muller变换生成符合正态分布的随机数
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
* 参数size 生成数据的数量
*/
public func normBoxMullerRvs(loc: Float64, scale: Float64, size: Int64): Array<Float64>

/*
* 计算正态分布的概率密度函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normPdf(x: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的对数概率密度函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normLogPdf(x: Float64, loc: Float64, scale: Float64): Float64 

/*
* 计算正态分布的累积分布函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normCdf(x: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的对数累积分布函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normLogCdf(x: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的生存函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normSf(x: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的对数生存函数在给定点x处的值
* 参数x 求解的数据点
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normLogSf(x: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的分位数函数在给定概率p处的值
* 参数p 指定的概率p
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normPpf(p: Float64, loc: Float64, scale: Float64): Float64

/*
* 计算正态分布的逆生存函数在给定概率p处的值
* 参数p 指定的概率p
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normIsf(p: Float64, loc: Float64, scale: Float64): Float64 

/*
* 计算正态分布的n阶矩
* 参数n 求解的矩的阶数
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normMoment(n: Int64, loc: Float64, scale: Float64): Float64

/*
* 根据给定的moments字符串，返回正态分布的统计量：包括均值（"m"）、方差（"v"）、偏度（"s"）和峰度（"k"）
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
* 参数moments 指定要返回哪些统计量的字符串
*/
public func normStats(loc: Float64, scale: Float64, moments: String): Array<Float64>

/*
* 计算正态分布的熵
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normEntropy(loc: Float64, scale: Float64): Float64

/*
* 对给定的数据data进行正态分布的拟合，计算数据的均值和标准差
* 参数data 需要进行拟合的数据数组
*/
public func normFit(data: Array<Float64>): Array<Float64>

/*
* 返回正态分布的中位数
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normMedian(loc: Float64, scale: Float64): Float64

/*
* 返回正态分布的均值
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normMean(loc: Float64, scale: Float64): Float64

/*
* 返回正态分布的方差
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normVar(loc: Float64, scale: Float64): Float64

/*
* 返回正态分布的标准差
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normStd(loc: Float64, scale: Float64): Float64

/*
* 根据给定的置信水平alpha计算正态分布的置信区间
* 参数alpha 置信水平
* 参数loc 生成数据的均值
* 参数scale 生成数据的标准差
*/
public func normInterVal(alpha: Float64, loc: Float64, scale: Float64): Array<Float64>

/*
* 返回给定一组数据中的异常值对象；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func quartileOutliers(input: Array<Float64>): Outliers 

/*
* 计算给定一组数据中指定百分比percent对应的百分位数；参数非法时抛出EmptyInputException和BoundException异常
* 参数input 原始数组
* 参数percent 指定百分比
*/
public func percentile(input: Array<Float64>, percent: Float64): Float64

/*
* 计算给定一组数据中指定百分比percent对应的最接近的排名百分位数
* 参数input 原始数组
* 参数percent 指定百分比
*/
public func percentileNearestRank(input: Array<Float64>, percent: Float64): Float64

/*
* 计算输入数组的四分位数对象；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func quartile(input: Array<Float64>): Quartiles

/*
* 计算输入数组的四分位距；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func interQuartileRange(input: Array<Float64>): Float64 

/*
* 计算输入数组的中间四分位数；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func midhinge(input: Array<Float64>): Float64

/*
* 计算输入数组的调整均值；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func trimean(input: Array<Float64>): Float64

/*
* 对给定的一个序列数据进行线性回归分析，并返回拟合后的结果；参数非法时抛出EmptyInputException异常
* 参数s 待分析序列（点集）
*/
public func linearRegression(s: Series): Series

/*
* 对给定的一个序列数据进行指数回归分析，并返回拟合后的结果；参数非法时抛出EmptyInputException和YCoordException异常
* 参数s 待分析序列（点集）
*/
public func exponentialRegression(s: Series): Series

/*
* 对给定的一个序列数据进行对数回归分析，并返回拟合后的结果；参数非法时抛出EmptyInputException异常
* 参数s 待分析序列（点集）
*/
public func logarithmicRegression(s: Series): Series

/*
* 将输入数据按照指定精度返回结果
* 参数input 原始数据
* 参数places 精度
*/
public func round(input: Float64, places: Int64): Float64 

/*
* 从给定的数组中抽取指定数量的样本；参数非法时抛出EmptyInputException和BoundException异常
* 参数input 原始数据
* 参数takeNum 抽取样本数量
* 参数replacement 是否是放回抽取
*/
public func sample(input: Array<Float64>, takeNum: Int64, replacement: Bool): Array<Float64>

/*
* 从给定的数组中进行稳定抽样，即相对原数组顺序不变；参数非法时抛出EmptyInputException和BoundException异常
* 参数input 原始数据
* 参数takeNum 抽取样本数量
*/
public func stableSample(input: Array<Float64>, takeNum: Int64): Array<Float64>

/*
* 将一组数据中的元素进行sigmoid变换，将数据映射到区间(0, 1)；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func sigmoid(input: Array<Float64>): Array<Float64> 

/*
* 将一组数据中的元素进行softmax变换；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func softmax(input: Array<Float64>): Array<Float64> 

/*
* 求一组数据的和；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func sum(input: Array<Float64>): Float64

/*
* 计算一组数据的总体方差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func variance(input: Array<Float64>): Float64

/*
* 计算一组数据的总体方差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func populationVariance(input: Array<Float64>): Float64

/*
* 计算一组数据的样本方差；参数非法时抛出EmptyInputException异常
* 参数input 原始数组
*/
public func sampleVariance(input: Array<Float64>): Float64

/*
* 计算两组数据的总体协方差；参数非法时抛出EmptyInputException异常
* 参数data1 数据集合1
* 参数data2 数据集合2
*/
public func covariance(data1: Array<Float64>, data2: Array<Float64>): Float64 

/*
* 计算两组数据的总体协方差；参数非法时抛出EmptyInputException异常
* 参数data1 数据集合1
* 参数data2 数据集合2
*/
public func covariancePopulation(data1: Array<Float64>, data2: Array<Float64>): Float64
```