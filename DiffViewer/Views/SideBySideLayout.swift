import CoreGraphics

/// Every frame in `SideBySideContainerView`, from its bounds. The connector spans exactly
/// the scroll views' vertical band, so a pane content y maps to connector y as
/// `y - clip.minY`.
struct SideBySideLayout: Equatable {
    let leftScroll: CGRect
    let connector: CGRect
    let rightScroll: CGRect
    let overview: CGRect

    init(bounds: CGRect, overviewWidth: CGFloat, connectorWidth: CGFloat) {
        let width = bounds.width - overviewWidth
        let leftWidth = floor((width - connectorWidth) / 2)
        let height = bounds.height
        leftScroll = CGRect(x: 0, y: 0, width: leftWidth, height: height)
        connector = CGRect(x: leftWidth, y: 0, width: connectorWidth, height: height)
        let rightX = leftWidth + connectorWidth
        rightScroll = CGRect(x: rightX, y: 0, width: width - rightX, height: height)
        overview = CGRect(x: bounds.width - overviewWidth, y: 0, width: overviewWidth, height: height)
    }
}
