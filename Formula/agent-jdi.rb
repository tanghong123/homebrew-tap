class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.636.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "f338625fd9c08766da347a2e90c8a04d112c54970653ff342cfbbe404c14ee9f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2e2ce8600d7bf41652ffd585bc39e18312d9987c02dfa901560e1270862ea3ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8d23dba0d954291be3db67f864d8e3e6130096896c8b6265f79b0fd9ae35cdc"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.636.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f99c46b25ad6fe29f8be3339f1b487b5882a4df8546f380c0cd74c471429f39"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
