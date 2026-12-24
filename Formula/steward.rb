class Steward < Formula
  desc "Check a dev box against a plan's step headers"
  homepage "https://github.com/tanghong123/homebrew-tap"
  version "0.6.2"

  # Binary-only distribution: the source repository is private; prebuilt binaries ship as release assets on this
  # tap itself.
  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.2/steward-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "14bf834a74d7d2706b53ec5d6e9961005b9f637fae0a7922a4dc64ed69222eb2"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.6.2/steward-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "46417996f6bd26f3e58081d4da94e4dbfafc6c1182ac4dba60e00274621658e7"
    end
  end

  def install
    bin.install "steward"
  end

  test do
    assert_match "steward #{version}", shell_output("#{bin}/steward --version")
  end
end
