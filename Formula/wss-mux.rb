class WssMux < Formula
  desc "WebSocket multiplexer for server-driven event fanout"
  homepage "https://github.com/alternet-dev/wss-mux"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/alternet-dev/wss-mux.git", tag: "v0.7.0", revision: "a98fa58f6a0480cf9730be1fe38a770d1fb56621"
    depends_on arch: :arm64
    depends_on "rust" => :build
  end

  on_linux do
    on_intel do
      url "https://github.com/alternet-dev/wss-mux/releases/download/v0.7.0/wss-mux-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96a3148b74b3125824e088238d9af75d9c855a61af122688d676d468704a2aba"
    end
    on_arm do
      url "https://github.com/alternet-dev/wss-mux/releases/download/v0.7.0/wss-mux-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0f7b79ac9a8cb4f34a17a3e78240e42f0aa9f9d4a9b5709c9e215df0dabc8d6"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args, "--bin", "wss-mux"
    else
      bin.install "wss-mux"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wss-mux --version")
  end
end
