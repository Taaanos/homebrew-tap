cask "fyluro" do
  version "0.8.0"
  sha256 "72e0f6bee9234b8b6bcd0c537e1470a8a2a81015056247bfa5241265d86e5481"

  url "https://github.com/Taaanos/fyluro/releases/download/v#{version}/Fyluro-#{version}-macos-arm64.zip"
  name "Fyluro"
  desc "Verified media offload app for camera cards"
  homepage "https://github.com/Taaanos/fyluro"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Fyluro.app"

  # The build has no Developer ID, so Gatekeeper blocks it while the quarantine mark is on it.
  # Homebrew sets the mark on each download; this removes it from the app only.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Fyluro.app"]
  end

  zap trash: [
    "~/Library/Containers/com.thanosam.fyluro",
    "~/Library/Caches/com.thanosam.fyluro",
    "~/Library/Preferences/com.thanosam.fyluro.plist",
    "~/Library/Saved Application State/com.thanosam.fyluro.savedState",
  ]
end
