class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.711.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "62e9a2f93209946733f4e9368d0276ce9529597ce377d8646e0ce4930f01e386"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "765e33a651bb8e3977e2d8a89e3a0232302de0a8aa5255bfe20a4e1f292062e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec07921a9fb413059948602a5ffd36dded6f6ce68c36b9ec8ab330ae9709fefe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.711.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4ccb332dc1f35b398e1dfaff818b2dfa4121a3ab193ca34cb12bebc0f066358"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
