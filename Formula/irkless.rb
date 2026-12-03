class Irkless < Formula
  desc "Desktop-class GTD task manager for the terminal: a fullscreen TUI todo list, action list and project manager"
  homepage "https://www.irkless.com/family/cli/"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.1/irkless-aarch64-apple-darwin.tar.xz"
      sha256 "e3ec8cfdd249d6476d2be560cb994a9615febece247b0f58bd2074e5c451015d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.1/irkless-x86_64-apple-darwin.tar.xz"
      sha256 "1e46d10b6ecff623fe7345c928c7ed2dfd806cf63fb92662f96e8bba51a6ce41"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.1/irkless-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9a5e958e8d6d7124d9bf7f9f69de6b8cc5a0894edda2fc959e3d586e44138593"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.1/irkless-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a44b47b1f0c3b5df352aafb00896a77a1384ca685c11c48a4657d2a73ad207e"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "irkless"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
