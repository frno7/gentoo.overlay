EAPI=8

inherit toolchain-funcs shell-completion

DESCRIPTION="Git-based decentralized issue management"
HOMEPAGE="https://github.com/dspinellis/git-issue"

if [[ ${PV} = *9999* ]]
then
	EGIT_REPO_URI="https://github.com/dspinellis/git-issue.git"
	inherit git-r3
	SRC_URI=""
	KEYWORDS=""
else
	SRC_URI="https://github.com/dspinellis/git-issue/archive/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="amd64 arm64 ppc64"
fi

LICENSE="GPL-3"
SLOT="0"

RDEPEND="
	app-misc/jq
	dev-vcs/git
	net-misc/curl
"
DEPEND=""
BDEPEND=""

src_compile() {
	sed "s|/usr/local|${ED}/usr|g" git-issue.sh       |
	sed "/^LIB_PATH=/s|=.*$|=${EPREFIX}/usr/libexec|" |
	sed "s/ -help / --help /" >git-issue
}

src_install() {
	dobin git-issue

	doman git-issue.1

	newbashcomp gi-completion.sh git-issue

	insinto /usr/libexec/git-issue
	doins lib/git-issue/import-export.sh
}
