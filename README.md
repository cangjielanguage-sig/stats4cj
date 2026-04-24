<div align="center">
<h1>stats4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
</p>

## 介绍

stats4cj是一个仓颉实现的数学统计库，包括总体/样本均值、总体/样本方差、分位数、统计分布等多种数理统计函数。

项目参考自：https://github.com/montanaflynn/stats

### 项目特性

- 支持将多种数据类型转换为Float64数组

- 支持多种数理统计的函数

- 支持将一组数据的统计分布可视化展示

## 项目架构

* `doc`  文档目录，用于存放接口文档
* `src`  源代码目录，用于存放源代码
* `src/test`  测试文件目录，用于存放测试用例

### 源码目录

```shell
.
├── doc                   # 文档目录，包括API接口文档
│   └── feature_api.md    # 特性接口文档
├── src                   # 源码目录
│    └── test             # 测试代码目录
├── CHANGELOG.md
├── cjpm.toml
├── LICENSE
└── README.md             # 整体介绍
```

* 本项目单元测试测试覆盖率100%，点击[查看测试覆盖率](./doc/coverage.md)

* 或执行`cjcov -o output -e ".\src\test .\src\exception" --html-detail`查看
### 接口说明

主要函数接口说明，详见 [API](./doc/feature_api.md)

## 使用说明
### 依赖引入

```shell
[dependencies]
    stats4cj = { git = "https://gitcode.com/Cangjie-SIG/stats4cj.git" }
```
### 编译构建

编译（win/linux）

```shell
cjpm update
cjpm build
```

### 功能示例
#### loadRawData 功能示例

功能示例描述: 将输入的任意有效数据转换为Float64数组

示例代码如下：

```cangjie
import stats4cj.*
main() {
    let arr: Array<Any> = [1.0, "2", 3.0, UInt8(4), "-4.0", 5, Duration.minute]
    arr |> loadRawData |> println
}
```

执行结果如下：

```shell
[1.000000, 2.000000, 3.000000, 4.000000, -4.000000, 5.000000, 60.000000]
```
#### linearRegression 功能示例

功能示例描述: 对输入的一组数据进行线性回归

示例代码如下：

```cangjie
import stats4cj.*
main() {
    let data = [Coordinate(1.0, 2.3), Coordinate(2.0, 3.3), Coordinate(3.0, 3.7)]
    data |> linearRegression |> println
}
```

执行结果如下：

```shell
[Coordinate{1.000000 2.400000}, Coordinate{2.000000 3.100000}, Coordinate{3.000000 3.800000}]
```

#### describe 功能示例

功能示例描述: 求解一组数据的各种指标，并进行可视化展示

示例代码如下：

```cangjie
import stats4cj.*
main() {
    let description = describe([1.0, 2.0, 3.0], true, [25.0, 50.0, 75.0])
    description.string(2) |> println
}
```

执行结果如下：

```shell
count   3
mean    2.00
std     0.82
max     3.00
min     1.00
25.00%  nan
50.00%  1.50
75.00%  2.50
nan OK  true
```

## 约束与限制

在下述版本验证通过：

    Cangjie Version: 1.0.5, 1.1.0

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@Chemxy](https://gitcode.com/Chemxy)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).

![](https://raw.gitcode.com/SIGCANGJIE/homepage/attachment/uploads/9b648c07-efc2-4eb3-b02f-eab18c77beea/devadvocate.png)