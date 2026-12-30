class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.733.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "84f855ec0d5731c2c87b747d6a0c817a17524f31a4ab52600e5bba31f9ebae5a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "44efd422b4c7314ffc11c12ca19574ec2309f12a076e01668d25c4f19a05eef5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca4ab44dd510d69ad9c5aea3c73aa06f0fa529ca49494e574423e247c48b7f88"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.733.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94d8e35494b8aacc6912099ecc0fcd8ffd3e7a2324ad4fed1c1d3994b677da45"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
