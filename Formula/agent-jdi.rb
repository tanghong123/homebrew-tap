class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.718.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3bf26c8a04fa6c15db4f8391e5ef89e6d5c77680cf990cf6e23ca93bd3cdbabb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1071caf7f0b355d4c8acfa2077e168a3a9b862017f7f221c25854b6395f4a644"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "51816ac1e63f6fc4d19ae8ff243588e47f78747a8924031418862f2932bdf47f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.718.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06ecf3a542df1461506cc179c05f49cd28cf4c316496110ad0ea61653b625c79"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
