#!/bin/sh
# Builds the files attached to a GitHub release: a .dmg (drag to Applications) and a .zip.
# The app is universal: one file that runs natively on Apple Silicon and on Intel Macs.
# Usage: ./release.sh   (needs cargo-bundle: cargo install cargo-bundle, and rustup with
#                        the aarch64-apple-darwin and x86_64-apple-darwin targets)
# Output goes to dist/. Upload with: gh release create v<version> dist/*
set -e
cd "$(dirname "$0")"

# Use rustup's compiler: a Homebrew Rust has no Intel standard library to build the Intel target.
export RUSTC="$(rustup which rustc)"
cargo() { rustup run stable cargo "$@"; }

version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml | head -1)
name="ByteBroom-$version-macos-universal"

cargo build --release --target aarch64-apple-darwin
cargo build --release --target x86_64-apple-darwin
cargo bundle --release --target aarch64-apple-darwin
app=target/aarch64-apple-darwin/release/bundle/osx/ByteBroom.app
# Join the two chips' builds into the one program the app bundle runs.
lipo -create -output "$app/Contents/MacOS/bytebroom" \
    target/aarch64-apple-darwin/release/bytebroom target/x86_64-apple-darwin/release/bytebroom
# Ad-hoc signature: no Apple account needed. Without one, a downloaded copy is reported
# as "damaged"; with one, macOS only asks the user to allow it once.
codesign --force --deep --sign - "$app"

rm -rf dist && mkdir -p dist/stage
cp -R "$app" dist/stage/
ln -s /Applications dist/stage/Applications
hdiutil create -quiet -volname ByteBroom -srcfolder dist/stage -format UDZO "dist/$name.dmg"
ditto -c -k --keepParent "$app" "dist/$name.zip"
rm -rf dist/stage
ls -lh dist
lipo -archs "$app/Contents/MacOS/bytebroom"
