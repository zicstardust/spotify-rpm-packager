# Spotify RPM Packager

> [!IMPORTANT]
> **Independent, unofficial project. Not affiliated with, endorsed by, sponsored by, or supported by Spotify AB.**
>
> Spotify® is a trademark of Spotify AB. All rights to the Spotify name, logo, software, and related intellectual property belong to their respective owners.
>
> This project is an independent packaging utility maintained by its author. It is not an official Spotify product, and Spotify provides no support, warranty, or guarantee regarding its operation.

## Legal Disclaimer

Spotify RPM Packager is an independent, community-developed utility intended to automate the preparation of RPM packages for RPM-based Linux distributions.

**This repository distributes packaging scripts and configuration files, not the proprietary Spotify client.**

The tool may retrieve software packages directly from their respective upstream sources and process them locally on the machine where the user runs the tool.

### Spotify Software and Intellectual Property

- The Spotify client is proprietary software owned by Spotify AB and/or its licensors.
- Spotify's software, trademarks, logos, artwork, and other proprietary assets are NOT covered by this project's license.
- This project does not claim ownership of, or grant any rights to, Spotify's software or intellectual property.
- Users are solely responsible for reviewing and complying with Spotify's applicable Terms of Use, End User Agreement, and other licensing conditions.
- This project does not grant permission to modify, redistribute, sublicense, or commercially exploit Spotify's proprietary software.
- Any rights or permissions concerning Spotify's software must come directly from Spotify or its respective licensors.

### Distribution Policy

The project maintainers do not provide precompiled Spotify RPM packages or host a public repository containing the proprietary Spotify client.

The packaging process is intended to be initiated and executed by the end user. Users are responsible for any packages generated through their own execution of the tool, including their installation, use, storage, and further distribution.

Nothing in this repository should be interpreted as authorization from Spotify to redistribute its software.

### No Affiliation or Endorsement

This project is not affiliated with, associated with, authorized by, endorsed by, or in any way officially connected to Spotify AB, its subsidiaries, or its affiliates.

The Spotify name is used exclusively to identify the software this utility is designed to work with.

### Disclaimer of Warranty and Limitation of Liability

This project is provided **"AS IS" and "AS AVAILABLE"**, without warranties of any kind, express or implied, to the maximum extent permitted by applicable law.

The maintainer makes no representations or warranties regarding:

- Compatibility with any particular Linux distribution or system configuration.
- The availability, integrity, or continued accessibility of upstream software packages.
- The functionality, security, or reliability of generated RPM packages.
- Continued compatibility with future Spotify releases.

To the maximum extent permitted by applicable law, the maintainer shall not be liable for claims, damages, losses, or other liabilities arising from the use, inability to use, modification, installation, or distribution of this project or packages generated with it.

Users assume responsibility for evaluating the tool and its output before using them.

### Third-Party Software

This project may interact with or depend on third-party software and libraries, including components provided by Linux distributions and FFmpeg.

Such components remain subject to their respective licenses and copyright notices.

See [THIRD-PARTY-LICENSES](THIRD-PARTY-LICENSES) for additional information.



## Project

A tool that automates the preparation of RPM packages for Spotify on RPM-based Linux distributions such as Fedora and RHEL derivatives.

The project provides scripts and configuration files for local package generation and system compatibility adjustments.

[GitHub](https://github.com/zicstardust/spotify-rpm-packager)

[Codeberg](https://codeberg.org/zicstardust/spotify-rpm-packager) (Mirror Repository)


## Features
- Includes a repository web server for automatic Spotify updates
- Built-in FFMPEG libraries for playing local files
- Persistent flags configuration file
- Persistent environment variables configuration file
- Scalable desktop icon
- Defaults flags and environment variables to improve Fedora/RHEL compatibility


## Usage, Self-hosting Repository for automatic updates, Common Issues

[Wiki](https://github.com/zicstardust/spotify-rpm-packager/wiki)
