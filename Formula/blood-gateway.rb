class BloodGateway < Formula
  desc "Drop-in AI agent MCP guardrail gateway backed by 9 Blood 0.0.25 WASM engines"
  homepage "https://github.com/lestercrafton/blood-gateway"
  url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.3.0/lestercrafton-blood-gateway-0.3.0.tgz"
  sha256 "17f35fc79b15f573d99f76b76d777aebb12f99e545cad420abcbbc16b2a4aa7d"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "node"

  resource "wasm" do
    url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.3.0/blood-gateway-wasm-v0.3.0.tar.gz"
    sha256 "8a119a1365351254d125611410b05b50a743d90e1dd74d43916277e909f16940"
  end

  def install
    libexec.install Dir["*"]
    resource("wasm").stage do
      (libexec/"dist/wasm").install Dir["*"]
    end
    (bin/"blood-gateway").write <<~EOS
      #!/bin/sh
      export BLOOD_GATEWAY_WASM_DIR="#{libexec}/dist/wasm"
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/blood-gateway.mjs" ""
    EOS
    chmod 0755, bin/"blood-gateway"
  end

  test do
    assert_match "blood-gateway 0.3.0", shell_output("#{bin}/blood-gateway --version")
    output = shell_output("#{bin}/blood-gateway doctor")
    assert_match '"ok": true', output
  end
end
