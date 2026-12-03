class Interleave < Formula
  include Language::Python::Virtualenv

  desc "Local workbench for agent conversations and decisions"
  homepage "https://github.com/ben-ranford/interleave"
  url "https://github.com/ben-ranford/interleave/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2c4918dd19557d702402ba485579b6b2320281cc844d1fd1630e33fbf57f89a2"
  license "Apache-2.0"

  depends_on "python@3.13"

  on_macos do
    depends_on macos: :sonoma
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/ef/55/6dc6d6bb953bdfc52519a0059592c52b6e3b8ad51cf8256dffceb55b0610/setuptools-84.2.1-py3-none-any.whl"
    sha256 "ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2"
  end

  def install
    python = python3
    ENV["PIP_NO_INDEX"] = "1"
    builder = buildpath/"builder"
    wheel_dir = buildpath/"wheel"
    build_venv = virtualenv_create(builder, python, system_site_packages: false)
    build_venv.pip_install resource("setuptools")
    system python, "-m", "pip", "--python=#{builder}/bin/python", "wheel",
                   "--no-deps", "--no-build-isolation", "--wheel-dir", wheel_dir, "."
    wheel = wheel_dir.glob("interleave_workbench-*.whl").fetch(0)
    virtualenv_create(libexec, python, system_site_packages: false).pip_install_and_link(wheel)

    if OS.mac?
      ENV["INTERLEAVE_MAC_HOMEBREW"] = "1"
      system "sh", "scripts/build-mac-app.sh"
      prefix.install "dist/Interleave.app"
      bundle_path = (opt_prefix/"Interleave.app").to_s.shellescape
      launcher = bin/"interleave-mac"
      launcher.write <<~SH
        #!/bin/sh
        if [ "$#" -eq 0 ]; then
          exec /usr/bin/open #{bundle_path}
        fi
        exec /usr/bin/open -n #{bundle_path} --args "$@"
      SH
      launcher.chmod 0755
    end
  end

  def caveats
    if OS.mac?
      <<~EOS
        Run `interleave-mac` to open Interleave or `interleave-mac --demo` to try the offline demo.
      EOS
    else
      <<~EOS
        Run `interleave --demo` to open the browser workbench with sample data.
      EOS
    end
  end

  test do
    cli = bin/"interleave"
    assert_equal "Interleave #{version}", shell_output("#{cli.to_s.shellescape} --version").strip
    if OS.mac?
      app = prefix/"Interleave.app"
      plist = (app/"Contents/Info.plist").to_s.shellescape
      %w[CFBundleVersion CFBundleShortVersionString].each do |key|
        assert_equal version.to_s, shell_output("/usr/bin/plutil -extract #{key} raw #{plist}").strip
      end
      assert_equal "true", shell_output("/usr/bin/plutil -extract InterleaveHomebrew raw #{plist}").strip
      assert_predicate app/"Contents/MacOS/InterleaveMac", :executable?
      assert_predicate bin/"interleave-mac", :executable?
      system "/usr/bin/codesign", "--verify", "--strict", app
    end

    ENV["XDG_STATE_HOME"] = testpath
    smoke = <<~PYTHON
      import json
      import selectors
      import subprocess
      import sys
      import urllib.request

      with subprocess.Popen([sys.argv[1], "--demo", "--no-browser"],
                            stdout=subprocess.PIPE, text=True) as host:
          try:
              with selectors.DefaultSelector() as output:
                  output.register(host.stdout, selectors.EVENT_READ)
                  assert output.select(timeout=10), "No launch URL from the demo"
                  origin, token = host.stdout.readline().strip().split("/#")
              assert origin.startswith("http://127.0.0.1:")
              with urllib.request.urlopen(origin, timeout=5) as response:
                  assert b"<title>Interleave</title>" in response.read()
              request = urllib.request.Request(origin + "/api/state",
                                              headers={"Authorization": "Bearer " + token})
              with urllib.request.urlopen(request, timeout=5) as response:
                  state = json.load(response)
              assert {engine["id"] for engine in state["engines"]} == {
                  "fixture-question", "fixture-approval"
              }
              assert any(artifact["path"] == "station.diff" for artifact in state["artifacts"])
          finally:
              host.terminate()
              host.wait(timeout=5)
    PYTHON
    system formula_opt_bin("python@3.13")/"python3.13", "-c", smoke, bin/"interleave"
  end
end
