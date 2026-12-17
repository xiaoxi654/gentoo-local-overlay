# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aho-corasick@1.1.5
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	async-broadcast@0.7.2
	async-recursion@1.2.0
	async-trait@0.1.92
	autocfg@1.5.1
	base16ct@0.2.0
	base64@0.22.1
	base64ct@1.8.3
	bit-vec@0.9.1
	bitflags@2.13.2
	block-buffer@0.10.4
	bumpalo@3.20.3
	bytes@1.12.1
	cc@1.8.0
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	clap@4.6.7
	clap_builder@4.6.7
	clap_derive@4.6.7
	clap_lex@1.1.1
	colorchoice@1.0.5
	const-oid@0.9.6
	cpufeatures@0.2.17
	crc32fast@1.5.2
	crypto-bigint@0.5.5
	crypto-common@0.1.7
	der@0.7.10
	deranged@0.5.9
	digest@0.10.7
	ecdsa@0.16.9
	elliptic-curve@0.13.8
	endi@1.1.1
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	equivalent@1.0.3
	errno@0.3.14
	event-listener-strategy@0.5.4
	event-listener@5.4.2
	fastrand@2.5.0
	ff@0.13.1
	find-msvc-tools@0.1.14
	flate2@1.1.10
	futures-core@0.3.34
	futures-io@0.3.34
	futures-lite@2.6.1
	futures-task@0.3.34
	futures-util@0.3.34
	generic-array@0.14.7
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.3
	group@0.13.0
	hashbrown@0.17.1
	heck@0.5.0
	hex@0.4.3
	hmac@0.12.1
	indexmap@2.14.2
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	js-sys@0.3.106
	lazy_static@1.5.1
	libc@0.2.190
	linux-raw-sys@0.12.1
	log@0.4.34
	matchers@0.2.0
	memchr@2.8.3
	memoffset@0.9.1
	miniz_oxide@0.9.1
	mio@1.2.4
	nix@0.31.3
	nu-ansi-term@0.50.3
	num-conv@0.2.2
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	ordered-stream@0.2.0
	p256@0.13.2
	parking@2.2.1
	pem-rfc7468@0.7.0
	pin-project-lite@0.2.17
	pkcs8@0.10.2
	powerfmt@0.2.1
	primeorder@0.13.6
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	rand_core@0.6.4
	rcgen@0.14.10
	regex-automata@0.4.18
	regex-lite@0.1.9
	regex-syntax@0.8.11
	rfc6979@0.4.0
	ring@0.17.14
	rustix@1.1.5
	rustls-pki-types@1.15.1
	rustls-webpki@0.103.15
	rustls@0.23.46
	rustversion@1.0.23
	sec1@0.7.3
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	serde_repr@0.1.21
	serde_spanned@1.1.2
	sha2@0.10.9
	sharded-slab@0.1.7
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signature@2.2.0
	simd-adler32@0.3.10
	slab@0.4.12
	smallvec@1.16.3
	socket2@0.6.5
	spki@0.7.3
	strsim@0.11.1
	subtle@2.6.1
	syn@2.0.119
	syn@3.0.9
	tempfile@3.27.0
	thread_local@1.1.10
	time-core@0.1.9
	time@0.3.55
	tokio-macros@2.7.2
	tokio-rustls@0.26.6
	tokio@1.53.3
	toml@0.9.12+spec-1.1.0
	toml_datetime@0.7.5+spec-1.1.0
	toml_datetime@1.1.2+spec-1.1.0
	toml_edit@0.25.17+spec-1.1.0
	toml_parser@1.1.5+spec-1.1.0
	toml_writer@1.1.3+spec-1.1.0
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing-log@0.2.0
	tracing-subscriber@0.3.23
	tracing@0.1.44
	typenum@1.20.1
	uds_windows@1.2.1
	unicode-ident@1.0.27
	untrusted@0.9.0
	utf8parse@0.2.2
	uuid@1.26.1
	valuable@0.1.1
	version_check@0.9.5
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-macro-support@0.2.129
	wasm-bindgen-macro@0.2.129
	wasm-bindgen-shared@0.2.129
	wasm-bindgen@0.2.129
	windows-link@0.2.1
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@0.7.15
	winnow@1.0.4
	wit-bindgen@0.57.1
	yasna@0.6.0
	zbus@5.19.0
	zbus_macros@5.19.0
	zbus_names@4.3.5
	zcheapstr@1.1.0
	zeroize@1.9.1
	zmij@1.0.23
	zvariant@5.15.1
	zvariant_derive@5.15.1
	zvariant_utils@4.2.0
