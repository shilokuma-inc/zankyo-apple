import Testing
@testable import Zankyo

struct AppCopyrightTests {
    @Test
    func noticeMatchesLicense() {
        // LICENSE の 1 行目（Copyright (c) 2026 Takumi Muraishi）と同じ年・名義にする
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
    }

    @Test
    func statementCoversCopyingModifyingAndRedistributing() {
        #expect(AppCopyright.statement == "このアプリのプログラム・絵・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。")
    }
}
