cask "sona" do
  version "3.4.0"
  sha256 "b3660a563b4e2af2a352fb7114cedc99155d9001c61f4a2c1806224081dee583"

  url "https://cvkdicxdwigmxqhfvfvs.supabase.co/storage/v1/object/public/releases/v#{version}/Sona-macOS.zip",
      verified: "cvkdicxdwigmxqhfvfvs.supabase.co/storage/v1/object/public/releases/"
  name "Sona"
  desc "AI audio plugin: music, sound effects, voice and audio editing in your DAW"
  homepage "https://sona.audio/"

  livecheck do
    url "https://sona.audio/llms.txt"
    regex(/Current version:\s*v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "Sona.app"
  artifact "Sona.vst3", target: "~/Library/Audio/Plug-Ins/VST3/Sona.vst3"
  artifact "Sona.component", target: "~/Library/Audio/Plug-Ins/Components/Sona.component"

  # Sona is signed ad hoc, not notarized: clear the download quarantine so the DAW can load it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Sona.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/Sona.app"]
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "/Users/{{user}}/Library/Audio/Plug-Ins/VST3/Sona.vst3"],
        must_succeed:   false,
        writable_paths: ["/Users/{{user}}/Library/Audio/Plug-Ins/VST3"]
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine",
                         "/Users/{{user}}/Library/Audio/Plug-Ins/Components/Sona.component"],
        must_succeed:   false,
        writable_paths: ["/Users/{{user}}/Library/Audio/Plug-Ins/Components"]
  end

  zap trash: [
    "~/Library/Application Support/Sona",
    "~/Music/Sona",
  ]

  caveats <<~EOS
    Rescan plug-ins in your DAW to find Sona (VST3 and Audio Unit).
    Sign in from the plugin: it opens your browser for a passkey. 30 free tokens to start.
  EOS
end
