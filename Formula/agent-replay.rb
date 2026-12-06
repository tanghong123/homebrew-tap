class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.616.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "9651cb966c9c8e3f1676fb45f886d620264a9801d734f93ca364bad7bbf917da"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "a98ddd60890f9a4cac3035e9608ccdf300c213bd72a56e9af364459555a18994"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "046bc37d3911318ce1fbb62e21f27dcd099b12c403fb443aacfbf3968536797f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a85ee5ed15ebdcf87c08b46e483e4680b2e02eb6a343b6f48d4f4b3ce01de89d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
