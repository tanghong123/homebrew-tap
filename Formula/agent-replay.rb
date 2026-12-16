class AgentReplay < Formula
  desc "Interactive, read-only viewer for Claude Code session transcripts"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.667.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-replay-aarch64-apple-darwin.tar.gz"
      sha256 "2a584cb5b0c3b607fd68fa573e52ac84c4c4212623a82abd6c2fc6e1f3714325"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-replay-x86_64-apple-darwin.tar.gz"
      sha256 "90e6106f6e6d89e668eee18a0cf312c43d49daa9c39f15c06a3223353b3a0ad5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-replay-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e4a0569052cf8715e34e31d8facbc1f2ee4cb2ffdced9c3d40f379743fc2078"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.667.0/agent-replay-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4fdb456a3452481fce372d201713fb98c544b4411b031efd1d53ad761e9f7323"
    end
  end

  def install
    bin.install "agent-replay"
  end

  test do
    assert_match "agent-replay #{version}", shell_output("#{bin}/agent-replay --version")
  end
end
