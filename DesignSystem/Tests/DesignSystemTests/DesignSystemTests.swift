import XCTest
import SwiftUI


@testable import DesignSystem

/// Unit tests for reusable DesignSystem components.
final class DesignSystemTests: XCTestCase {
   
    /// Verifies that application colors are accessible.
    func testColorsAreAvailable(){
        let accent = AppColors.accent
        XCTAssertNotNil(accent)
    }
    
    /// Verifies that typography styles are accessible.
    func testTypograpryAreAvailable(){
        let title = AppTypography.title
        let headline = AppTypography.headline

        XCTAssertNotNil(title)
        XCTAssertNotNil(headline)
    }
}
