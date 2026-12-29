class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.726.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "47e7d9298f438372874ce87cf723a1497301571b3f5dd3ed63554dabbb40e9dd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f3188c17d6ec30b5f382858a9d86f8754f9a43b84d9fcdb1189a80438cebb3fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a6f2cab7e72d044df029c4b3cb887954617a27faccf18a9d8e9e4f66a2e7121c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.726.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a2f52aadb6d724c07a8927a0c80d364863567710272cb4de845746ddf2da389"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
