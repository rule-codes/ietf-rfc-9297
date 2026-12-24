import IETF_RFC
import IETF_RFC_9114
import IETF_RFC_9297
import Testing

@Suite
struct `IETF.RFC.9297 Tests` {

    typealias Code = IETF.RFC.`9114`.Error.Code

    @Test
    func `section 5.2 registers H3_DATAGRAM_ERROR as 0x33`() {
        #expect(Code.datagram.rawValue == 0x33)
        #expect(IETF.RFC.`9297`.codes == [Code(rawValue: 0x33)])
        #expect(IETF.RFC.`9297`.name(for: Code(rawValue: 0x33)) == "H3_DATAGRAM_ERROR")
    }

    @Test
    func `the code is neither defined nor reserved by RFC 9114`() {
        #expect(!Code.datagram.isDefined)
        #expect(!Code.datagram.isReserved)
    }

    @Test(arguments: [0x32, 0x34, 0x0100] as [UInt64])
    func `another code has no name here`(value: UInt64) {
        #expect(IETF.RFC.`9297`.name(for: Code(rawValue: value)) == nil)
    }
}
