# 向量长度与单位向量

给定二维向量 (3, 4)，验证归一化后的长度。

## 向量分量

```swift
let x = 3
let y = 4
```

## 计算欧氏范数

> r = √(x² + y²)

```swift
let r = swift.norm(x, y)
assume(r > 0)
fact("向量非零", r > 0)
rule("可以归一化", "向量非零")
derive("可以归一化")
```

### 归一化并核对

```swift
check("可以归一化")
let ux = x / r
let uy = y / r
let length = swift.norm(ux, uy)
check(swift.abs(length - 1) < 1e-12)
show(length)
```
