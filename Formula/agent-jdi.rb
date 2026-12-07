class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.624.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "2f02f2d5b75c072f6aed592e9d2eb6016be34d0061b32699f5c4626e7fe41430"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "71b606555d3b5e9e3bc5a3fbc839644b824ef8b0194e836889d780fea4c475c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4f3263882106ce7d14615bf3a887cc98619c57190c8071c7f0063f281d31dfe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.624.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0a7514c3d2a66665c56b0bc071c6ec5f1f4d19e6fb906f961c41fc323b81703"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
