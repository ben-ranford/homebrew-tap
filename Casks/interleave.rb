cask "interleave" do
  version "1.5.1"
  sha256 arm:          "cd554b8d1f5039060bd9bffb24e3bcd169a6152412d28f7b6f2e5884045d4c71",
         intel:        "cd554b8d1f5039060bd9bffb24e3bcd169a6152412d28f7b6f2e5884045d4c71",
         arm64_linux:  "97298227108484cc006359d2f5c518436f82636095195dd8c8fcffb3393932fd",
         x86_64_linux: "97298227108484cc006359d2f5c518436f82636095195dd8c8fcffb3393932fd"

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
