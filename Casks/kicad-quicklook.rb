cask "kicad-quicklook" do
  version "0.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/tomridl/homebrew-tap/releases/download/kicad-quicklook-v#{version}/KiCadInspector-#{version}.zip"
  name "KiCad Quick Look"
  name "KiCadInspector"
  desc "Quick Look previews of KiCad schematics, boards, footprints and libraries"
  homepage "https://github.com/tomridl/homebrew-tap"

  livecheck do
    url :url
    regex(/^kicad-quicklook-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :sonoma"

  app "KiCadInspector.app"

  # Quick Look only sends files to an extension that is registered and
  # enabled. Opening the app once would register it; this does it on install,
  # so a preview works straight away.
  postflight do
    lsregister = "/System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/" \
                 "LaunchServices.framework/Versions/A/Support/lsregister"
    system_command lsregister, args: ["-f", "#{appdir}/KiCadInspector.app"]
    system_command "/usr/bin/pluginkit",
                   args: ["-a", "#{appdir}/KiCadInspector.app/Contents/PlugIns/KiCadQuickLook.appex"]
    system_command "/usr/bin/pluginkit", args: ["-e", "use", "-i", "com.tomridl.KiCadKit.QuickLook"]
    system_command "/usr/bin/qlmanage", args: ["-r"]
  end

  uninstall quit: "com.tomridl.KiCadKit"

  zap trash: [
    "~/Library/Application Scripts/com.tomridl.KiCadKit",
    "~/Library/Application Scripts/com.tomridl.KiCadKit.QuickLook",
    "~/Library/Containers/com.tomridl.KiCadKit",
    "~/Library/Containers/com.tomridl.KiCadKit.QuickLook",
  ]
end
