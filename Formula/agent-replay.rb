class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.664.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "57c6488d8e136b57289ed0d84965656114a10906f985e5acdbce728011c21060"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "c47700b2e3aea80a36225807f55c8188e66e1dd8cccc229ab073a0b2ee58f96b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85185457545dfc0db01df823b66c920ea64d61a969ca5843fc51263e68ef7737"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.664.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60f897212af6256d8eb57f656d92f3a9e62e163e31403af16b34fdf4b8cb1186"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
