class Peerpanel < Formula
  desc "Run a braintrust consult: one brief, several AI CLIs, named results"
  homepage "https://github.com/drewburchfield/braintrust"
  url "https://github.com/drewburchfield/braintrust/archive/refs/tags/v1.17.0.tar.gz"
  sha256 "a03b895bb584643a19acacc587a69f525b704edda1889aeae00ea1494a8c8289"
  license "MIT"

  depends_on "jq"
  depends_on "python@3.14"

  def install
    # peerpanel finds the probe script, the agy PTY helper and the grounding protocol
    # next to itself, so keep the plugin layout under libexec.
    libexec.install "bin", "scripts", "grounding-protocol.md"
    (bin/"peerpanel").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.14")}/python3.14" "#{libexec}/bin/peerpanel" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peerpanel --version")
    system bin/"peerpanel", "brief", "new", testpath/"brief"
    assert_path_exists testpath/"brief/request.md"
  end
end
