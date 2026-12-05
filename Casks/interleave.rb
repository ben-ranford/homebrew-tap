cask "interleave" do
  version "1.5.0"
  sha256 "f1c6630a535e9e893e635d4e8aa0df4f1bc1e7cae7dcd34fed47aa5b8188df1a"

  on_macos do
    depends_on macos: :sonoma

    app "interleave-#{version}/dist/Interleave.app"
    binary "#{appdir}/Interleave.app/Contents/Resources/host/bin/interleave"
    application = (appdir/"Interleave.app").to_s.shellescape
    command_wrapper "interleave-mac", content: <<~SH
      #!/bin/sh
      if [ "$#" -eq 0 ]; then
        exec /usr/bin/open #{application}
      fi
      exec /usr/bin/open -n #{application} --args "$@"
    SH

    preflight_steps do
      run "/bin/sh",
          args:         ["scripts/build-mac-app.sh"],
          env:          { "INTERLEAVE_MAC_CASK_PYTHON" => "{{HOMEBREW_PREFIX}}/opt/python@3.13/bin/python3.13" },
          chdir:        "interleave-{{version}}",
          print_stdout: true
    end

    uninstall quit: "com.github.ben-ranford.interleave"
  end
  on_linux do
    binary "interleave-#{version}/dist/interleave-host/bin/interleave"

    preflight_steps do
      run "/bin/sh",
          args:  ["scripts/build-cask-host.sh", "{{HOMEBREW_PREFIX}}/opt/python@3.13/bin/python3.13",
                  "dist/interleave-host"],
          chdir: "interleave-{{version}}"
    end
  end

  url "https://github.com/ben-ranford/interleave/archive/refs/tags/v#{version}.tar.gz"
  name "Interleave"
  desc "Local workbench for agent conversations and decisions"
  homepage "https://github.com/ben-ranford/interleave"

  depends_on formula: "python@3.13"
end
