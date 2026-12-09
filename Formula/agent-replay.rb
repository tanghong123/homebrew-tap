class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.631.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "6dfa6cac2b72e9395e78875ed3372e75d9fc0ec5328f8a51749e2e8f54f5b777"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "17bd6ce37cb6ea3ccc10895b4e3d74710a2cfb689e12c6506500a1a185d49491"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8300e62df05d91d67258cd4ae6a97d6ed0b14e7a9a1d53b684e3926d76ba9c84"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9477cde22944d6685c1a291f12a64e898db8d18895b65acec4f73aabdd9ae64a"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
