# Adobe Experience Platform Campaign SDK

[![SPM](https://img.shields.io/github/v/release/adobe/aepsdk-campaign-ios?color=orange&label=SPM&logo=apple&logoColor=white&sort=semver)](https://github.com/adobe/aepsdk-campaign-ios/releases)
[![CircleCI](https://img.shields.io/circleci/project/github/adobe/aepsdk-campaign-ios/main.svg?logo=circleci&label=Build)](https://circleci.com/gh/adobe/workflows/aepsdk-campaign-ios)
<!--[![Code Coverage](https://img.shields.io/codecov/c/github/adobe/aepsdk-campaign-ios/main.svg?logo=codecov&label=Coverage)](https://codecov.io/gh/adobe/aepsdk-campaign-ios/branch/main)-->

## About this project

The AEPCampaign extension represents the Campaign Standard Adobe Experience Platform SDK that is required for registering mobile devices with your Campaign instance as well as creating in-app messages for your mobile app. The extension also enables the setting of linkage fields for use in creating personalized in-app messages.

## Requirements
- Xcode 15.3 (or newer)
- Swift 5.10 (or newer)
- iOS 15 to 27

## Installation
AEPCampaign is distributed through Swift Package Manager and as an XCFramework.

### [Swift Package Manager](https://github.com/apple/swift-package-manager)

To add the AEPCampaign Package to your application, from the Xcode menu select:

`File > Swift Packages > Add Package Dependency...`

Enter the URL for the AEPCampaign package repository: `https://github.com/adobe/aepsdk-campaign-ios.git`.

When prompted, make sure you change the version to `5.0.0`.

Alternatively, if your project has a `Package.swift` file, you can add AEPCampaign directly to your dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/adobe/aepsdk-campaign-ios.git", .upToNextMajor(from: "5.0.0")),
],
targets: [
    .target(name: "YourTarget",
            dependencies: ["AEPCampaign"],
            path: "your/path")
]
```

### Binaries

To generate `AEPCampaign.xcframework`, run the following Makefile target from the project root directory:

```bash
$ make archive
```

This generates the xcframework under the `build` folder. Released builds are also attached to the [GitHub releases](https://github.com/adobe/aepsdk-campaign-ios/releases) as `AEPCampaign-<version>.xcframework.zip`.

Drag and drop `AEPCampaign.xcframework` to your app target in Xcode, together with the `AEPCore`, `AEPServices`, `AEPIdentity` and `AEPRulesEngine` XCFrameworks from the [aepsdk-core-ios releases](https://github.com/adobe/aepsdk-core-ios/releases).

## Development

The project uses Swift Package Manager only. AEPCampaign supports iOS only.

| Path | Purpose |
| --- | --- |
| `Package.swift` | The shipped `AEPCampaign` library |
| `TestApps/AEPCampaignSPMTests/AEPCampaignSPMTests.xcodeproj` | Unit and functional tests. Uses this checkout as a local package and resolves AEPCore and AEPTestUtils by URL |
| `TestApps/AEPCampaignTestApps.xcodeproj` | Sample app (`CampaignTester`) |
| `AEPCampaign.xcodeproj` | Framework target used only to build the release XCFramework |

To try local changes of another AEP package, drag its folder into the open project in Xcode (local package override). Do not commit that change.

#### Open the projects

~~~
make open-tests   # test project
make open-app     # sample app
make open         # framework project (downloads the core XCFrameworks into .deps first)
~~~

#### Command line integration

| Command | What it does |
| --- | --- |
| `make test` | Unit and functional tests on iOS |
| `make unit-test-ios`, `make functional-test-ios` | One test suite |
| `make build-sample-apps` | Builds the sample app |
| `make archive` | Builds `AEPCampaign.xcframework` against the released core XCFrameworks (`make setup-deps`) |
| `make test-SPM-integration` | Builds a package that depends on this checkout |
| `make build-swift6`, `make test-swift6-consumer` | Swift 6 language mode build and Swift 6 consumer |
| `make build-min-toolchain` | Builds the package with the active toolchain (CI runs it on Xcode 15.4) |
| `make check-test-setup` | Checks that tests stay out of `Package.swift` and the framework project matches it |
| `make lint` | Runs SwiftLint (`brew install swiftlint`) |

### Kept until aepsdk-commons is fixed
The GitHub workflows call the shared [aepsdk-commons](https://github.com/adobe/aepsdk-commons) workflows, which still run CocoaPods steps in their released versions. Until those steps become optional, this repository keeps:
- `Gemfile` (stub): the shared `ios-setup-dependencies-action` runs `bundle install`.
- `make ci-pod-install` and `make test-podspec` (no-op): still called by the shared aepsdk-commons workflows.

CocoaPods is not used anywhere else.

## Documentation

Additional documentation for usage and SDK architecture can be found under the [Documentation](Documentation/README.md) directory.

## Contributing

Contributions are welcomed! Read the [Contributing Guide](./.github/CONTRIBUTING.md) for more information.

## Licensing

This project is licensed under the Apache V2 License. See [LICENSE](LICENSE) for more information.
