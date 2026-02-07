EAPI=8

inherit multilib toolchain-funcs

DESCRIPTION="CTI Fastboot"
HOMEPAGE="https://github.com/cti-devel/fastboot"
SRC_URI="https://github.com/cti-devel/fastboot/releases/download/${PV}/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"
IUSE="build-efi"

DEPEND="build-efi? ( sys-boot/gnu-efi )"
RDEPEND=""

src_compile() {
	local build_efi=0
	use build-efi && build_efi=1

	emake \
		CC="$(tc-getCC)" \
		DESTDIR="${D}" \
		PREFIX="/usr" \
		LIBDIR="/usr/$(get_libdir)" \
		BUILD_EFI=${build_efi}
}

src_install() {
	local build_efi=0
	use build-efi && build_efi=1

	emake \
		CC="$(tc-getCC)" \
		DESTDIR="${D}" \
		PREFIX="/usr" \
		LIBDIR="/usr/$(get_libdir)" \
		BUILD_EFI=${build_efi} \
		install

	dodoc CHANGELOG.md README.md
}
