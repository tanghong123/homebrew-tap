class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.727.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "ed934db674f8a5297b89311e46e859f6050cc57153b6c5a11f4e71c10f2b61c4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "7a90fd03f447c8d466147c1047708f38e8badd49cfaeab53ef70e87434e85bca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c008c69970cc289d420ff1d7f0d7d5011a560c66a6f8e775ab2f175dd43833dd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de24a563f8f962f73aed1ad5a9e09f1a3dd564d2c97c2d2d13866f3f21d889d9"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
