cask "kwire" do
  version "2.6.1"
  sha256 "2de11618622c0b27404a05cd6f92bb027e716a015be223ebbd282d2754ac8dc2"

  # Copied from kwire's (private) release to this public tap's Releases, as Crux's are.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-#{version}/Kwire_universal.app.tar.gz"
  name "Kwire"
  desc "Desktop app for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"

  depends_on macos: :big_sur

  app "Kwire.app"

  zap trash: [
    "~/Library/Application Support/Kwire",
    "~/Library/Application Support/kwire-tui",
  ]
end
