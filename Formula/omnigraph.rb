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
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.1/omnigraph-macos-arm64.tar.gz"
      sha256 "96f6f56c8520dfb43030a83da447c857823a9b419bc7100b274a1b174f246a5f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.1/omnigraph-linux-x86_64.tar.gz"
      sha256 "758e0ea99b021242b2ddf949ca937fd25d2387a5f8bd4221f1423c5abad01807"
    end
    on_arm do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.17.1/omnigraph-linux-arm64.tar.gz"
      sha256 "428b19999f8bc3bb6b9e80c934a2333de75718eacc484d6cbaf236d04eba1335"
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
