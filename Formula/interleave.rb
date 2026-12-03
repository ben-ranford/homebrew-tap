class Interleave < Formula
  include Language::Python::Virtualenv

  desc "Local workbench for agent conversations and decisions"
  homepage "https://github.com/ben-ranford/interleave"
  url "https://github.com/ben-ranford/interleave/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "8303862d9373c338818c11adc4f9ce657967cd3384492bd17b5265ebf2bf0871"
  license "Apache-2.0"

  depends_on "python@3.13"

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
  end

  test do
    assert_equal "Interleave #{version}", shell_output("#{bin}/interleave --version").strip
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
