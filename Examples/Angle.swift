// 独立 Swift 程序。以 swift 文件名.swift 或 swiftc 运行。
// 上层内容与引用用于追溯，只有当前分支内的计算和条件参与求值。
import Foundation

private struct Failure: Error, CustomStringConvertible {
    let description: String
    init(_ text: String) { description = text }
}
private func finite(_ n: Double) throws -> Double {
    guard n.isFinite else { throw Failure("请检查定义域、除数或溢出。") }
    return n
}
private func require(_ pass: Bool, _ message: String) throws {
    if !pass { throw Failure(message) }
}
private enum swift {
    static func abs(_ a: Double...) -> Double {
        return Swift.abs(a[0])
    }
    static func acos(_ a: Double...) -> Double {
        return Foundation.acos(a[0])
    }
    static func degrees(_ a: Double...) -> Double {
        return a[0] * 180.0 / Double.pi
    }
    static func dot(_ a: Double...) -> Double {
        let n = a.count / 2
        return (0..<n).reduce(0.0) { sum, i in sum + a[i] * a[n+i] }
    }
    static func max(_ a: Double...) -> Double {
        return a.max()!
    }
    static func min(_ a: Double...) -> Double {
        return a.min()!
    }
    static func norm(_ a: Double...) -> Double {
        return sqrt(a.reduce(0.0) { $0 + $1 * $1 })
    }
}

private func chain_1() throws {
    print("\n[例题] 求两个向量的夹角  #ex-example-angle")
    print("课程 · 线性代数 / 高等数学")
    print("给定实向量 u = (1, 2)，v = (2, 1)。求它们夹角的余弦值，并判断夹角是锐角还是钝角。")
    print("引用 · chain-cos")
    print("参考答案 · cos θ = 4/5，夹角是锐角。")
    print("\n[计算] 题目参数  #730b9338-7111-4717-a269-9d385bf561cc")
    print("上层 · ex-example-angle")
    print("修改参数会联动重算，参考答案保留原题结果。")
    let v_u1: Double = 1.0
    print("u1 =", v_u1)
    let v_u2: Double = 2.0
    print("u2 =", v_u2)
    let v_v1: Double = 2.0
    print("v1 =", v_v1)
    let v_v2: Double = 1.0
    print("v2 =", v_v2)
    print("\n[子步骤] 1 · 向量内积  #b33fbd8e-7930-4f9c-81cf-1ddbdeae6459")
    print("上层 · ex-example-angle")
    print("课程 · 线性代数")
    print("把对应分量相乘后相加，得到内积。")
    print("uᵀv = 1 × 2 + 2 × 1 = 4")
    print("引用 · point-dot")
    print("\n[计算] 数值代入  #e37ed324-dda4-4031-8afa-c878c481207d")
    print("上层 · b33fbd8e-7930-4f9c-81cf-1ddbdeae6459")
    print("uᵀv = 1 × 2 + 2 × 1 = 4")
    let t1: Double = try finite(swift.dot(v_u1, v_u2, v_v1, v_v2))
    let v_dot: Double = t1
    print("dot =", v_dot)
    print("\n[子步骤] 2 · 欧氏范数  #dcec2ef4-3ed2-4cfb-a044-20ca40e1aa3e")
    print("上层 · ex-example-angle")
    print("课程 · 线性代数")
    print("分别计算两个非零向量的长度。")
    print("‖u‖₂ = √5，‖v‖₂ = √5")
    print("引用 · point-norm")
    print("\n[计算] 数值代入  #49a2e38c-462e-4ef8-aa27-a4ca05bc2aa2")
    print("上层 · dcec2ef4-3ed2-4cfb-a044-20ca40e1aa3e")
    print("‖u‖₂ = √5，‖v‖₂ = √5")
    let t2: Double = try finite(swift.norm(v_u1, v_u2))
    let v_nu: Double = t2
    print("nu =", v_nu)
    let t3: Double = try finite(swift.norm(v_v1, v_v2))
    let v_nv: Double = t3
    print("nv =", v_nv)
    try require(v_nu > 0.0, "前提不成立 · assume(nu > 0)")
    print("前提通过 · assume(nu > 0)")
    try require(v_nv > 0.0, "前提不成立 · assume(nv > 0)")
    print("前提通过 · assume(nv > 0)")
    print("\n[子步骤] 3 · 柯西–施瓦茨不等式  #0988d1b3-743c-473b-a1c4-c75067f917b4")
    print("上层 · ex-example-angle")
    print("课程 · 线性代数 / 高等数学")
    print("将内积除以两个长度的乘积。由柯西–施瓦茨不等式，所得数的绝对值不超过 1。这里结果在 0 与 1 之间。")
    print("cos θ = 4 / (√5 × √5) = 4/5")
    print("引用 · point-cs")
    print("\n[计算] 数值代入  #7ba2f05a-e610-4181-9116-f4edaee1c3fb")
    print("上层 · 0988d1b3-743c-473b-a1c4-c75067f917b4")
    print("cos θ = 4 / (√5 × √5) = 4/5")
    let t4: Double = try finite(v_nu * v_nv)
    let t5: Double = try finite(v_dot / t4)
    let v_similarity: Double = t5
    print("similarity =", v_similarity)
    let t6: Double = try finite(swift.abs(v_similarity))
    let t7: Double = try finite(1.0 + 1e-12)
    try require(t6 <= t7, "校验不成立 · check(swift.abs(similarity) <= 1 + 1e-12)")
    print("校验通过 · check(swift.abs(similarity) <= 1 + 1e-12)")
    let t8: Double = try finite(-(1.0))
    let t9: Double = try finite(swift.max(t8, v_similarity))
    let t10: Double = try finite(swift.min(1.0, t9))
    let t11: Double = try finite(swift.acos(t10))
    let t12: Double = try finite(swift.degrees(t11))
    let v_angle: Double = t12
    print("angle =", v_angle)
}

do {
    try chain_1()
} catch {
    print("执行停止 ·", error)
}
