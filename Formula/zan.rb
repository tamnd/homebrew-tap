class Zan < Formula
  desc "Install Lean 4, manage its versions and get Mathlib ready to use"
  homepage "https://zan.tamnd.com"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.4/zan-aarch64-apple-darwin.tar.gz"
      sha256 "646d251f6a8e89a07774547e9f39bde21f19055705a2c1099ddbf570e9f111b7"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.4/zan-x86_64-apple-darwin.tar.gz"
      sha256 "e6d062213533e7aa9424545e8fcac7c70673b27b055d65d292a314c4e6ba6eea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.4/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "302531fc6da238309420734c39bafd6f3cefeb179051c1e5e243d820c89bcb5b"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.4/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bcb1e623d961bab4a46c0039dacaabcf403e899940b0274a46b4c59c2b3bf43"
    end
  end

  conflicts_with "elan-init", because: "both install `lean` and `lake` executables"

  # zan picks its role from the name it runs under.
  PROXIES = %w[zanx lean lake leanc leanmake leanchecker lean-beam lean-beam-mcp].freeze

  def install
    bin.install "zan"
    PROXIES.each { |name| (bin/name).make_link(bin/"zan") }
    generate_completions_from_executable(bin/"zan", "generate-shell-completion")
  end

  def caveats
    <<~EOS
      To start: zan new hello
      To update zan: brew upgrade zan
    EOS
  end

  test do
    assert_match "zan #{version}", shell_output("#{bin}/zan --version")
  end
end
