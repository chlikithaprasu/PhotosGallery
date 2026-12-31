import SwiftUI

struct PhotoDetailView: View {
    
    let photoID: String
    
    var body: some View {
        
        if let photo = PhotoCache.shared.getPhoto(id: photoID) {
            
            VStack(spacing: 20) {
                
                CachedImageView(photo: photo)
                .scaledToFit()
                Text(photo.name)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Photo ID: \(photo.id)")
                    .foregroundColor(.gray)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Photo Details")
            
        } else {
            Text("Photo not found in cache")
        }
    }
}
