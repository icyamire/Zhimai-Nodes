# 求两个向量的夹角

<a id="n-ex-example-angle"></a>

- **类型** 例题
- **课程** 线性代数
- **课程** 高等数学
- **引用** [余弦相似度的取值范围](#n-chain-cos)

**正文**

> 给定实向量 u = (1, 2)，v = (2, 1)。求它们夹角的余弦值，并判断夹角是锐角还是钝角。

**参考答案**

> cos θ = 4/5，夹角是锐角。

## 题目参数

<a id="n-730b9338-7111-4717-a269-9d385bf561cc"></a>

- **类型** 计算
- **上层** [求两个向量的夹角](#n-ex-example-angle)

**正文**

> 修改参数会联动重算，参考答案保留原题结果。

```swift
let u1 = 1
let u2 = 2
let v1 = 2
let v2 = 1
```

## 1 · 向量内积

<a id="n-b33fbd8e-7930-4f9c-81cf-1ddbdeae6459"></a>

- **类型** 子步骤
- **上层** [求两个向量的夹角](#n-ex-example-angle)
- **课程** 线性代数
- **引用** [向量内积](#n-point-dot)

**正文**

> 把对应分量相乘后相加，得到内积。

**公式**

> uᵀv = 1 × 2 + 2 × 1 = 4

### 数值代入

<a id="n-e37ed324-dda4-4031-8afa-c878c481207d"></a>

- **类型** 计算
- **上层** [1 · 向量内积](#n-b33fbd8e-7930-4f9c-81cf-1ddbdeae6459)

**公式**

> uᵀv = 1 × 2 + 2 × 1 = 4

```swift
let dot = swift.dot(u1,u2,v1,v2)
```

## 2 · 欧氏范数

<a id="n-dcec2ef4-3ed2-4cfb-a044-20ca40e1aa3e"></a>

- **类型** 子步骤
- **上层** [求两个向量的夹角](#n-ex-example-angle)
- **课程** 线性代数
- **引用** [欧氏范数](#n-point-norm)

**正文**

> 分别计算两个非零向量的长度。

**公式**

> ‖u‖₂ = √5，‖v‖₂ = √5

### 数值代入

<a id="n-49a2e38c-462e-4ef8-aa27-a4ca05bc2aa2"></a>

- **类型** 计算
- **上层** [2 · 欧氏范数](#n-dcec2ef4-3ed2-4cfb-a044-20ca40e1aa3e)

**公式**

> ‖u‖₂ = √5，‖v‖₂ = √5

```swift
let nu = swift.norm(u1,u2)
let nv = swift.norm(v1,v2)
assume(nu > 0)
assume(nv > 0)
```

## 3 · 柯西–施瓦茨不等式

<a id="n-0988d1b3-743c-473b-a1c4-c75067f917b4"></a>

- **类型** 子步骤
- **上层** [求两个向量的夹角](#n-ex-example-angle)
- **课程** 线性代数
- **课程** 高等数学
- **引用** [柯西–施瓦茨不等式](#n-point-cs)

**正文**

> 将内积除以两个长度的乘积。由柯西–施瓦茨不等式，所得数的绝对值不超过 1。这里结果在 0 与 1 之间。

**公式**

> cos θ = 4 / (√5 × √5) = 4/5

### 数值代入

<a id="n-7ba2f05a-e610-4181-9116-f4edaee1c3fb"></a>

- **类型** 计算
- **上层** [3 · 柯西–施瓦茨不等式](#n-0988d1b3-743c-473b-a1c4-c75067f917b4)

**公式**

> cos θ = 4 / (√5 × √5) = 4/5

```swift
let similarity = dot/(nu*nv)
check(swift.abs(similarity) <= 1 + 1e-12)
let angle = swift.degrees(swift.acos(swift.min(1,swift.max(-1,similarity))))
```

---

**外部引用索引**

- <a id="n-chain-cos"></a> 余弦相似度的取值范围
- <a id="n-point-cs"></a> 柯西–施瓦茨不等式
- <a id="n-point-dot"></a> 向量内积
- <a id="n-point-norm"></a> 欧氏范数
