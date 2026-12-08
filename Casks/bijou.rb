cask "bijou" do
  version "0.2.95-bijou.2"
  sha256 "7a006dddb4dd0c7e4a51707f93a96084cee447ea96ef3c02fa2af336add6405f"

  url "https://github.com/jxu-dev-c/Bijou/releases/download/v#{version}/Bijou-#{version}.zip"
  name "Bijou"
  desc "Pocket theater for YouTube, TikTok, and beyond"
  homepage "https://github.com/jxu-dev-c/Bijou"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Bijou.app"

  # signed ad hoc, not notarized
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bijou.app"],
                          writable_paths: ["Bijou.app"], writable_base: :appdir
  end

  uninstall quit: "com.jasonxu.bijou"

  zap trash: [
    "~/Library/Application Support/Bijou",
    "~/Library/Logs/Bijou",
    "~/Library/Preferences/com.jasonxu.bijou.plist",
  ]
end
