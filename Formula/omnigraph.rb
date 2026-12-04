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
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.18.0/omnigraph-macos-arm64.tar.gz"
      sha256 "a8f6c8f56f5134d2a6051566017bfe3798c49bd1f0a5b52ba92773dd2c8b559c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.18.0/omnigraph-linux-x86_64.tar.gz"
      sha256 "5a74293aed06c90f43783eb70f9a3a553e1851e72f3d267cb9c2cb3e49ff1997"
    end
    on_arm do
      url "https://github.com/ModernRelay/omnigraph/releases/download/v0.18.0/omnigraph-linux-arm64.tar.gz"
      sha256 "ab5729fa1c02c1fb407d94179d288c2a0bb369a190250b739dacddc5a5db1615"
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
