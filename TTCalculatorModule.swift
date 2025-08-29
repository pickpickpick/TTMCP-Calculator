import SwiftUI

// 计算器模块入口
class TTCalculatorModule {
    static func createCalculatorView() -> some View {
        let model = TTCalculatorModel()
        return TTCalculatorView(model: model)
    }
}

// 提供给Objective-C调用的桥接类
@objc class TTCalculatorModuleBridge: NSObject {
    @objc static func createCalculatorViewController() -> UIViewController {
        let model = TTCalculatorModel()
        let view = TTCalculatorView(model: model)
        return UIHostingController(rootView: view)
    }
}