"

RUST_MIN_VER="1.88.0"

inherit cargo optfeature systemd udev

DESCRIPTION="AirDrop's Wi-Fi radio on Linux: AWDL daemon and CLI"
HOMEPAGE="https://github.com/t4t5/owly"
SRC_URI="
	https://github.com/t4t5/owly/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD ISC MIT Unicode-3.0
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="
	net-misc/iputils
	net-misc/networkmanager
	sys-apps/dbus
	sys-apps/iproute2
	sys-apps/util-linux
	sys-auth/polkit
	virtual/udev
"
BDEPEND="
	test? ( sys-apps/dbus )
"

QA_FLAGS_IGNORED="
	usr/bin/owly
	usr/libexec/owly/owlyd
"

src_prepare() {
	default

	sed -i \
		-e "s|^ExecStart=/usr/lib/owly/owlyd$|ExecStart=${EPREFIX}/usr/libexec/owly/owlyd|" \
		packaging/owlyd.service || die
	grep -q "^ExecStart=${EPREFIX}/usr/libexec/owly/owlyd$" packaging/owlyd.service \
		|| die "Failed to rewrite ExecStart in packaging/owlyd.service"

	sed -i \
		-e "s|^Exec=/bin/false$|Exec=${EPREFIX}/usr/libexec/owly/owlyd|" \
		packaging/io.github.t4t5.Owly.service || die
	grep -q "^Exec=${EPREFIX}/usr/libexec/owly/owlyd$" packaging/io.github.t4t5.Owly.service \
		|| die "Failed to rewrite Exec in packaging/io.github.t4t5.Owly.service"
}

src_configure() {
	cargo_src_configure --locked
}

src_compile() {
	cargo_src_compile -p owlyd -p owly-cli
}

src_test() {
	# dbus-daemon in owlyd's service tests binds a Unix socket inside TMPDIR,
	# which fails if ${T} approaches the 108-byte sun_path limit.
	local -x TMPDIR="${T}"
	if [[ ${#T} -ge 70 ]]; then
		TMPDIR="/tmp"
	fi

	cargo_src_test -p owlyd -p owly-cli
}

src_install() {
	local target_dir
	target_dir="$(cargo_target_dir)"

	dobin "${target_dir}/owly"

	exeinto /usr/libexec/owly
	doexe "${target_dir}/owlyd"

	systemd_dounit packaging/owlyd.service

	insinto /usr/lib/systemd/network
	doins packaging/10-owly-awdl0.link

	insinto /usr/lib/NetworkManager/conf.d
	doins packaging/90-owly-unmanaged.conf

	insinto /usr/share/dbus-1/system.d
	doins packaging/io.github.t4t5.Owly.conf

	insinto /usr/share/dbus-1/system-services
	doins packaging/io.github.t4t5.Owly.service

	insinto /usr/share/polkit-1/actions
	doins packaging/io.github.t4t5.Owly.policy

	local DOCS=( README.md )
	einstalldocs
}

pkg_postinst() {
	udev_reload

	optfeature "exclusive mode on Wi-Fi cards without ad-hoc mode" net-wireless/hostapd
	optfeature "waking nearby AirDrop receivers over Bluetooth when sending" net-wireless/bluez

	elog "Owly's radio daemon (owlyd) is D-Bus activated on demand via systemd."
	elog "If NetworkManager is running, reload its configuration so Owly's interfaces stay unmanaged:"
	elog "  nmcli general reload conf"
	elog "Run 'owly doctor' to check whether your Wi-Fi card is supported."
}

pkg_postrm() {
	udev_reload
}
