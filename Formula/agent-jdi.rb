class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.666.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ae9a3b03afa9076ca83d6a906ed0fce69c03e6d4f5bfe407127751d059cc6ba2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ce0d8dca6ed478f7bdb903d2d49c91e486b9ede2adc6d9019629cbcf92fc9eac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79e2bd82248c9bc486c57daa869936669bc96997bdb2a79d1de3b30dd5b7fd6c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.666.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aeae082695d1af9fa5b3d99076e7e8134107b50c07409f4ed1c686ea7d50f48d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
