class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.663.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "10483a05f04b120e155e2b8210b9459a1116e3f87b4fb90feb2b79a03e5f2e54"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "258e8ebcf82c2e0ede82db00ec932179011ab99687deca9b41f791891f6bb2c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "adf18bcfa2eea72eaef04a14291ef833901de3cb7e22fa779aaeb59103975a5c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.663.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a890332010f4b7d88dcc9eff976504e96e29bd80680b72310494594aa04a230"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
