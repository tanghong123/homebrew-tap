class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.633.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "37ca1ac923aae0c3a5bbe8904f5f26ff2abd112463882d539f23d284448403dc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9280c4126b84e0129b54b45a6b1cc42e722a282e3a2152db65320a1c5b113399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95841894cd405454e6559231af701d78d0c6ddba1c6db2290fc83fc69577ea90"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.633.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aef0ab70b200c2c22444e56e6b6a06c04a44b37adf5b9dcbcf9f7933880ef1c5"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
