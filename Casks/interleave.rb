cask "interleave" do
  version "1.6.0"
  sha256 arm:          "3087bf9d8986f2e06ea50076cdd397f88cbd465247001e418272ca3dbaf2474b",
         intel:        "3087bf9d8986f2e06ea50076cdd397f88cbd465247001e418272ca3dbaf2474b",
         arm64_linux:  "3d9333d35c341af00364dae83b5d903a2a11c459b871519b7a4f8f0df438c37a",
         x86_64_linux: "3d9333d35c341af00364dae83b5d903a2a11c459b871519b7a4f8f0df438c37a"

  on_macos do
    url "https://github.com/ben-ranford/interleave/releases/download/v#{version}/Interleave-#{version}-macOS.zip"

    depends_on macos: :sonoma

    app "Interleave.app"
    binary "#{appdir}/Interleave.app/Contents/Resources/host/bin/interleave"
    application = (appdir/"Interleave.app").to_s.shellescape
    command_wrapper "interleave-mac", content: <<~SH
      #!/bin/sh
      if [ "$#" -eq 0 ]; then
        exec /usr/bin/open #{application}
      fi
      exec /usr/bin/open -n #{application} --args "$@"
    SH

    uninstall quit: "com.github.ben-ranford.interleave"
  end
  on_linux do
    url "https://github.com/ben-ranford/interleave/archive/refs/tags/v#{version}.tar.gz"

    binary "interleave-#{version}/dist/interleave-host/bin/interleave"

    preflight_steps do
      run "/bin/sh",
          args:  ["scripts/build-cask-host.sh", "{{HOMEBREW_PREFIX}}/opt/python@3.13/bin/python3.13",
                  "dist/interleave-host"],
          chdir: "interleave-{{version}}"
    end
  end

  name "Interleave"
  desc "Local workbench for agent conversations and decisions"
  homepage "https://github.com/ben-ranford/interleave"

  depends_on formula: "python@3.13"
end
