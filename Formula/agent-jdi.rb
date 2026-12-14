class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.660.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "a4d8b1bc9d384c41e7baca5aa13ede200727f4717982ac79165c624d209b441d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "5cb67817f9e977fb4979d87bba05e7a6600fe89d7b45618e96a91f97ac203ebb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55b92779477a0fd3270b75712377ab0b8372b9236277bda85d2eb8e8516c726b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.660.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "785ce55a844b2b527dc8ae41f4b4dd8cd183d4ca86b7477f7c20b0ca73e4ee46"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
