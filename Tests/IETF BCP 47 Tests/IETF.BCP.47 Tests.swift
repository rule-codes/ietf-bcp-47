import Foundation
import Testing

@testable import IETF_BCP_47

extension IETF.BCP.`47` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

extension IETF.BCP.`47`.Test.Unit {

    @Test
    func `BCP47: Simple language codes work via IETF.BCP.47 namespace`() throws {
        let english = try IETF.BCP.`47`.Tag("en")
        #expect(english.value == "en")
        #expect(english.language?.description == "en")

        let french = try IETF.BCP.`47`.Tag("fr")
        #expect(french.language?.description == "fr")

        let german = try IETF.BCP.`47`.Tag("de")
        #expect(german.language?.description == "de")
    }

    @Test
    func `BCP47: Language with region via IETF.BCP.47 namespace`() throws {
        let enUS = try IETF.BCP.`47`.Tag("en-US")
        #expect(enUS.value == "en-US")
        #expect(enUS.language?.description == "en")
    }

    @Test
    func `BCP47: Language with script via IETF.BCP.47 namespace`() throws {
        let zhHans = try IETF.BCP.`47`.Tag("zh-Hans")
        #expect(zhHans.value == "zh-Hans")
        #expect(zhHans.language?.description == "zh")
    }

    @Test
    func `BCP47: Complex tags via IETF.BCP.47 namespace`() throws {
        let zhHansCN = try IETF.BCP.`47`.Tag("zh-Hans-CN")
        #expect(zhHansCN.value == "zh-Hans-CN")
        #expect(zhHansCN.language?.description == "zh")
    }

    @Test
    func `BCP47: IETF.RFC.5646 types are accessible`() throws {

        let tag1 = try IETF.BCP.`47`.Tag("en-US")
        let tag2 = try IETF.RFC.`5646`.Tag("en-US")
        #expect(tag1 == tag2)
    }

    @Test
    func `BCP47: Codable round-trip via IETF.BCP.47 namespace`() throws {
        let original = try IETF.BCP.`47`.Tag("zh-Hans-CN")
        let encoder = JSONEncoder()
        let data = try encoder.encode(original)
        let decoder = JSONDecoder()
        let decoded = try decoder.decode(IETF.BCP.`47`.Tag.self, from: data)
        #expect(decoded == original)
        #expect(decoded.value == "zh-Hans-CN")
    }
}

extension IETF.BCP.`47`.Test.`Edge Case` {

    @Test
    func `BCP47: Errors work via IETF.BCP.47 namespace`() {
        #expect(throws: IETF.BCP.`47`.Error.emptyTag) {
            try IETF.BCP.`47`.Tag("")
        }

        #expect(throws: IETF.BCP.`47`.Error.invalidLanguageSubtag("e")) {
            try IETF.BCP.`47`.Tag("e")
        }
    }
}

extension IETF.BCP.`47`.Test.Integration {

    @Test
    func `BCP47: Real world language tags`() throws {

        _ = try IETF.BCP.`47`.Tag("en")
        _ = try IETF.BCP.`47`.Tag("en-US")
        _ = try IETF.BCP.`47`.Tag("en-GB")
        _ = try IETF.BCP.`47`.Tag("en-AU")
        _ = try IETF.BCP.`47`.Tag("en-CA")

        _ = try IETF.BCP.`47`.Tag("zh")
        _ = try IETF.BCP.`47`.Tag("zh-Hans")
        _ = try IETF.BCP.`47`.Tag("zh-Hant")
        _ = try IETF.BCP.`47`.Tag("zh-Hans-CN")
        _ = try IETF.BCP.`47`.Tag("zh-Hant-TW")
        _ = try IETF.BCP.`47`.Tag("zh-Hant-HK")

        _ = try IETF.BCP.`47`.Tag("sr")
        _ = try IETF.BCP.`47`.Tag("sr-Cyrl")
        _ = try IETF.BCP.`47`.Tag("sr-Latn")
        _ = try IETF.BCP.`47`.Tag("sr-Cyrl-RS")
        _ = try IETF.BCP.`47`.Tag("sr-Latn-RS")

        _ = try IETF.BCP.`47`.Tag("ja-JP")
        _ = try IETF.BCP.`47`.Tag("ko-KR")
        _ = try IETF.BCP.`47`.Tag("ar-SA")
        _ = try IETF.BCP.`47`.Tag("he-IL")
    }
}
