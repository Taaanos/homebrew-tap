class Fyluro < Formula
  desc "Verified media offload CLI for camera cards"
  homepage "https://github.com/Taaanos/fyluro"
  url "https://github.com/Taaanos/fyluro/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "b39b17af325d884ce6d5b79303d60c205866ed3f7c482f0db487599467e8fc33"
  license "GPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "fyluro"
    bin.install ".build/release/fyluro"
  end

  test do
    assert_match "Safely ingest media", shell_output("#{bin}/fyluro --help")
  end
end
