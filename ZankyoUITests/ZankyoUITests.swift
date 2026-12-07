//
//  ZankyoUITests.swift
//  ZankyoUITests
//
//  Created by 村石 拓海 on 2024/05/12.
//

import XCTest

final class ZankyoUITests: XCTestCase {
    override func setUpWithError() throws {
        // UI テストでは失敗した時点で即座に止める
        continueAfterFailure = false
    }

    @MainActor
    func testLaunchShowsRootTabs() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.buttons["ライブラリ"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testSettingsShowsCopyrightAtBottom() throws {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.buttons["設定"].waitForExistence(timeout: 5))
        app.buttons["設定"].tap()

        // 著作権表示は設定のいちばん下にあるので、見えるまでスクロールする
        let notice = app.staticTexts["settings_copyright"]
        for _ in 0..<8 where !notice.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(notice.isHittable, "スクロールしても著作権表示が画面に出ない")
        XCTAssertEqual(notice.label, "© 2026 Takumi Muraishi")
        XCTAssertTrue(app.staticTexts["settings_copyright_statement"].exists)
    }
}
