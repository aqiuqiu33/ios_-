import UIKit

enum ImageStore {
    enum StoreError: Error {
        case encodingFailed
    }

    private static let cache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 200
        return cache
    }()

    private static var directory: URL {
        let base = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let directory = base.appendingPathComponent("ItemImages", isDirectory: true)
        if !FileManager.default.fileExists(atPath: directory.path) {
            try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        }
        return directory
    }

    private static func url(for fileName: String) -> URL {
        directory.appendingPathComponent(fileName)
    }

    @discardableResult
    static func save(_ image: UIImage, fileName: String = "\(UUID().uuidString).jpg") throws -> String {
        guard let data = image.resized(maxDimension: 1600).jpegData(compressionQuality: 0.8) else {
            throw StoreError.encodingFailed
        }
        try data.write(to: url(for: fileName), options: .atomic)
        return fileName
    }

    static func image(named fileName: String?) -> UIImage? {
        guard let fileName else { return nil }
        if let cached = cache.object(forKey: fileName as NSString) {
            return cached
        }
        guard let image = UIImage(contentsOfFile: url(for: fileName).path) else {
            return nil
        }
        cache.setObject(image, forKey: fileName as NSString)
        return image
    }

    static func delete(fileName: String?) {
        guard let fileName else { return }
        cache.removeObject(forKey: fileName as NSString)
        try? FileManager.default.removeItem(at: url(for: fileName))
    }
}

private extension UIImage {
    func resized(maxDimension: CGFloat) -> UIImage {
        let longestSide = max(size.width, size.height)
        guard longestSide > maxDimension else { return self }
        let scale = maxDimension / longestSide
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        return UIGraphicsImageRenderer(size: newSize).image { _ in
            draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}
