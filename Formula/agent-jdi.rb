class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.610.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "4819cbed0529384246dfff305e362ae454d1f395a032729cafbc1ae0144bef87"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "0b603c8baaa532288cd13c9eaf06a3fc17e0c9b558b33f19cea5034048d6cee8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9cb05e16e6d55fe9b8c6506bbca058c6beeed7c697fc397474504997f98dfbeb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6095559e9266fbce6e408f8745e169eebd3b3e8b9eb79f35a2df3442c0a7aee"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
