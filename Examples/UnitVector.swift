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
    static func norm(_ a: Double...) -> Double {
        return sqrt(a.reduce(0.0) { $0 + $1 * $1 })
    }
}

private func chain_1() throws {
    print("\n[推理链] 向量长度与单位向量  #example-length")
    print("课程 · 线性代数")
    print("给定二维向量 (3, 4)，验证归一化后的长度。")
    print("\n[数据] 向量分量  #vector-input")
    print("上层 · example-length")
    let v_x: Double = 3.0
    print("x =", v_x)
    let v_y: Double = 4.0
    print("y =", v_y)
    print("\n[子步骤] 计算欧氏范数  #length-rule")
    print("上层 · example-length")
    print("r = √(x² + y²)")
    let t1: Double = try finite(swift.norm(v_x, v_y))
    let v_r: Double = t1
    print("r =", v_r)
    try require(v_r > 0.0, "前提不成立 · assume(r > 0)")
    print("前提通过 · assume(r > 0)")
    let claim_1: Bool = v_r > 0.0
    try require(claim_1, "命题不成立 · 向量非零")
    print("数值命题成立 · 向量非零")
    print("已登记规则 · rule(\"可以归一化\", \"向量非零\")")
    let claim_2: Bool = [claim_1].allSatisfy { $0 }
    try require(claim_2, "命题不成立 · 可以归一化")
    print("已推出结论 · derive(\"可以归一化\")")
    print("\n[计算] 归一化并核对  #unit")
    print("上层 · length-rule")
    try require(claim_2, "可以归一化")
    print("命题核验通过 · check(\"可以归一化\")")
    let t2: Double = try finite(v_x / v_r)
    let v_ux: Double = t2
    print("ux =", v_ux)
    let t3: Double = try finite(v_y / v_r)
    let v_uy: Double = t3
    print("uy =", v_uy)
    let t4: Double = try finite(swift.norm(v_ux, v_uy))
    let v_length: Double = t4
    print("length =", v_length)
    let t5: Double = try finite(v_length - 1.0)
    let t6: Double = try finite(swift.abs(t5))
    try require(t6 < 1e-12, "校验不成立 · check(swift.abs(length - 1) < 1e-12)")
    print("校验通过 · check(swift.abs(length - 1) < 1e-12)")
    print("结果 =", v_length)
}

do {
    try chain_1()
} catch {
    print("执行停止 ·", error)
}
