# SPDX-License-Identifier: GPL-3.0-or-later
# Generated from awamwang/a-file-manager — do not edit by hand in the tap.
# Source: packaging/homebrew-tap/a-file-manager.rb.tmpl

cask "a-file-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "e5b4c500c9bce353ed4900ed82bdca9532889cb94cd05fbdf725b554711c809a",
         intel: "647f6be49cfb7afe511e1ae03a06f83af3ffe40cebef98888398f7fca2a2a8ae"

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
