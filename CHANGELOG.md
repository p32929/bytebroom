# Changelog

All notable changes to ByteBroom, newest first. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions match the GitHub releases.

## [0.2.0] - 2026-12-07

### Added

- Intel Macs supported: the download is now one app that runs natively on both Apple Silicon and Intel Macs.
- External drives are scanned too, so projects on a plugged-in drive are found.
- More project folders found: Terraform, Serverless and AWS SAM build output, Unity `Library` caches and several framework build folders.
- More caches found: npx, NuGet, ccache, Ivy, Cargo git checkouts, Terraform plugins, conda packages, uv Python versions, Android system images, Podman data, and installed Node, Python and Rust versions (all under "look first").
- Python `__pycache__` folders listed under "look first".
- `uninstall.sh` to remove ByteBroom.

### Fixed

- Reinstalling with `install.sh` no longer puts a stray link inside the app.

### Changed

- Docs: README rewritten in plain English, with a share and support footer and links to more apps on OpenStore.

## [0.1.0] - 2026-11-14

### Added

- First release: a macOS app that finds what is safe to delete and frees the space.
- Clean up project build folders (`node_modules`, `target`, `build`, `Pods`, `.venv` and more), package manager caches, Xcode build data, and app caches and logs.
- A "look first" list for simulators, emulators, Docker and VM data, Downloads, temporary files and backups.
- Apps tab: every installed app with the files it left around the system; tick one to remove it completely.
- Move to Trash or delete for good, with a progress window; git-tracked folders and top-level folders are never offered.
- Light and dark mode, an app icon, an About window with the version number, and an install script that needs no `sudo`.
- Build refuses to run on anything but macOS.
