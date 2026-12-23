pkgname=vyse
pkgver=1.1.4
pkgrel=1
pkgdesc="VyseTV 1.1.4 built from source — movies, shows, anime, live TV, music, manga and audiobooks"
arch=('x86_64')
url="https://github.com/Aditya-233/Vyse"
license=('GPL-3.0-only')
depends=(
  'at-spi2-core' 'avahi' 'brotli' 'bzip2' 'cairo' 'dbus' 'duktape'
  'e2fsprogs' 'expat' 'fontconfig' 'freetype2' 'fribidi' 'gdk-pixbuf2'
  'glib2' 'glibc' 'gmp' 'gnutls' 'graphite' 'gtk3' 'harfbuzz'
  'hicolor-icon-theme' 'keyutils' 'krb5' 'lame' 'lcms2' 'libasyncns'
  'libcap' 'libcolord' 'libcups' 'libdatrie' 'libdeflate' 'libelf'
  'libffi' 'libgcc' 'libgcrypt' 'libgpg-error' 'libidn2' 'libjpeg-turbo'
  'libldap' 'libnghttp2' 'libogg' 'libp11-kit' 'libpipewire' 'libpng'
  'libproxy' 'libpsl' 'libpulse' 'libsecret' 'libsndfile' 'libstdc++'
  'libtasn1' 'libthai' 'libtiff' 'libunistring' 'libunwind' 'libvorbis'
  'libwebp' 'libxau' 'libxcomposite' 'libxcursor' 'libxdamage' 'libxdmcp'
  'libxfixes' 'libxi' 'libxinerama' 'libxkbcommon' 'libxrandr' 'libxrender'
  'lz4' 'mpg123' 'openssl-3' 'opus' 'pango' 'pcre2' 'pixman'
  'systemd-libs' 'util-linux-libs' 'xz' 'zlib' 'zstd'
)
provides=('vysetv')
conflicts=('vysetv' 'vysetv-bin')
options=('!strip')
source=(
  "vysetv-linux-x64.tar.gz"
  "com.vyse.vyse_tv.desktop"
  "vysetv.png"
)
sha256sums=('SKIP' 'SKIP' 'SKIP')
noextract=("vysetv-linux-x64.tar.gz")

package() {
  install -dm755 "${pkgdir}/opt/vysetv"
  tar -xzf "${srcdir}/vysetv-linux-x64.tar.gz" -C "${pkgdir}/opt/vysetv"

  chmod 755 "${pkgdir}/opt/vysetv/vyse_tv" "${pkgdir}/opt/vysetv/vysetv.sh"
  if [[ -f "${pkgdir}/opt/vysetv/lib/torrserver" ]]; then
    chmod 755 "${pkgdir}/opt/vysetv/lib/torrserver"
  fi

  install -dm755 "${pkgdir}/usr/bin"
  ln -s /opt/vysetv/vysetv.sh "${pkgdir}/usr/bin/vysetv"

  sed 's|^Exec=.*|Exec=vysetv|' "${srcdir}/com.vyse.vyse_tv.desktop" > "${srcdir}/com.vyse.vyse_tv.desktop.patched"
  install -Dm644 "${srcdir}/com.vyse.vyse_tv.desktop.patched" "${pkgdir}/usr/share/applications/com.vyse.vyse_tv.desktop"
  install -Dm644 "${srcdir}/vysetv.png" "${pkgdir}/usr/share/icons/hicolor/256x256/apps/vysetv.png"
}
