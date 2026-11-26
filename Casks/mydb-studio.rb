cask "mydb-studio" do
  version "0.1.8"
  sha256 "1c8bf3d6b2fb160d20b860407b46a6f6c1f422ecb4564abce4ea0bbbe486ffcd"

  url "https://github.com/mydb-studio/releases/releases/download/v#{version}/myDB_Studio_#{version}_universal.dmg"
  name "myDB Studio"
  desc "High-performance, crash-resilient database management desktop application"
  homepage "https://mydbstudio.com"

  livecheck do
    url "https://github.com/mydb-studio/releases/releases/releases"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "myDB_Studio.app", target: "myDB Studio.app"

  zap trash: [
    "~/Library/Application Support/MySQL Studio",
    "~/Library/Application Support/com.mydbstudio.desktop",
    "~/Library/Caches/com.mydbstudio.desktop",
    "~/Library/Preferences/com.mydbstudio.desktop.plist",
    "~/Library/Saved Application State/com.mydbstudio.desktop.savedState",
  ]
end
