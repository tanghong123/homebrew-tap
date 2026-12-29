class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.725.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "d02e16b57b20737efffc244c8d3cdb9030fb347366df3192dcdd6df8d92766a2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "686ff6f0dbba8b7106e72ac687a690387ef92b97217b21dfbdf4e46223f1def7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de2d1186ee99c2103e344c001251e872787770a0f6b487632b46622c12a3be11"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.725.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d6239643e347771a4649d72e25eb3bc0144927df99c1e1661fc228d6290d11d"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
