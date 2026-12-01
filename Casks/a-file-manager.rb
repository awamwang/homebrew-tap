# SPDX-License-Identifier: GPL-3.0-or-later
# Generated from awamwang/a-file-manager — do not edit by hand in the tap.
# Source: packaging/homebrew-tap/a-file-manager.rb.tmpl

cask "a-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "38a3f91d5b0a077bbc6d44ae166ed7bf47cd4216f44f57bb3326ae46dc9b796f",
         intel: "02b1bb2cab1c1da1c6bb1a8019d4016f2aaf0056f49341d3009b8baf456b3354"

  url "https://github.com/awamwang/a-file-manager/releases/download/v#{version}/A.File.Manager_#{version}_#{arch}.app.zip"
  name "A File Manager"
  desc "Cross-platform dual-pane file manager"
  homepage "https://github.com/awamwang/a-file-manager"

  app "A File Manager.app"

  # Ad-hoc signed build (no Developer ID / notarization): clear the download
  # quarantine after install so the first double-click works on macOS 15+.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/A File Manager.app"]
  end

  uninstall quit: "com.a-file-manager.app"
end
