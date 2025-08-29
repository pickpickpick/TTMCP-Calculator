import SwiftUI
import Combine

// 计算器Intent
class TTCalculatorIntent: NSObject, ObservableObject {
    private var model: TTCalculatorModel

    init(model: TTCalculatorModel) {
        self.model = model
        super.init()
    }

    // 处理数字输入
    func inputNumber(_ number: Int) {
        model.inputNumber(number)
    }

    // 处理小数点
    func inputDecimalPoint() {
        model.inputDecimalPoint()
    }

    // 处理运算符
    func inputOperation(_ operation: CalculatorOperation) {
        model.inputOperation(operation)
    }

    // 计算结果
    func calculateResult() {
        model.calculateResult()
    }

    // 百分比计算
    func calculatePercentage() {
        model.calculatePercentage()
    }

    // 正负号切换
    func toggleSign() {
        model.toggleSign()
    }

    // 重置计算器
    func resetCalculator() {
        model.resetCalculator()
    }

    // 切换主题
    func toggleTheme() {
        model.toggleTheme()
    }
}
