# Showcase Social App (iOS)

An iOS client for my [Showcase Social App Server](https://github.com/Dorothea9/ShowcaseSocialAppServer) – a social app for people who take their coffee way too seriously.

## What is this?

This is the iOS app for my coffee-themed social network. It's built in Swift and SwiftUI, follows MVVM with dependency injection, uses structured concurrency for async operations, and navigates using a Coordinator pattern with NavigationStack.  
You can sign up, log in, see all the coffee posts, create posts, like/unlike posts, view your own profile, and upload a profile photo.

## What it does

- **User Authentication**
  - Sign up and log in with email/password
  - JWT authentication with refresh tokens
  - Toast messages for errors and status updates

- **Post Management**
  - Create posts (max **250 characters**)
  - Like/unlike posts in the feed
  - Delete posts (coming soon)

- **Profile Photos**
  - Upload or remove a profile photo

- **Navigation**
  - Coordinator pattern with NavigationStack

- **Screens**
  - Sign In
  - Sign Up
  - Home View
  - Create Post (modal)
  - User Profile (includes user's posts and posts liked by user)
  - Upload Profile Photo

## How to run this thing

1. Clone the repository and run it:
   ```bash
   git clone https://github.com/Dorothea9/ShowcaseSocialAppServer.git
   cd ShowcaseSocialAppServer
   swift run
   ```

2. Make sure the server is running. By default it runs locally at:
   ```
   http://localhost:8080
   ```

3. Open the project in Xcode (minimum deployment target **iOS 16.6**).

5. If your backend is not running at the default URL, change it in:
   ```
   App/Constants.swift → baseURLString
   ```

6. Build and run the app in the simulator or on a device.

8. Sign Up by tapping on **Join the roast** to create your own account or sign in using one of the pre-created coffee connoisseurs:
   ```
   emma.latte@beanmail.com
   SecretPassword1
   
   liam.espresso@brewmail.com
   AnotherSecretPassword
   ```

## Technical Details

- **Language** – Swift
- **Framework** – SwiftUI
- **Architecture** – MVVM with dependency injection
- **Navigation** – Coordinator pattern with NavigationStack
- **Concurrency** – Structured concurrency (async/await)
- **Networking** – Service layer for API calls (AuthService, PostService, etc.)
- **Managers** – LikeManager, ToastManager
- **Constants** – Centralized values in `Constants.swift` (base URL, limits, formatting, design constants)
- **Error Handling** – User-facing toast notifications

## App Preview

### Screenshots
<img src="media/images/SignIn.png" alt="Sign In" width="300"> <img src="media/images/PostCreation.png" alt="Create Post" width="300"> <img src="media/images/PostCreatedSuccessfully.png" alt="Post Created Successfully" width="300"> <img src="media/images/UserProfile.png" alt="User Profile" width="300">

### Demo Video
<a href="media/videos/Demo.mp4"><img src="media/images/HomeFeed.png" alt="Watch the video" width="300"></a>

## About This Project
This app, together with the backend, is part of my portfolio. It shows:
- SwiftUI UI development
- MVVM with structured concurrency
- Coordinator-based navigation
- API integration with authentication and refresh token handling
- Reusable view modifiers and button styles
- Centralized like and toast management

## Contact
Dorota Belanová  
belanova.dorota@gmail.com

Built with Swift and coffee. Lots of coffee.
