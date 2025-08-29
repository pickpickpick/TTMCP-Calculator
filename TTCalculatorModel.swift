import SwiftUI
import Combine

// 计算器状态
enum CalculatorState {
    case inputtingFirstNumber
    case inputtingSecondNumber
    case calculating
    case showingResult
}

// 计算器操作
enum CalculatorOperation: String {
    case add = "+"
    case subtract = "-"
    case multiply = "×"
    case divide = "÷"
    case none = ""
}

// 计算器Model
class TTCalculatorModel: ObservableObject {
    @Published var displayText = "0"
    @Published var state: CalculatorState = .inputtingFirstNumber
    @Published var currentOperation: CalculatorOperation = .none
    @Published var isDarkMode = false

    private var firstNumber: Double = 0
    private var secondNumber: Double = 0
    private var shouldResetDisplay = false
    private var hasDecimalPoint = false

    // 处理数字输入
    func inputNumber(_ number: Int) {
        if shouldResetDisplay {
            displayText = "0"
            shouldResetDisplay = false
            hasDecimalPoint = false
        }

        if displayText == "0" {
            displayText = "\(number)"
        } else if displayText.count < 10 {
            displayText += "\(number)"
        }
    }

    // 处理小数点
    func inputDecimalPoint() {
        if shouldResetDisplay {
            displayText = "0"
            shouldResetDisplay = false
            hasDecimalPoint = false
        }

        if !hasDecimalPoint {
            displayText += "."
            hasDecimalPoint = true
        }
    }

    // 处理运算符
    func inputOperation(_ operation: CalculatorOperation) {
        if let number = Double(displayText) {
            firstNumber = number
            currentOperation = operation
            state = .inputtingSecondNumber
            shouldResetDisplay = true
        }
    }

    // 计算结果
    func calculateResult() {
        guard let secondNumber = Double(displayText) else { return }

        var result: Double = 0

        switch currentOperation {
        case .add:
            result = firstNumber + secondNumber
        case .subtract:
            result = firstNumber - secondNumber
        case .multiply:
            result = firstNumber * secondNumber
        case .divide:
            if secondNumber != 0 {
                result = firstNumber / secondNumber
            } else {
                displayText = "Error"
                resetCalculator()
                return
            }
        case .none:
            return
        }

        // 格式化结果
        if result == result.rounded() {
            displayText = "\(Int(result))"
        } else {
            displayText = String(format: "%.8g", result)
        }

        firstNumber = result
        state = .showingResult
        shouldResetDisplay = true
    }

    // 百分比计算
    func calculatePercentage() {
        if let number = Double(displayText) {
            let percentage = number / 100
            displayText = percentage == percentage.rounded() ? "\(Int(percentage))" : String(format: "%.8g", percentage)
            shouldResetDisplay = true
        }
    }

    // 正负号切换
    func toggleSign() {
        if displayText != "0" && displayText != "Error" {
            if displayText.hasPrefix("-") {
                displayText.removeFirst()
            } else {
                displayText = "-" + displayText
            }
        }
    }

    // 重置计算器
    func resetCalculator() {
        displayText = "0"
        state = .inputtingFirstNumber
        currentOperation = .none
        firstNumber = 0
        secondNumber = 0
        shouldResetDisplay = false
        hasDecimalPoint = false
    }

    // 切换主题
    func toggleTheme() {
        isDarkMode.toggle()
    }
}
