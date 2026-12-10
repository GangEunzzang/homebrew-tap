cask "threadline@beta" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "dcfa815ec771d4cc06220a79968d1bd772627934c5467c46b792ad8e06accd44",
         intel: "105fee9e85b638198484cfb7446236b19b56241ad3ce57cfb41e766014345b1d"

  url "https://github.com/GangEunzzang/threadline/releases/download/v#{version}/Threadline_#{version}_#{arch}.dmg"
  name "Threadline Beta"
  desc "Trace each feature from spec to shipped code with AI coding agents"
  homepage "https://github.com/GangEunzzang/threadline"

  livecheck do
    url "https://api.github.com/repos/GangEunzzang/threadline/releases"
    regex(/^v?(\d+(?:\.\d+)+(?:[.-][\w.]+)?)$/i)
    strategy :json do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "threadline"
  depends_on macos: :monterey

  app "Threadline.app"

  zap trash: [
    "~/Library/Application Support/dev.threadline",
    "~/Library/Application Support/dev.threadline.app",
    "~/Library/Caches/dev.threadline.app",
    "~/Library/WebKit/dev.threadline.app",
  ]
end
