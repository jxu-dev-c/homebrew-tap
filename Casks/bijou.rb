cask "bijou" do
  version "0.2.95-bijou.20"
  sha256 "00b1d901b8ae5d576b8293e6f6740ee867aa501cad5ece2070c708be0e17d703"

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
