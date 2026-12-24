class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.709.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "8bc3efd07a63f9eab4392671dda5a44d1c43607e3c727f47806e26bd304c226e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "9e68e76739d2463133f462ea64e4adcff1fd8b84fa91be3e97bcad3587f7eb1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94df372395e687067acc175f330c825529babb931edd3fae7e8bfed5cb2412cb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.709.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4bcbd610e4c5e4538cfb952ebf3aebc87fd7364e2733014c1bad14644fa65fb6"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
