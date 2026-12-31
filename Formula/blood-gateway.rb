class BloodGateway < Formula
  desc "Drop-in AI agent MCP guardrail gateway backed by 9 Blood 0.0.25 WASM engines"
  homepage "https://github.com/lestercrafton/blood-gateway"
  url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.2.0/lestercrafton-blood-gateway-0.2.0.tgz"
  sha256 "e42db4bf09aaa12dca0855d4a88ead24471b3cd0864f8d349a6b87861d48a2d0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "node"

  resource "wasm" do
    url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.2.0/blood-gateway-wasm-v0.2.0.tar.gz"
    sha256 "46d146d3828695a8c41e18d64315ea2af522fa2ba079a34308e22906c84f3506"
  end

  def install
    libexec.install Dir["*"]
    resource("wasm").stage do
      (libexec/"dist/wasm").install Dir["*"]
    end
    (bin/"blood-gateway").write <<~EOS
      #!/bin/sh
      export BLOOD_GATEWAY_WASM_DIR="#{libexec}/dist/wasm"
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/blood-gateway.mjs" "$@"
    EOS
    chmod 0755, bin/"blood-gateway"
  end

  test do
    assert_match "blood-gateway 0.2.0", shell_output("#{bin}/blood-gateway --version")
    output = shell_output("#{bin}/blood-gateway doctor")
    assert_match '"ok": true', output
  end
end
