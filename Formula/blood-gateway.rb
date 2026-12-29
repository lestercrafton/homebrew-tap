class BloodGateway < Formula
  desc "Drop-in AI agent MCP guardrail gateway backed by 8 Blood 0.0.25 WASM engines"
  homepage "https://github.com/lestercrafton/blood-gateway"
  url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.1.0/lestercrafton-blood-gateway-0.1.0.tgz"
  sha256 "1517247461bd4bc930f434ff15ec55e5af13b24ae573fc842191855657658f49"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "node"

  resource "wasm" do
    url "https://github.com/lestercrafton/blood-gateway/releases/download/v0.1.0/blood-gateway-wasm-v0.1.0.tar.gz"
    sha256 "dd944a0d88a0374a580de2f22cac41d15cb60b9745cbe17ab75b2ec6b4e73dc8"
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
    assert_match "blood-gateway 0.1.0", shell_output("#{bin}/blood-gateway --version")
    output = shell_output("#{bin}/blood-gateway doctor")
    assert_match '"ok": true', output
  end
end
