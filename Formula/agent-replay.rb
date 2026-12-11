class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.646.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "481df5305dd24c4a2fd6e9ebffcf9380ff6e91ddae080276b3178ae50c85709e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "112abd2ab2bb9b504c7489f5f15b709f97d1caa8a8b7066aa7bd2f62b41cc990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1906dc27f74f9e07b51dc52de4b6a6b95b006885213a3c33ac287aa91eb98157"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.646.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ce181248c14e750a37739aabd61437041835c9191ce34765acea3df2132d4b1"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
