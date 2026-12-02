class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.598.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "f9d26fd72e839ab7c42557364234e80ec805f55cf5ff746a9ec239a987e8dc36"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "980c56924c51c561e3368ac765be3db47375a1ad964c854a43654b84e98b1c5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b2d6eef736df4ac3037960d9e95dfbba4b37a39dba176b9039e81ddf30c6322"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6efde1b4a55910a7c6169ec220f01c33a31b614d7ff8d25abd1530ea89e614e"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
