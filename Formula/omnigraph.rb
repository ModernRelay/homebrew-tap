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
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.0/omnigraph-macos-arm64.tar.gz"
      sha256 "37ddcffeb5a534707a6108f4eb2745789e9bfc8479c5b03f6ba1ad94fb294ef8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.0/omnigraph-linux-x86_64.tar.gz"
      sha256 "84a917f87c28d2b8dbd50abc96f2b5ecafd9e85f95670862c41c8e5100b0c7ff"
    end
    on_arm do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.0/omnigraph-linux-arm64.tar.gz"
      sha256 "7e705bdde902a17ab010cf7683ac8e642cda9bc0969e507fa8d2cacc559e4adb"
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
