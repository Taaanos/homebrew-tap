class Fyluro < Formula
  desc "Verified media offload CLI for camera cards"
  homepage "https://github.com/Taaanos/fyluro"
  url "https://github.com/Taaanos/fyluro/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "8e323bf016677ffc61b928c7df58884e762e6e52f063085c9b361b35519ccba8"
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
