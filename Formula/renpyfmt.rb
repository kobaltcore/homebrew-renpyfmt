class Renpyfmt < Formula
  desc "An opinionated source code formatter for Ren'Py script."
  homepage "https://github.com/kobaltcore/renpyfmt"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.0/renpyfmt-aarch64-apple-darwin.tar.xz"
      sha256 "3f391cbcab5adf2712e3588fd1067f99fc7d54298a5883c10aa1debbe816577f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.0/renpyfmt-x86_64-apple-darwin.tar.xz"
      sha256 "16440adc70f6af8f8644be6725cee710db0f58bcc3b7627e1e7b9e5fdba29c35"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.0/renpyfmt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "171db9fe147595698dd790dfdc9d8b389e9bf297855537c533dced11a03c2544"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.0/renpyfmt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0e76731c7887b24254952bc13b3dfed2445954e6ee0d2024c4eae71446bd0943"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
    bin.install "renpyfmt" if OS.mac? && Hardware::CPU.arm?
    bin.install "renpyfmt" if OS.mac? && Hardware::CPU.intel?
    bin.install "renpyfmt" if OS.linux? && Hardware::CPU.arm?
    bin.install "renpyfmt" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
