public import IETF_BCP
public import IETF_RFC_5646

extension IETF.BCP {
    /// BCP 47: Tags for Identifying Languages
    ///
    /// BCP 47 is RFC 5646 together with RFC 4647. Its tag and its error are
    /// the types of RFC 5646.
    public enum `47` {}
}

extension IETF.BCP.`47` {
    public typealias Tag = IETF.RFC.`5646`.Tag

    public typealias Error = IETF.RFC.`5646`.Error
}
