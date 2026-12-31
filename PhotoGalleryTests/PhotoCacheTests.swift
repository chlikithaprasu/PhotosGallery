//
//  PhotoCacheTests.swift
//  PhotoGallery
//
//  Created by Likitha Lakshmi Prasanna Chadaram (V) on 25/11/26.
//

import XCTest
@testable import PhotoGallery
final class PhotoCacheTests:XCTestCase {
    func testPhotoCache() {
        let photo=Photo(id: "1", name: "likitha", url: "https://example.com/photo.jpg")
        let photos = [photo]
        PhotoCache.shared.set(page: 1, photos: photos)
        let result = PhotoCache.shared.get(page: 1)
        XCTAssertNotNil(result)
        XCTAssertEqual(result?.count, 1)
        XCTAssertEqual(result?.first?.id, "1")
        XCTAssertEqual(result?.first?.name, "likitha")
    }
    func getPhotoTest() {
        let photo = Photo(id: "10", name: "prasanna", url: "https://example.com/photo.jpg")
        PhotoCache.shared.set(page: 2, photos: [photo])
        let result = PhotoCache.shared.getPhoto(id: "10")
        XCTAssertNotNil(result)
        XCTAssertEqual(result?.id, "10")
        XCTAssertEqual(result?.name, "prasanna")
        
    }
}
