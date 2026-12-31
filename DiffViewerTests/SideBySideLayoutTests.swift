import CoreGraphics
import Testing

@testable import DiffViewer

struct SideBySideLayoutTests {
    /// Pane content y maps to connector y as `y - clip.minY` only while the connector
    /// shares the scroll views' vertical band exactly.
    @Test func connectorSharesTheScrollViewsBandAndSitsBetweenThem() {
        let bounds = CGRect(x: 0, y: 0, width: 1001, height: 700)
        let frames = SideBySideLayout(bounds: bounds, overviewWidth: 14, connectorWidth: 24)
        for scroll in [frames.leftScroll, frames.rightScroll] {
            #expect(frames.connector.minY == scroll.minY)
            #expect(frames.connector.height == scroll.height)
        }
        #expect(frames.connector.height == bounds.height)
        #expect(frames.leftScroll.maxX == frames.connector.minX)
        #expect(frames.connector.maxX == frames.rightScroll.minX)
        #expect(frames.rightScroll.maxX == frames.overview.minX)
    }
}
