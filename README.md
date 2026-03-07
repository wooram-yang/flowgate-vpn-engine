# FlowGate OpenVPN Android

**FlowGate OpenVPN Android** is a VPN core library for Android, based on the renowned [ics-openvpn](https://github.com/schwabe/ics-openvpn) project by Arne Schwabe. This repository provides an approach to integrating OpenVPN capabilities into Android applications using AIDL and a VPN Service module.

## Project Structure

* `:openvpn-core`: The modified OpenVPN core logic.
* `:vpn-module-aidl`: AIDL interfaces for inter-process communication.
* `:vpn-module-service`: The Integration Layer.
  * Registers the OpenVPNService (implementation of VpnService) within the AndroidManifest.xml, handling the BIND_VPN_SERVICE permission and intent filter requirements for the Android system.

## Getting Started

### Prerequisites
* NDK 29+
* CMake 3.22.1+

### Integration
1. Clone this repository as a submodule or include it in your `settings.gradle.kts`.
2. Add dependencies to your app module:
```kotlin
implementation(project(":vpn-module-service"))
implementation(project(":vpn-module-aidl"))
```

## License
This project is a derivative work of OpenVPN for Android (ics-openvpn) created by Arne Schwabe.

License: [GNU General Public License v2.0 (GPLv2)](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)

Linking Exception: This project includes special exceptions allowing linking with OpenSSL and Apache 2.0 licensed libraries.

IMPORTANT: As this project is under GPLv2, any derivative work must also be licensed under GPLv2 and its source code must be made available.

## Credits
* [Arne Schwabe](https://github.com/schwabe) for the original ics-openvpn.
