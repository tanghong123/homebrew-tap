class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.744.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "e5ff79fb4498b58f0997e310fbd8e39a8ea64c6601be0bc07cdd2ffba1722e74"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "cb209e8606a49f4b86edd670a27a3ac6b70e86d04f8d5c6dd88b3be08e3f8886"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6dbaa58f4cb98cf3be58130e49175c9339040b78f79b3d6905f5e73d54548130"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.744.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e9a41aed24705151df1e7884c0e2e65eb400491d707e94463081c36fad95205"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
