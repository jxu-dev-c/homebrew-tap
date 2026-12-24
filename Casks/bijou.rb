cask "bijou" do
  version "0.2.95-bijou.18"
  sha256 "f15334a9bfe8b894fb0363a22e5b6882d43642a4a22921fed7400bc0bb09556f"

  url "https://github.com/jxu-dev-c/Bijou/releases/download/v#{version}/Bijou-#{version}.zip"
  name "Bijou"
  desc "Native video client for Bilibili and YouTube"
  homepage "https://github.com/jxu-dev-c/Bijou"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Bijou.app"
  binary "#{appdir}/Bijou.app/Contents/Helpers/bijou"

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
