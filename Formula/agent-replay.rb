class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.735.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "4a8e02992449852454fcea938d28079e783b224a7f9d770b3e5e0170c3e82c0b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "fd2ea0b080904b1252690b1a05eef775c67f1a5951243ad1c346c8d7e2e1ed64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2aa6fbfdb91df087569270fc1c3ac9599e8d2546e7183af585c0fff286af0899"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34f012a031103afe89ec076dcc32196f99770fa7fa84f9c0d9e89c4b94ef7cec"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
