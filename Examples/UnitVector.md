# 向量长度与单位向量

<a id="n-example-length"></a>

- **类型** 推理链
- **课程** 线性代数

**正文**

> 给定二维向量 (3, 4)，验证归一化后的长度。

## 向量分量

<a id="n-vector-input"></a>

- **类型** 数据
- **上层** [向量长度与单位向量](#n-example-length)

```swift
let x = 3
let y = 4
```

## 计算欧氏范数

<a id="n-length-rule"></a>

- **类型** 子步骤
- **上层** [向量长度与单位向量](#n-example-length)

**公式**

> r = √(x² + y²)

```swift
let r = swift.norm(x, y)
assume(r > 0)
fact("向量非零", r > 0)
rule("可以归一化", "向量非零")
derive("可以归一化")
```

### 归一化并核对

<a id="n-unit"></a>

- **类型** 计算
- **上层** [计算欧氏范数](#n-length-rule)

```swift
check("可以归一化")
let ux = x / r
let uy = y / r
let length = swift.norm(ux, uy)
check(swift.abs(length - 1) < 1e-12)
show(length)
```
