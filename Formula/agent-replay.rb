class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.639.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "7a54dacfd209ab297fe10cd428214ebbdb73d0ddf13d40efd42b57e32c67da99"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "3ba9751e3880caff318439db88995f12389b61b5369ae782434eab41149dc418"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf2ffca29217a5bb5c7b28ac014178e426757e5f51e0015fb207a09acb31fc30"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.639.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2abd563df663ae4570ed5b1b46dca76bb2af433cdf7afa1bf9ee09b87078241"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
