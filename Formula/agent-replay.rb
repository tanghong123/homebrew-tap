class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.673.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "6b9e0ebc5f513f584e4826b66621e9a4c49e587b7d93e8872674f66fc755c793"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "d4702c82463827fb5699949e96082820a85109abe3b116dcf3473113e4436f9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1dabd3ba18f81d8b204fde28d58634a5cf37efb01faafdf547858cb42d70894"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e944a7cc9dadf16626643d854a314efc2f3daac39f1fbb855edcd19a06bcc353"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
