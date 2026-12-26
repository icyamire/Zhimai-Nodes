# 求两个向量的夹角

给定实向量 u = (1, 2)，v = (2, 1)。求它们夹角的余弦值，并判断夹角是锐角还是钝角。

**引用**　余弦相似度的取值范围

**参考答案**

> cos θ = 4/5，夹角是锐角。

## 题目参数

修改参数会联动重算，参考答案保留原题结果。

```swift
let u1 = 1
let u2 = 2
let v1 = 2
let v2 = 1
```

## 1 · 向量内积

把对应分量相乘后相加，得到内积。

> uᵀv = 1 × 2 + 2 × 1 = 4

**引用**　向量内积

### 数值代入

> uᵀv = 1 × 2 + 2 × 1 = 4

```swift
let dot = swift.dot(u1,u2,v1,v2)
```

## 2 · 欧氏范数

分别计算两个非零向量的长度。

> ‖u‖₂ = √5，‖v‖₂ = √5

**引用**　欧氏范数

### 数值代入

> ‖u‖₂ = √5，‖v‖₂ = √5

```swift
let nu = swift.norm(u1,u2)
let nv = swift.norm(v1,v2)
assume(nu > 0)
assume(nv > 0)
```

## 3 · 柯西–施瓦茨不等式

将内积除以两个长度的乘积。由柯西–施瓦茨不等式，所得数的绝对值不超过 1。这里结果在 0 与 1 之间。

> cos θ = 4 / (√5 × √5) = 4/5

**引用**　柯西–施瓦茨不等式

### 数值代入

> cos θ = 4 / (√5 × √5) = 4/5

```swift
let similarity = dot/(nu*nv)
check(swift.abs(similarity) <= 1 + 1e-12)
let angle = swift.degrees(swift.acos(swift.min(1,swift.max(-1,similarity))))
```
