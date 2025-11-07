# SvitlaApp

<div align="center">

![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)
![iOS](https://img.shields.io/badge/iOS-17.0+-blue.svg)
![Xcode](https://img.shields.io/badge/Xcode-16.0+-blue.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-Native-green.svg)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-purple.svg)
![Test Coverage](https://img.shields.io/badge/Coverage-93%25-brightgreen.svg)

A modern iOS application built with **Swift 6**, featuring strict concurrency, comprehensive test coverage, and best practices in iOS development.

[Features](#-features) • [Architecture](#-architecture) • [Installation](#-installation) • [Testing](#-testing) • [Tech Stack](#-tech-stack)

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Architecture](#-architecture)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Running the App](#-running-the-app)
- [Testing](#-testing)
- [Swift 6 & Concurrency](#-swift-6--concurrency)
- [Design Decisions](#-design-decisions)
- [Code Quality](#-code-quality)
- [Author](#-author)

---

## 🎯 Overview

**SvitlaApp** is an iOS application that demonstrates advanced iOS development skills, including:

- **Swift 6** with strict concurrency checking
- Modern **SwiftUI** UI implementation
- Clean **MVVM architecture** with protocol-oriented design
- Comprehensive **unit and UI testing** (93% code coverage)
- Proper **dependency injection** for testability
- **Actor-based** networking for thread-safe operations
- **Observable macro** for state management

This project showcases best practices in iOS development, focusing on maintainability, scalability, and type safety.

---

## ✨ Features

### Core Functionality

- 🔐 **Authentication System**
  - Email/password login with Basic Auth
  - Guest access mode
  - Persistent session management with UserDefaults
  - Secure credential handling

- 📱 **Posts Feed**
  - Display posts from API
  - User information integration
  - Error handling with user feedback

- 👤 **User Management**
  - Fetch and display user post creator data
  - Associate posts with authors

### Technical Features

- ⚡️ **Swift 6 Strict Concurrency**
  - Actor isolation for network layer
  - MainActor isolation for ViewModels
  - Sendable protocol conformance
  - Thread-safe data access

- 🧪 **Comprehensive Testing**
  - 93% test coverage
  - Unit tests for ViewModels
  - UI tests for critical user flows
  - Mock implementations for isolated testing

- 🎨 **Modern UI/UX**
  - Native SwiftUI implementation
  - Responsive layouts
  - Loading states and error handling
  - Accessibility support

---

## 🏗 Architecture

### MVVM Pattern

The application follows the **Model-View-ViewModel (MVVM)** architecture pattern with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────┐
│                         View                             │
│                      (SwiftUI)                           │
│  • LoginView                                             │
│  • PostsListView                                         │
│  • Declarative UI                                        │
└─────────────────────────────────────────────────────────┘
                           │
                           ↓ @Observable
┌─────────────────────────────────────────────────────────┐
│                      ViewModel                           │
│                    (@MainActor)                          │
│  • LoginViewModel                                        │
│  • PostsListViewModel                                    │
│  • Business Logic                                        │
│  • State Management                                      │
└─────────────────────────────────────────────────────────┘
                           │
                           ↓ Protocols
┌─────────────────────────────────────────────────────────┐
│                     Repository                           │
│                       (Actor)                            │
│  • AuthRepository                                        │
│  • PostRepository                                        │
│  • UserRepository                                        │
│  • Data Layer                                            │
└─────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────┐
│                    Network Layer                         │
│                       (Actor)                            │
│  • NetworkClient                                         │
│  • Endpoint Configuration                                │
│  • API Communication                                     │
└─────────────────────────────────────────────────────────┘
```

### Layer Responsibilities

#### 1. **View Layer (SwiftUI)**
- Pure UI representation
- Observes ViewModel state changes
- Handles user interactions
- No business logic

#### 2. **ViewModel Layer (@MainActor)**
- Business logic orchestration
- State management with `@Observable`
- Coordinates repository operations
- Main thread isolation for UI updates

#### 3. **Repository Layer (Actor)**
- Data source abstraction
- Network request coordination
- Error handling and transformation
- Thread-safe operations

#### 4. **Network Layer (Actor)**
- HTTP communication
- JSON encoding/decoding
- Request/response handling
- Concurrent operation safety

---

## 🛠 Tech Stack

### Core Technologies

| Technology | Purpose | Version |
|-----------|---------|---------|
| **Swift** | Programming Language | 6.0 |
| **SwiftUI** | UI Framework | Native |
| **iOS** | Target Platform | iOS 26.0+ |
| **Xcode** | IDE | 16.0+ |

### Key Frameworks

- **Foundation** - Core functionality
- **Observation** - State management with `@Observable` macro
- **Testing** - Modern Swift Testing framework
- **URLSession** - Native networking

### Architecture Patterns

- **MVVM** - Model-View-ViewModel
- **Protocol-Oriented Programming** - Interface segregation
- **Dependency Injection** - Testability and flexibility
- **Repository Pattern** - Data layer abstraction
- **Actor Model** - Concurrency safety

### Testing Tools

- **Swift Testing** - Modern testing framework
- **XCTest UI Testing** - UI flow validation
- **Mock Objects** - Isolated unit testing

---

## 📁 Project Structure

```
SvitlaApp/
├── App/
│   ├── SvitlaAppApp.swift          # App entry point
│   └── AppCoordinator.swift        # Navigation coordinator
│
├── Core/
│   ├── Models/
│   │   ├── User.swift              # User data model
│   │   ├── Post.swift              # Post data model
│   │   └── AuthResponse.swift      # Auth response model
│   │
│   ├── Networking/
│   │   ├── NetworkClient.swift     # Generic network client (Actor)
│   │   ├── Endpoint.swift          # API endpoint definitions
│   │   └── APIError.swift          # Network error types
│   │
│   ├── Protocols/
│   │   ├── NetworkProtocol.swift   # Network abstraction
│   │   ├── Repository.swift 
│   │           AuthRepositoryProtocol.swift
│   │           PostRepositoryProtocol.swift
│   │           UserRepositoryProtocol.swift
│   │
│   ├── Repositories/
│   │   ├── AuthRepository.swift    # Authentication logic
│   │   ├── PostRepository.swift    # Posts data management
│   │   └── UserRepository.swift    # Users data management
│   │
│   └── Services/
│       └── AuthService.swift       # Session management
│
├── Features/
│   ├── Login/
│   │   ├── LoginView.swift         # Login UI
│   │   └── LoginViewModel.swift    # Login business logic
│   │
│   └── Posts/
│       ├── PostsListView.swift     # Posts feed UI
│       └── PostsListViewModel.swift # Posts business logic
│
└── SvitlaAppTests/
    ├── Mocks/
    │   ├── MockAuthRepository.swift
    │   ├── MockPostRepository.swift
    │   ├── MockUserRepository.swift
    │   ├── MockUsersData.swift      # User test data factory
    │   └── MockPostsData.swift      # Post test data factory
    │
    └── ViewModels/
        ├── LoginViewModelTests.swift
        └── PostsListViewModelTests.swift
```

### Directory Breakdown

#### **`App/`**
Application configuration, entry point, and navigation coordination.

#### **`Core/`**
Reusable components, shared across features:
- **Models**: Codable data structures
- **Networking**: Actor-based network layer
- **Protocols**: Dependency injection interfaces
- **Repositories**: Data layer implementations
- **Services**: Business services (Auth, etc.)

#### **`Features/`**
Feature modules with View and ViewModel:
- **Login**: Authentication flow
- **Posts**: Posts feed and user display

#### **`SvitlaAppTests/`**
Comprehensive test suite:
- **Mocks**: Test doubles for isolation
- **ViewModels**: Business logic validation
- **UI Tests**: User flow verification

---

## 🚀 Installation

### Prerequisites

Before you begin, ensure you have the following installed:

- **macOS** Sonoma (14.0) or later
- **Xcode** 16.0 or later
- **iOS Simulator** or physical device running iOS 17.0+

### Steps

1. **Clone the repository**

```bash
git clone https://github.com/manuuualvarez/SvitlaApp
cd SvitlaApp
```

2. **Open the project**

```bash
open SvitlaApp.xcodeproj
```

Or simply double-click `SvitlaApp.xcodeproj` in Finder.

3. **Select a target device**

In Xcode:
- Choose a simulator (iPhone 17 recommended) 
- App is available for iPad
- From the scheme selector in the toolbar

4. **Build the project**

```bash
# Via Xcode: Cmd + B
# Or via command line:
xcodebuild -scheme SvitlaApp -destination 'platform=iOS Simulator,name=iPhone 16'
```

---

## 📱 Running the App

### Using Xcode

1. Select the `SvitlaApp` scheme
2. Choose your target device/simulator
3. Press `Cmd + R` or click the Run button
4. Wait for the app to build and launch

### Using Command Line

```bash
xcodebuild -scheme SvitlaApp \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=latest' \
  -derivedDataPath ./build
```

### First Launch

On first launch, you'll see the login screen with two options:

**Option 1: Login with Credentials**
- Email: Any valid email format
- Password: Any password
- Uses Basic Authentication

**Option 2: Continue as Guest**
- Quick access without credentials
- Full app functionality

### API Endpoint

The app connects to:
```
https://northamerica-northeast1-league-engineering-hiring.cloudfunctions.net/mobile-challenge-api
```

**Available Endpoints:**
- `POST /login` - Authentication
- `GET /users` - Fetch users list
- `GET /posts` - Fetch posts (optional userId filter)

---

## 🧪 Testing

### Test Coverage: **93%**

The project includes comprehensive testing across all layers:

### Running Tests

#### Run All Tests

```bash
# Via Xcode: Cmd + U
# Or via command line:
xcodebuild test -scheme SvitlaApp \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=latest'
```

#### Run Specific Test Suite

```bash
# Unit Tests Only
xcodebuild test -scheme SvitlaApp \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=latest' \
  -only-testing:SvitlaAppTests

# UI Tests Only
xcodebuild test -scheme SvitlaApp \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=latest' \
  -only-testing:SvitlaAppUITests
```

#### Run Sequential Tests (Single Simulator)

```bash
xcodebuild test -scheme AllTests \
  -destination 'platform=iOS Simulator,name=iPhone 16,OS=latest'
```

### Test Structure

#### **Unit Tests** (`SvitlaAppTests/`)

**LoginViewModelTests:**
- ✅ Successful login flow
- ✅ Failed login handling
- ✅ Guest access
- ✅ Session persistence
- ✅ Error message display
- ✅ Loading state management

**PostsListViewModelTests:**
- ✅ Data fetching
- ✅ User association
- ✅ Error handling
- ✅ Logout functionality
- ✅ State mutations
- ✅ User filtering

**Key Features:**
- **Isolated Testing** - Mock repositories prevent network calls
- **BDD Pattern** - Given-When-Then structure
- **Dependency Injection** - All dependencies are injectable
- **In-Memory UserDefaults** - No persistent state between tests

#### **UI Tests** (`SvitlaAppUITests/`)

Critical user flows:
- ✅ Complete login flow
- ✅ Guest access flow
- ✅ Navigation between screens
- ✅ Error state handling
- ✅ Logout flow



### Testing Best Practices Implemented

✅ **Protocol-Oriented Mocks** - Type-safe test doubles  
✅ **Elegant Mock Factories** - `MockUsersData`, `MockPostsData` with fluent APIs  
✅ **Isolated Test Suites** - No shared state  
✅ **Async/Await Testing** - Modern concurrency testing  
✅ **Given-When-Then** - Clear test structure  
✅ **MainActor Isolation** - Proper concurrency in tests  

---

## ⚡️ Swift 6 & Concurrency

### Strict Concurrency Checking

This project is built with **Swift 6** and has **strict concurrency checking enabled**, ensuring:

- **Data Race Safety** - Compile-time prevention of data races
- **Actor Isolation** - Protected mutable state
- **Sendable Conformance** - Safe data transfer between contexts
- **MainActor Isolation** - UI updates on main thread

### Concurrency Architecture

#### **Actors for Thread Safety**

```swift
actor NetworkClient: NetworkProtocol {
    // Isolated state - no data races possible
    private let session: URLSession
    
    func request<T: Codable>(_ endpoint: Endpoint) async throws -> T {
        // Automatically serialized access
        let request = try endpoint.buildURLRequest()
        // Safe concurrent operations
        let (data, response) = try await session.data(for: request)
        return try decoder.decode(T.self, from: data)
    }
}
```

**Why Actors for Network Layer:**
- ✅ Thread-safe URLSession management
- ✅ Serialized access to shared resources
- ✅ Prevents race conditions in concurrent requests
- ✅ Natural async/await integration

#### **@MainActor for ViewModels**

```swift
@MainActor
@Observable
final class LoginViewModel {
    // All properties and methods run on main thread
    var email: String = ""
    var isLoading = false
    
    func login() async {
        // UI updates guaranteed on main thread
        isLoading = true
        // ...
    }
}
```

**Why @MainActor:**
- ✅ All UI updates on main thread automatically
- ✅ No manual DispatchQueue.main calls needed
- ✅ Compile-time enforcement of UI thread safety
- ✅ Works seamlessly with SwiftUI's observation

#### **Final Classes for ViewModels**

```swift
@MainActor
@Observable
final class PostsListViewModel {
    // Cannot be subclassed
    // Optimized dispatch
    // Clear ownership
}
```

**Why Final:**
- ✅ Performance optimization (no dynamic dispatch)
- ✅ Clear intent - not designed for inheritance
- ✅ Prevents accidental override of critical logic
- ✅ Better compiler optimization

#### **Structs for Models**

```swift
struct User: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let email: String
}
```

**Why Structs:**
- ✅ Value semantics (copy-on-write)
- ✅ Automatically thread-safe (immutable)
- ✅ Implicitly Sendable when properties are Sendable
- ✅ Stack allocation (better performance)
- ✅ No reference counting overhead
- ✅ Equatable by value, not identity

### Concurrency Guarantees

| Component | Isolation | Reasoning |
|-----------|-----------|-----------|
| **NetworkClient** | `actor` | Thread-safe network operations |
| **Repositories** | `actor` | Serialize data access |
| **ViewModels** | `@MainActor` | UI thread safety |
| **Models** | `struct` | Value semantics, auto-Sendable |
| **Views** | `struct` | SwiftUI requirement, value type |

### Benefits of This Approach

1. **Compile-Time Safety**
   - Swift 6 compiler catches concurrency issues
   - No runtime data races

2. **Clear Ownership**
   - Actor isolation makes ownership explicit
   - No ambiguity about thread safety

3. **Performance**
   - Actors optimize for concurrent access
   - Value types avoid reference counting

4. **Maintainability**
   - Type system enforces correct usage
   - Refactoring is safer

---

## 🎨 Design Decisions

### Why Protocol-Oriented Programming?

**Dependency Injection via Protocols:**

```swift
protocol AuthRepositoryProtocol {
    func login(username: String?, password: String?) async throws -> String
}

// Production
actor AuthRepository: AuthRepositoryProtocol { }

// Testing
@MainActor
final class MockAuthRepository: AuthRepositoryProtocol { }
```

**Benefits:**
- ✅ Easy to mock for testing
- ✅ Loose coupling between layers
- ✅ Swap implementations without changing consumers
- ✅ Interface segregation principle

### Why @Observable over @Published?

```swift
@MainActor
@Observable  // Modern approach
final class LoginViewModel {
    var email: String = ""  // Automatic observation
    var isLoading = false   // No @Published needed
}
```

**Advantages:**
- ✅ Cleaner syntax
- ✅ Better performance
- ✅ Part of Swift's native observation system
- ✅ Works seamlessly with Swift 6 concurrency
- ✅ No Combine dependency

### Why Actor Repositories?

**Thread-Safe Data Layer:**

```swift
actor PostRepository: PostRepositoryProtocol {
    private var networkClient: NetworkProtocol?
    
    func fetchPosts(apiKey: String, userId: Int?) async throws -> [Post] {
        // Automatically serialized - no race conditions
    }
}
```

**Benefits:**
- ✅ Prevents concurrent modification bugs
- ✅ Natural async/await integration
- ✅ Compiler-enforced thread safety
- ✅ Scalable for complex data operations


### Why Separate Auth Service?

```swift
@MainActor
@Observable
final class AuthService {
    private let userDefaults: UserDefaults
    var apiKey: String?
    var isAuthenticated: Bool { apiKey != nil }
}
```

**Single Responsibility:**
- ✅ Centralized session management
- ✅ Observable for app-wide auth state
- ✅ Injected into ViewModels needing auth
- ✅ Easy to test with in-memory UserDefaults

---

## 📊 Code Quality

### Static Analysis

- ✅ **Zero Warnings** - Clean compile
- ✅ **Strict Concurrency** - No data race warnings
- ✅ **Type Safety** - Strong typing throughout
- ✅ **No Force Unwraps** - Safe optional handling
- ✅ **No Force Casts** - Type-safe casting

### Code Organization

- ✅ **MARK Comments** - Clear section separation
- ✅ **Documentation** - Public APIs documented
- ✅ **Consistent Naming** - Swift API Design Guidelines
- ✅ **File Structure** - Logical grouping
- ✅ **Single Responsibility** - Each type has one job


## 🛠 Development Tools

### Xcode Configuration

**Build Settings:**
- Swift Language Version: Swift 6
- Strict Concurrency Checking: Complete
- Minimum Deployment: iOS 26.0

**Schemes:**
- `SvitlaApp` - Main app scheme
- `AllTests` - Sequential test execution


---

## 📄 License

This project is part of a technical challenge and is not licensed for commercial use.

---

## 👤 Author

**Manuel Alvarez**

- 💼 Senior iOS Developer
- 🎯 Specializing in Swift, SwiftUI, and Modern iOS Architecture
- 📧 [alvarezmanuelignacio@gmail.com]
- 💻 [https://github.com/manuuualvarez]
- 🔗 [https://www.linkedin.com/in/manuelignacioalvarez/]



<div align="center">

**Built with ❤️ using Swift 6**

Made for the **Svitla Systems** iOS Developer Challenge

</div>

