import XCTest
@testable import PhotoGallery

final class PhotoTests: XCTestCase {

    func testPhotoDecoding() throws {

        let json = """
        {
            "id": "10",
            "author": "Likitha",
            "download_url": "https://example.com/photo.jpg"
        }
        """.data(using: .utf8)!

        let photo = try JSONDecoder().decode(Photo.self,from: json)

        XCTAssertEqual(photo.id, "10")
        XCTAssertEqual(photo.name, "Likitha")
        XCTAssertEqual(
            photo.url,
            "https://example.com/photo.jpg"
        )
    }
}
