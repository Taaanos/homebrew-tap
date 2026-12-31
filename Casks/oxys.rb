cask "oxys" do
  version "1.2.0"
  sha256 "3e527a05b0b3da264d0c508d2f7bf38f6e18ece6b4f3b102bc3f03949b39cec5"

  url "https://github.com/Taaanos/oxys/releases/download/v#{version}/Oxys.zip"
  name "Oxys"
  desc "Keyboard-first RAW culler"
  homepage "https://github.com/Taaanos/oxys"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Oxys.app"

  # The build has no Developer ID, so Gatekeeper blocks it while the quarantine mark is on it.
  # Homebrew sets the mark on each download; this removes it from the app only.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Oxys.app"]
  end

  zap trash: [
    "~/Library/Caches/com.thanosam.Oxys",
    "~/Library/Preferences/com.thanosam.Oxys.plist",
    "~/Library/Saved Application State/com.thanosam.Oxys.savedState",
  ]
end
