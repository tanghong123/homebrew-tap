class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.649.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "964c296e4d0e6f16e4b971f92dfa5fed276a294328706d66be1e432a84df2287"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "6111e72680aba1f8365327b74d59467a9cb80b9b0680655ec83f49950cecc7bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86e9627660888504ca204e0f841a28280acb3ef7f9d4c4e6d4bb93ae927c65da"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.649.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2514a754acbde8ca6a41d65a001a68e8e04d1c5f6288e2a68495147687748bff"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
