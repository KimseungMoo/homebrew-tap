class HandnoteSheet < Formula
  desc "Local PWA that turns messy handwriting and notes into visual summary sheets"
  homepage "https://github.com/KimseungMoo/handnote-sheet"
  url "https://github.com/KimseungMoo/handnote-sheet/releases/download/v0.1.0/handnote-sheet-0.1.0-dist.tar.gz"
  sha256 "018e52a3fe057a646a8c618ffa09a0ac8359d2a49092f488278513f8fb59ff56"

  def install
    libexec.install "local_server.py", "site"

    (bin/"handnote-sheet").write <<~SH
      #!/bin/bash
      set -euo pipefail
      export PATH="${HOME}/.local/bin:${HOME}/.npm-global/bin:#{HOMEBREW_PREFIX}/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH}"
      if [[ "${1:-}" == "open" ]]; then
        shift
        PORT="18765"
        if [[ "${1:-}" == "--port" && -n "${2:-}" ]]; then
          PORT="$2"
        fi
        exec open "http://127.0.0.1:${PORT}/"
      fi
      PYTHON_BIN="$(command -v python3 || echo /usr/bin/python3)"
      exec "${PYTHON_BIN}" "#{libexec}/local_server.py" --directory "#{libexec}/site" "$@"
    SH

    chmod 0755, bin/"handnote-sheet"
  end

  service do
    run [opt_bin/"handnote-sheet", "--port", "18765"]
    keep_alive true
    log_path var/"log/handnote-sheet.log"
    error_log_path var/"log/handnote-sheet.log"
  end

  def caveats
    <<~EOS
      Start handnote-sheet in the background (auto-starts at login):
        brew services start handnote-sheet

      Open in your browser:
        handnote-sheet open
        # or visit http://127.0.0.1:18765/

      Only loopback and verified Tailscale interfaces are allowed (LAN is blocked).
    EOS
  end

  test do
    assert_match "Serve static site", shell_output("#{bin}/handnote-sheet --help")
  end
end
