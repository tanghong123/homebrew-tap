class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.605.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "b784b62d7b71fde0903dbdd9c4775c6bd04e8d46a9d306b6175abb30a5561dc5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "06f984b627cd89abe38d10ea617de83c02b177f98dbdbcecc3e29f3842ec0fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f99e6d0867fa6df2c045af45767fd79b467a2b2d7f0d260be77e8ebd9d9dcfe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.605.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d761092838594262af7efe1109637937de2631f116152d5a31b4a02225df6336"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
