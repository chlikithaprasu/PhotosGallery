import XCTest
@testable import PhotoGallery

final class PhotoViewModelTests: XCTestCase {

    func testInitialValues() {

        // Arrange
        let viewModel = PhotoViewModel()

        // Assert
        XCTAssertTrue(viewModel.photos.isEmpty)

        if case .loading = viewModel.state {
            // Test passes
        } else {
            XCTFail("Expected initial state to be loading")
        }
    }

    func testFetchPhotoFromCache() async {

        // Arrange
        let photo = Photo(
            id: "1",
            name: "john",
            url: "https://example.com/photo.jpg"
        )

        PhotoCache.shared.set(page: 1, photos: [photo])

        let viewModel = PhotoViewModel()

        // Act
        await viewModel.fetchPhotos()

        // Assert
        XCTAssertEqual(viewModel.photos.count, 1)
        XCTAssertEqual(viewModel.photos.first?.id, "1")
        XCTAssertEqual(viewModel.photos.first?.name, "john")

        if case .success = viewModel.state {
            // Test passes
        } else {
            XCTFail("Expected state to be success")
        }
    }

    func testPreviousPage() async {

        // Arrange
        let viewModel = PhotoViewModel()

        // Act
        await viewModel.previousPage()

        // Assert
        XCTAssertTrue(viewModel.photos.isEmpty)

        if case .loading = viewModel.state {
            // Test passes
        } else {
            XCTFail("Expected state to remain loading")
        }
    }
}
