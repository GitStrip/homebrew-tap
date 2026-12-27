cask "gitstrip" do
  version "2.5.5"
  sha256 "75d702e68f0e272e08d90a4a4475ca0a172fb42fc73faad213652988ca9d1bed"

  url "https://github.com/GitStrip/gitstrip/releases/download/v#{version}/GitStrip-#{version}.dmg"
  name "GitStrip"
  desc "Checks coding tests and repositories for git hooks and code that runs by itself"
  homepage "https://gitstrip.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GitStrip.app"
  binary "#{appdir}/GitStrip.app/Contents/MacOS/gitstrip-scan"

  # Evidence records and held files live in Application Support: --zap deletes them too.
  zap trash: [
    "~/Library/Application Support/GitStrip",
    "~/Library/Caches/com.district5.gitstrip",
    "~/Library/HTTPStorages/com.district5.gitstrip",
    "~/Library/Preferences/com.district5.gitstrip.plist",
  ]
end
