cask "bijou" do
  version "0.2.95-bijou.9"
  sha256 "886ecb38e7e2a757ed3cc55862197d33c4506ba62b22ec0a1aedcbcca73ce700"

  url "https://github.com/jxu-dev-c/Bijou/releases/download/v#{version}/Bijou-#{version}.zip"
  name "Bijou"
  desc "Pocket theater for YouTube and Bilibili"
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
