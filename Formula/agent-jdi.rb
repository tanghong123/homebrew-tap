class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.591.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "705cdf3512ccdde2fa4d82d21607c85e6bcd49343e4dbe5d7bd1fb667e8a3468"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f61b6e7ab70939c7cd9787bbc749a1daf4f6cc3a0ffe47b1a3118b1ceefdd4ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a34584578900b7d83cca0e4aef3fdf74603d8d54fb738234adf795f32daba52"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.591.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "863b2d8549203f1c90ed6faac691cefb0b5cf70f276cea89c11fc2186aca6103"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
