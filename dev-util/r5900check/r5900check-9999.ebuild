EAPI=7

inherit toolchain-funcs

DESCRIPTION="Tool for auditing ELF files for R5900 processor errata"
HOMEPAGE="https://github.com/frno7/r5900check"

if [[ ${PV} = *9999* ]]
then
	EGIT_REPO_URI="https://github.com/frno7/${PN}.git"
	EGIT_BRANCH=main
	inherit git-r3
	SRC_URI=""
	KEYWORDS=""
else
	SRC_URI="https://github.com/frno7/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="amd64 arm64 ppc64"
fi

LICENSE="GPL-2"
SLOT="0"
IUSE=""

RDEPEND=""
DEPEND=""
BDEPEND=""

src_install() {
	dobin tool/r5900check
}
