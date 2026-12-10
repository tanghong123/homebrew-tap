class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.641.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "0253da815e8eba46150a0c6307626f6d5381bbc70964baa9ef47bbbfb712751f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "7a69009bf7dd94058cbef5c95b0071c86444d3d6574a6e264f73eb0fe7831aa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f934a62afec36253bf776f779006dc8c5582f9fb7b09dcecc738db47d8d401ae"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.641.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2fadebc02fc216831a5ea415a05efff9df4d5910470ee01d5997e9445065e6f"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
