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

private func chain_1() throws {
    print("\n[推理链] 用单调有界定理判断收敛  #sequence")
    print("课程 · 高等数学")
    print("已知一个实数数列单调递增且有上界，判断它是否收敛。")
    print("\n[大步骤] 已知条件  #hypotheses")
    print("上层 · sequence")
    let claim_1: Bool = true
    try require(claim_1, "命题不成立 · 数列为实数数列")
    print("已列为假设 · assume(\"数列为实数数列\")")
    let claim_2: Bool = true
    try require(claim_2, "命题不成立 · 数列单调递增")
    print("已列为假设 · assume(\"数列单调递增\")")
    let claim_3: Bool = true
    try require(claim_3, "命题不成立 · 数列有上界")
    print("已列为假设 · assume(\"数列有上界\")")
    print("\n[知识点] 单调有界定理  #monotone")
    print("上层 · sequence")
    print("这里将课程定理作为已知规则使用。")
    print("已登记规则 · rule(\"数列收敛\", \"数列为实数数列\", \"数列单调递增\", \"数列有上界\")")
    print("\n[论点] 逐项检查条件  #conclusion")
    print("上层 · sequence")
    let claim_4: Bool = [claim_1, claim_2, claim_3].allSatisfy { $0 }
    try require(claim_4, "命题不成立 · 数列收敛")
    print("已推出结论 · derive(\"数列收敛\")")
    try require(claim_4, "数列收敛")
    print("命题核验通过 · check(\"数列收敛\")")
}

do {
    try chain_1()
} catch {
    print("执行停止 ·", error)
}
