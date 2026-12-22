# SPDX-License-Identifier: GPL-3.0-or-later
# Generated from awamwang/a-file-manager — do not edit by hand in the tap.
# Source: packaging/homebrew-tap/a-file-manager.rb.tmpl

cask "a-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "131579d11bd99b5b2023cd2dc6f602f82f9ea29ed375cb9437504f2feb0c5e46",
         intel: "3243273209d4c27143b667f0890ec91bbbfb8f45be17919d9cbd928ff9e58441"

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
