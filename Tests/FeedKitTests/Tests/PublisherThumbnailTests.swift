import Foundation
import Testing
@testable import FeedKit

@Suite("Publisher thumbnail compatibility")
struct PublisherThumbnailTests {
  @Test func plainThumbnailSurvivesParsingAndSerialization() throws {
    let xml = """
    <rss version="2.0"><channel><title>Publisher</title>
    <item><guid>one</guid><title>First</title><thumbnail>https://example.com/cover.jpg?a=1&amp;b=2</thumbnail></item>
    <item><guid>two</guid><title>Second</title><thumbnail><![CDATA[https://example.com/second.png]]></thumbnail></item>
    </channel></rss>
    """
    let feed = try RSSFeed(string: xml)
    let encoded = try feed.toXMLString(formatted: false)
    #expect(encoded.contains("<thumbnail>https://example.com/cover.jpg?a=1&amp;b=2</thumbnail>"))
    #expect(encoded.contains("<thumbnail>https://example.com/second.png</thumbnail>"))
    #expect(try RSSFeed(string: encoded) == feed)
  }
}
