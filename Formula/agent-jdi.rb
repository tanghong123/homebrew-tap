class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.680.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "42a1b70d9802777dcec48dbad498b8673a9a245ce16f1646f3e09ad615c55e0d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "502b1f24c572ed4ff01f5d04a2d324e5837c1c6d160805a371460acfedf98f3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44bee313354c7a87c423f091b10b80e6a8e858d1843f99349e5919243369b20d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.680.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "892c5dd4862d2af509412b2bb94f13b6a71b2feef0a017bdbb5ae6dfa90b0d7b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
