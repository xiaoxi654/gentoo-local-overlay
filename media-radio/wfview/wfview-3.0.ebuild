# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit qmake-utils xdg

DESCRIPTION="Control and monitor modern Icom, Kenwood and Yaesu transceivers"
HOMEPAGE="
	https://wfview.org/
	https://github.com/wf-group/wfview
"
SRC_URI="https://github.com/wf-group/wfview/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/wfview-${PV}"

# NOTE: the upstream tarball embeds resources/fonts/frequency.ttf, a proprietary
# AGFA/Linotype "Univers Condensed" font (Copyright 1992 Miles Inc., all
# rights reserved) that is compiled into the installed binary.  It is not
# covered by the licenses below; do not redistribute binaries built from this
# package until upstream clarifies the font licensing.
LICENSE="BSD GPL-2+ GPL-3+ LGPL-2.1+ MIT OFL-1.1 public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-libs/hidapi
	dev-qt/qtbase:6[gui,network,xml]
	dev-qt/qtdeclarative:6
	dev-qt/qtmultimedia:6
	dev-qt/qtserialport:6
	dev-qt/qtwebsockets:6
	media-libs/libpulse
	media-libs/opus
	media-libs/portaudio[alsa]
	media-libs/rtaudio:=[alsa]
	virtual/libudev:=
"
DEPEND="
	${RDEPEND}
	dev-cpp/eigen:=
"
BDEPEND="dev-qt/qtbase:6"

PATCHES=(
	"${FILESDIR}/${P}-gitshort.patch"
)

src_prepare() {
	default

	# Avoid pre-stripping so Portage can manage stripping and debug symbols.
	sed -i '/linux:QMAKE_LFLAGS += -O2 -s/d' wfview.pro || die
}

src_configure() {
	eqmake6 wfview.pro \
		"PREFIX=${EPREFIX}/usr" \
		"WFVIEW_TAG_OVERRIDE=v${PV}"
}

src_install() {
	emake INSTALL_ROOT="${D}" install
	dodoc LICENSE README.md
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "Serial-port access for non-root users requires membership in the"
	elog "'dialout' group, for example:"
	elog "    usermod -aG dialout <user>"
}
