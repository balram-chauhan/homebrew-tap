class Specloop < Formula
  desc "Turns requirements into tested code and keeps the two in step"
  homepage "https://github.com/balram-chauhan/specloop"
  url "https://github.com/balram-chauhan/specloop/releases/download/v0.7.0/specloop.jar"
  sha256 "4795867d364583562f6de08f7d6849f91a2edf7feee14b354b46bec9d8577906"
  license "MIT"

  depends_on "openjdk@25"

  def install
    libexec.install "specloop.jar"
    # JAVA_HOME stays as it is, because the tests of your own projects may need another Java.
    (bin/"specloop").write <<~SH
      #!/bin/bash
      exec "#{Formula["openjdk@25"].opt_bin}/java" -Dspecloop.command=specloop -jar "#{libexec}/specloop.jar" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specloop --version")
    system bin/"specloop", "ask", testpath, "What is here?", "--demo"
  end
end
