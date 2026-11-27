# Fluxion fork

Based on upstream FeedKit tag `10.10.3` (`a0bebaedea972e243af43f69208870b44d3bfe91`).

`10.10.3-fluxion.1` adds the publisher-declared unnamespaced RSS item `<thumbnail>` field to the initializer, model and Codable implementation. URLs retain XML entity and CDATA decoding and survive XML serialization. Standard Media RSS and enclosure selection priority remains the consuming application's responsibility.

Run the package test suite with `swift test`. The regression suite is `PublisherThumbnailTests`.

Upstream v10 uses immutable cached date parsing strategies and Sendable value models; the v9 fork's shared DateFormatter locking patch is therefore not copied into this rewrite.
