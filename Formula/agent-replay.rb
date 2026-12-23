class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.702.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "e1eae1b3cde47d0bda511e01f61b3a599d8a5a796e7bc3f4e95de5a66b4d225d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "851b2aace7c9b4f8b43f7f98ef4f3e48251d73f9948b35f6eb92abd41829eeef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f664908159f756d1a0052189da07db68d70ee17ca1412a9bf54ffca6af504ea"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df75469586432fda5d328191078de1f2e0c75d4cfc443487f403b06167a7faa8"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
