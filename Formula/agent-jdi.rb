class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.724.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "8bdc86f088a94f6e7adda533db726782d6668f648392974514ecebe1f53155de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ee676e13e05dd1337f24c7ea80c48df00face4a8b54c8368c8c6ea5b2f247ab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1c947103bbfe14d0dd3e012b356a0f70e3385b5d6aee83856d80de632b3d3fb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b199ac72bf0fce0a38a0de72151ee04a54eb1bd44bc1fbb54ac982bbc10bb47d"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
