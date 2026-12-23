class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.700.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "b3041793796b330bfcf53d81e62f55e73be87fbd7a962bf74dad57dc1084b8e1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c07ad98203b4d194383b67bfbfe163d5875f0071705311aa66bc67a7a80183b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "894ade3c4150b6604e97bac47b891f429a19b72dab0ef62d4740438d5e362a91"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.700.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41003eb851d49e9d5624e584492edc2aba80064e2f4161c50e688434d60d1996"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
