class Dgen1Companion < Formula
  desc "Mac HUD server and quick-reply companion for dGEN1 + Orca"
  homepage "https://github.com/KimseungMoo/dgen1-companion"
  url "https://github.com/KimseungMoo/dgen1-companion/archive/refs/tags/v2.0.1.tar.gz"
  sha256 "00721aea0d94de256c108a44ce3e8d39ca68aa96f4d728a37072dd17259eac2d"
  head "https://github.com/KimseungMoo/dgen1-companion.git", branch: "main"

  bottle do
    root_url "https://github.com/KimseungMoo/dgen1-companion/releases/download/v2.0.1"
    sha256 cellar: :any_skip_relocation, all: "09e429dac4624869d9505095f86f25a4b2e57974b8252dc6d342f1398153f506"
  end

  def install
    libexec.install "dashboard_server.py", "hud.html", "dgen1_status.py"

    (bin/"dgen1-companion").write <<~SH
      #!/bin/bash
      set -euo pipefail
      export PATH="${HOME}/.local/bin:#{HOMEBREW_PREFIX}/bin:/usr/local/bin:/Applications/Orca.app/Contents/Resources/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH}"
      export DGEN1_LAST_STATUS_PATH="${DGEN1_LAST_STATUS_PATH:-#{var}/dgen1-companion/.last_status.json}"
      PYTHON_BIN="$(command -v python3 || echo /usr/bin/python3)"
      exec "${PYTHON_BIN}" "#{libexec}/dashboard_server.py" "$@"
    SH

    (bin/"dgen1-status").write <<~SH
      #!/bin/bash
      set -euo pipefail
      export PATH="#{HOMEBREW_PREFIX}/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH}"
      export DGEN1_LAST_STATUS_PATH="${DGEN1_LAST_STATUS_PATH:-#{var}/dgen1-companion/.last_status.json}"
      PYTHON_BIN="$(command -v python3 || echo /usr/bin/python3)"
      exec "${PYTHON_BIN}" "#{libexec}/dgen1_status.py" "$@"
    SH

    chmod 0755, [bin/"dgen1-companion", bin/"dgen1-status"]
  end

  service do
    run [opt_bin/"dgen1-companion", "--host", "0.0.0.0", "--port", "8765"]
    keep_alive true
    working_dir var/"dgen1-companion"
    log_path var/"log/dgen1-companion.log"
    error_log_path var/"log/dgen1-companion.log"
  end

  def caveats
    <<~EOS
      Start the Mac HUD server in the background:
        brew services start dgen1-companion

      Or run it in the foreground:
        dgen1-companion --host 0.0.0.0 --port 8765

      Download the Android APK for dGEN1 from:
        https://github.com/KimseungMoo/dgen1-companion/releases/latest
    EOS
  end

  test do
    assert_match "Bind port", shell_output("#{bin}/dgen1-companion --help")
  end
end
