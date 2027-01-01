class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.742.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d6051184b8847ba6713c15e19e40cc6f59459756b7333f8bd157767f9cd31592"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "42064e9ca5af9db3d03de04c06fa7ad441bf9ff169c4b442758ce4b139878343"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2053fc2e148b0121335d3f8beecb9b457c707c45f5968df3756ed02238d776f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.742.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cac4edd60ff43cfa0509443fb692d18933a8bbd990b8312b1b99ac8e85710630"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
