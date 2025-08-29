import SwiftUI

// 计算器主视图
struct TTCalculatorView: View {
    @ObservedObject var model: TTCalculatorModel
    @StateObject var intent: TTCalculatorIntent

    init(model: TTCalculatorModel) {
        self.model = model
        self._intent = StateObject(wrappedValue: TTCalculatorIntent(model: model))
    }

    var body: some View {
        VStack(spacing: 20) {
            // 主题切换按钮
            HStack {
                Spacer()
                Button(action: intent.toggleTheme) {
                    Image(systemName: model.isDarkMode ? "sun.max.fill" : "moon.fill")
                        .foregroundColor(model.isDarkMode ? .yellow : .blue)
                        .font(.title)
                }
                .padding()
            }

            // 显示屏
            Text(model.displayText)
                .font(.system(size: 48, weight: .bold))
                .foregroundColor(model.isDarkMode ? .white : .black)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 32)
                .lineLimit(1)
                .minimumScaleFactor(0.5)

            // 按钮网格
            VStack(spacing: 12) {
                // 第一行：清除、正负号、百分比、除号
                HStack(spacing: 12) {
                    CalculatorButton(title: "AC", color: .gray, action: intent.resetCalculator)
                    CalculatorButton(title: "+/-", color: .gray, action: intent.toggleSign)
                    CalculatorButton(title: "%", color: .gray, action: intent.calculatePercentage)
                    CalculatorButton(title: "÷", color: .orange, action: { intent.inputOperation(.divide) })
                }

                // 第二行：7、8、9、乘号
                HStack(spacing: 12) {
                    CalculatorButton(title: "7", action: { intent.inputNumber(7) })
                    CalculatorButton(title: "8", action: { intent.inputNumber(8) })
                    CalculatorButton(title: "9", action: { intent.inputNumber(9) })
                    CalculatorButton(title: "×", color: .orange, action: { intent.inputOperation(.multiply) })
                }

                // 第三行：4、5、6、减号
                HStack(spacing: 12) {
                    CalculatorButton(title: "4", action: { intent.inputNumber(4) })
                    CalculatorButton(title: "5", action: { intent.inputNumber(5) })
                    CalculatorButton(title: "6", action: { intent.inputNumber(6) })
                    CalculatorButton(title: "-", color: .orange, action: { intent.inputOperation(.subtract) })
                }

                // 第四行：1、2、3、加号
                HStack(spacing: 12) {
                    CalculatorButton(title: "1", action: { intent.inputNumber(1) })
                    CalculatorButton(title: "2", action: { intent.inputNumber(2) })
                    CalculatorButton(title: "3", action: { intent.inputNumber(3) })
                    CalculatorButton(title: "+", color: .orange, action: { intent.inputOperation(.add) })
                }

                // 第五行：0、小数点、等于
                HStack(spacing: 12) {
                    CalculatorButton(title: "0", action: { intent.inputNumber(0) }, isWide: true)
                    CalculatorButton(title: ".", action: intent.inputDecimalPoint)
                    CalculatorButton(title: "=", color: .orange, action: intent.calculateResult)
                }
            }
            .padding(.horizontal, 20)
        }
        .background(model.isDarkMode ? Color.black : Color.white)
        .edgesIgnoringSafeArea(.all)
    }
}

// 计算器按钮组件
struct CalculatorButton: View {
    let title: String
    let color: Color
    let action: () -> Void
    let isWide: Bool

    init(title: String, color: Color = .gray.opacity(0.2), action: @escaping () -> Void, isWide: Bool = false) {
        self.title = title
        self.color = color
        self.action = action
        self.isWide = isWide
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(title == "AC" || title == "+/-" || title == "%" ? .black : .white)
                .frame(width: isWide ? 170 : 80, height: 80)
                .background(color)
                .cornerRadius(40)
        }
    }
}

// 预览
struct TTCalculatorView_Previews: PreviewProvider {
    static var previews: some View {
        TTCalculatorView(model: TTCalculatorModel())
    }
}
