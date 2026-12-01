# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Reference implementation of the proposed XDG Default Terminal Execution spec"
HOMEPAGE="https://github.com/Vladimir-csp/xdg-terminal-exec"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/Vladimir-csp/xdg-terminal-exec.git"
else
	SRC_URI="https://github.com/Vladimir-csp/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~arm64 ~x86"
fi

LICENSE="GPL-3+"
SLOT="0"
IUSE="test"
RESTRICT="!test? ( test )"

BDEPEND="
	app-text/scdoc
	test? ( dev-util/bats )
"

src_compile() {
	emake xdg-terminal-exec.1
}

src_test() {
	emake test
}

src_install() {
	emake DESTDIR="${D}" prefix="${EPREFIX}/usr" install
	einstalldocs
}

pkg_postinst() {
	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "Your preferred terminal can be configured in xdg-terminals.list"
		elog "(see xdg-terminal-exec(1)), e.g.:"
		elog "  echo foot.desktop > ~/.config/xdg-terminals.list"
		elog "Desktop-specific lists (\${desktop}-xdg-terminals.list) are also supported."
		elog "A fallback list is shipped in ${EROOT}/usr/share/xdg-terminal-exec/."
	fi
}
