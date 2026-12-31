cask "fyluro" do
  version "1.0.0"
  sha256 "d4dd5133415e2e95c7e8e9126547afa9a2a6b6eb5aa58aa70992ecdf0f93f78c"

  url "https://github.com/Taaanos/fyluro/releases/download/v#{version}/Fyluro-#{version}-macos-arm64.zip"
  name "Fyluro"
  desc "Verified media offload app for camera cards"
  homepage "https://fyluro.thanosam.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Fyluro.app"

  # The build has no Developer ID, so Gatekeeper blocks it while the quarantine mark is on it.
  # Homebrew sets the mark on each download; this removes it from the app only.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Fyluro.app"]
  end

  zap trash: [
    "~/Library/Containers/com.thanosam.fyluro",
    "~/Library/Caches/com.thanosam.fyluro",
    "~/Library/Preferences/com.thanosam.fyluro.plist",
    "~/Library/Saved Application State/com.thanosam.fyluro.savedState",
  ]
end
