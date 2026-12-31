class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.738.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "2a937adce4ed7ca164f754055edd9847019542b35d504e483ad538b47e0a2902"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "151593062323533a63e6ffcbbe204fd0aa6cd39383a312ce6f1fa6ad683fecb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "510ea2d32272f6a26565d769ff95b8b738136141bf1f310482a66284624448cd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.738.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13735c710391139ec9798ef6d45ea08d98f43c7eacd13a3e5d4f7c819f3e4d32"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
