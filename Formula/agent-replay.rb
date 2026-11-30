class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.588.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a311dca12bf3d904309e29615e57dfd971587bc6b304a879f8c497fd7dcda604"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "0cb59339ba07da4634eb46c048e0cad45eaa928944f77f853d73bed469c6eda6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d2c760f2cde87387fdb7f0f08555636260b3bdf51ef6bc04442c3dbe7c48d84"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.588.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66dd0e62720cc5caead9a1e052f405059f95661a5b15ec3b56d8ab8ff5c90626"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
