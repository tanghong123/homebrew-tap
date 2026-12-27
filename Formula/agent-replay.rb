class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.717.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "af350e9b87cefe4e66e291097600eb32f50c74ff79738efe4be72cffc8162089"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "65534e8a23a4380c88e9f2457f43925279b7a026fd2db6695080595e359c5ea9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c56ef0cebcdd9cfbf310d7bfafbb72bddd4857f781662797734e0137ddb61ff"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed461426fbb9388fbb317f35e0b84d551c2f3d222f91776e93621942a99b98d3"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
