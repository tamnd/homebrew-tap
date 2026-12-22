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
      url "https://github.com/tamnd/zan/releases/download/v0.0.3/zan-aarch64-apple-darwin.tar.gz"
      sha256 "c95fa080ce4678a139293e63e93be2eeba04c3992b17c7e988a6baec8f1bf1c9"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.3/zan-x86_64-apple-darwin.tar.gz"
      version "0.0.3"
      sha256 "42f0a60fe5c11f586563fbd787e3ab922529cdb498be4b3df9edf85d916847df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.3/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8d8d583276b6253138b70c127c83f16e29ef3c836504309012b7b2e7e474d5d"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.3/zan-x86_64-unknown-linux-musl.tar.gz"
      version "0.0.3"
      sha256 "b9bb7fdc4d2058bc60706521e6be57cc05f4ea41b594d45ed8eb4026aa6966aa"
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
