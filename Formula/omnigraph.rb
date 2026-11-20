class Omnigraph < Formula
  desc "Typed property graph database with Git-style workflows"
  homepage "https://github.com/ModernRelay/omnigraph"
  license "MIT"
  head "https://github.com/ModernRelay/omnigraph.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.16.0/omnigraph-macos-arm64.tar.gz"
      sha256 "f398bbfd1c00d0229bf6c8ca50a33d8245e9ae050ca55e11f355db7fca4941e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.16.0/omnigraph-linux-x86_64.tar.gz"
      sha256 "9b080f761e3d0ec7679a5cb60d479ba2e8982bf9797420a2b75ce99c2b029779"
    end
    on_arm do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.16.0/omnigraph-linux-arm64.tar.gz"
      sha256 "98030e3bdb8843765a556fddcf926904bade4cfaa3e3affd324fcd9e99990651"
    end
  end

  def install
    bin.install "omnigraph", "omnigraph-server", "omnigraph-azure-admission"
  end

  test do
    assert_match "omnigraph ", shell_output("#{bin}/omnigraph version")
    assert_match "HTTP server for the Omnigraph graph database", shell_output("#{bin}/omnigraph-server --help")
    assert_match "Azure Blob lease admission", shell_output("#{bin}/omnigraph-azure-admission --help")
  end
end
