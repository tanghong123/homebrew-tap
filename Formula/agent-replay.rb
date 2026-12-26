class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.712.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "a16483b913a7a374060e0e99a74d5fe07437ac046c154efb93a1b09f9f7ce436"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "2a89fd6fc9dcf66b77bfb626e37808f789b19e00ce878f42903505d146849505"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2049d2838afae1522dc18340943069f02ac130906b855ce1935abd5c9e1fdc5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e3a22b7a58d757a4ab9980f68d11890b56a2eb167cb7c9e3cf96b85da966d47"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
