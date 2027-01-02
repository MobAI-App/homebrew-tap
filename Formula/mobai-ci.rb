# Formula for mobai-ci: run MobAI mobile UI tests (.mob, .mobflow and Maestro
# flows) on local simulators, emulators and devices, in CI or on a laptop.
#
# Releases ship prebuilt tarballs (the binary plus LICENSE-BINARY.md) and a
# `checksums.txt`, uploaded by `make mobai-ci-publish` in the mobai repo. After
# each release, bump the four release URLs (sed -i "" s/0.10.2/<new>/g) and
# paste the sha256s from:
#   curl -sL https://github.com/MobAI-App/mobai-ci/releases/download/v<version>/checksums.txt
class MobaiCi < Formula
  desc "Run MobAI mobile UI tests on simulators, emulators and devices"
  homepage "https://github.com/MobAI-App/mobai-ci"
  version "0.23.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.23.0/mobai-ci_0.23.0_darwin_arm64.tar.gz"
      sha256 "d52ec8dbc2e32a538c8121272a569aa928cf4626a23383faf9819ea84843407a"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.23.0/mobai-ci_0.23.0_darwin_amd64.tar.gz"
      sha256 "786433bc832c5000a5f30fe29f66b2f1532883dde2d1ecf757f3570c04944665"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.23.0/mobai-ci_0.23.0_linux_arm64.tar.gz"
      sha256 "69b83ca2f31fc8dc36e7850a4c34a38eedd04e4ae48fecfadf00e0c0707d9486"
    end
    on_intel do
      url "https://github.com/MobAI-App/mobai-ci/releases/download/v0.23.0/mobai-ci_0.23.0_linux_amd64.tar.gz"
      sha256 "dce57dbc04dae51bc01e4a6cac35e2840a17fbde918ef230090e06c08c5ac426"
    end
  end

  def install
    bin.install "mobai-ci"
    prefix.install "LICENSE-BINARY.md"
  end

  def caveats
    <<~EOS
      Run a folder of tests on the only connected device or booted simulator:
        mobai-ci test ./flows

      iOS simulators need Xcode; Android needs adb and an emulator or device.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobai-ci --version")
  end
end
