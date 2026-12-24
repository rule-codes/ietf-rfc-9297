public import IETF_RFC
public import IETF_RFC_9114

extension IETF.RFC {
    @frozen public enum `9297` {}
}

extension IETF.RFC.`9297` {

    public static var codes: [IETF.RFC.`9114`.Error.Code] {
        [.datagram]
    }

    public static func name(for code: IETF.RFC.`9114`.Error.Code) -> String? {
        code == .datagram ? "H3_DATAGRAM_ERROR" : nil
    }
}
