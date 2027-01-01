class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.740.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "850eabbf52031a540f2d48901d047896eb36df18013e9b6cf82774e55711b574"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "658f658ae351cf0ef77db0cb5504ff8cb72dda380ed2ba7fb5002815a6cdd2bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2798ff9780c5e1d0d04a439123d5a62a1c02daf95325bc9e602c939556107fee"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "466f5f2c1ce7b51aad69a693679df76da338107769b84a8fff1b635d19f0ec55"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
