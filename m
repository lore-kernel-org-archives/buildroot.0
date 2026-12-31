Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553B2606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JnkxI9Tc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A58180BAD;
	Thu, 31 Dec 2026 13:37:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vvj8_fDqaHE4; Thu, 31 Dec 2026 13:37:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E1F9280BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724232;
	b=rewwS1MbLV8XO/HPHyefwl6MHN1bXeAtip9fLv4jhzeGRFNeXAQBw3sOkWgKmY3IKHml
	 cSZJ4goAdBytfN7qxYTjC7fe863blaTlTn7fTLPL2hNIp5dZAIUd3SsBO0jYT4bR9QOVy
	 K5BJl2Kr4uJl1lNp13T/FR7FSOSCag0pslP7N6OXPnQNhPAbpoUM1rbNLBPKKoTpc1NNy
	 exj6LFxeMB/28CzmAVTzT8uQ1Yzlz0807EFquicTNtnLIBPQujuZ5Hg5EXyvmOnKytp7f
	 Yz4o60wqEgfNM15ABh0N3DqIo3XsdPWU0aVO4dZwUp6VPoXqCtbQPVZ/o0wL8EEQBSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:Mail-Followup-To:MIME-Version:Content-Disposition:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=h+hmzQE9JEhE+SUoi6xQYLTFo9Z9QR8cLMiQLqUgUvs=;
	b=sxOYHDzC51uzzvrqrOjDXWSRMJK6hNeBI1fRUVsm1uJLJ2+bEFoe4wMp5T5wCi4mIqP/
	 eWGJAcr9JokCp9XGQmD9khpQvp8C5hEu4Id5e1vFYOVcnKYVDpLSbR0fmc/rolcphZcMd
	 A8GEz2JuCr0m1Crr9aK7xXhsBlusUKZ0KWhGMLdslVfZyttCG519SDY0AH3eohD8osLr2
	 teGso9vRLYfSt4RYT+NRTS4jYfSaMw+suq/0b1VCX58CUE7s7MOoGW/fYUWO1SP5dXTAF
	 o2m8/lh7RR/nPyGlYafcHVriUHlpSsbft0vh3YWqkOoSu1EnzJ6ooCZJZNlYGY2o9Fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798724232;
	bh=h+hmzQE9JEhE+SUoi6xQYLTFo9Z9QR8cLMiQLqUgUvs=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=JnkxI9Tc3G2wuGA/UONP1u1/9TnfUG9kGQXSy8hIe/8ovr4rBE7SQOmakpVbe7t6g
	 6iSjFD8Wq64IqaDiMapDvEpxxRGKlQ01tpctm7UlEhr+mfWAh3KFNo9n5plxbIEO4Y
	 A6KpNJH62l/OdV0ZwzRVyD53cCCNK6rvlGMOJT2KyudtQvgw4xrqs7EI+aNH3ZvDCc
	 w6EquhDGkhy56M5iIxNk0keUin8/lr7eyj8bxDqMGtskwKQirteTMsZ3SbRfnV3s/K
	 uXJaXbziFuRldR9gzyFs0/JPpVTKle8vZnEiR+TVa9ebks1uPi6KPv+nYXHtF5Kv+S
	 9+ROXY0fjl8Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1F9280BA8;
	Thu, 31 Dec 2026 13:37:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A14A33C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:37:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8517A80BA8
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:37:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWn4lOBv6cQl for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0BA3D808AD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BA3D808AD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:37:08 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id EBD0531E0F99
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 14:37:05 +0100 (CET)
Date: Thu, 31 Dec 2026 14:36:57 +0100
To: buildroot@buildroot.org
Message-ID: <azZaeTkK_SKnzeT_@waldemar-brodkorb.de>
Mail-Followup-To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH v2] package/pkcs11-provider: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An OpenSSL 3.x provider to access Hardware and Software Tokens using
the PKCS#11 Cryptographic Token Interface.

https://github.com/openssl-projects/pkcs11-provider

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---
v1->v2:
 - implement the changes requested by Yegor Yefremov
 https://lore.kernel.org/buildroot/20261230214920.2645791-1-yegorslists@googlemail.com/T/#t
   
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 ...rovider-fix-OpenSSL-provider-install.patch | 53 +++++++++++++++++++
 package/pkcs11-provider/Config.in             | 15 ++++++
 package/pkcs11-provider/pkcs11-provider.hash  |  6 +++
 package/pkcs11-provider/pkcs11-provider.mk    | 19 +++++++
 6 files changed, 95 insertions(+)
 create mode 100644 package/pkcs11-provider/0001-package-pkcs11-provider-fix-OpenSSL-provider-install.patch
 create mode 100644 package/pkcs11-provider/Config.in
 create mode 100644 package/pkcs11-provider/pkcs11-provider.hash
 create mode 100644 package/pkcs11-provider/pkcs11-provider.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index d7e3247948..a8318a47ee 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3617,6 +3617,7 @@ F:	package/perl-crypt-sysrandom/
 F:	package/perl-log-message/
 F:	package/perl-log-message-simple/
 F:	package/perl-switch/
+F:	package/pkcs11-provider/
 F:	package/ruby/
 F:	package/uclibc/
 F:	package/uclibc-ng-test/
diff --git a/package/Config.in b/package/Config.in
index 22a5e6efce..c8456e5199 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1695,6 +1695,7 @@ menu "Crypto"
 	source "package/parsec/Config.in"
 	source "package/parsec-tool/Config.in"
 	source "package/pkcs11-helper/Config.in"
+	source "package/pkcs11-provider/Config.in"
 	source "package/rhash/Config.in"
 	source "package/sigsum-c/Config.in"
 	source "package/tinydtls/Config.in"
diff --git a/package/pkcs11-provider/0001-package-pkcs11-provider-fix-OpenSSL-provider-install.patch b/package/pkcs11-provider/0001-package-pkcs11-provider-fix-OpenSSL-provider-install.patch
new file mode 100644
index 0000000000..e2e9e57f87
--- /dev/null
+++ b/package/pkcs11-provider/0001-package-pkcs11-provider-fix-OpenSSL-provider-install.patch
@@ -0,0 +1,53 @@
+From aa14490c8c1fd693a44726a77f78b45abd9512db Mon Sep 17 00:00:00 2001
+From: Waldemar Brodkorb <wbx@openadk.org>
+Date: Mon, 19 Oct 2026 13:21:41 +0200
+Subject: [PATCH] package/pkcs11-provider: fix OpenSSL provider install path
+
+When cross-compiling pkcs11-provider with Buildroot, Meson queries
+OpenSSL's libcrypto.pc file to determine the provider installation
+directory through the modulesdir variable.
+
+The pkg-config file defines modulesdir in terms of libdir, which
+in turn depends on prefix. During cross-compilation, pkgconf uses
+PKG_CONFIG_SYSROOT_DIR to prepend the target sysroot to the
+resolved absolute path. Consequently, Meson receives a host-side
+path such as:
+
+$(HOST_DIR)/$(GNU_TARGET_NAME)/sysroot/usr/lib64/ossl-modules
+
+Using this path as the shared module's install_dir causes the
+module to be installed under the host sysroot directory inside
+TARGET_DIR. Buildroot then rejects the package because it installs
+files outside the expected target filesystem layout.
+
+Just strip the sysroot prefix from the resulting path. This ensures that
+pkcs11.so is installed into the target's OpenSSL provider directory, for
+example /usr/lib64/ossl-modules, rather than a host-specific directory.
+
+Upstream: https://github.com/openssl-projects/pkcs11-provider/commit/4e0be5aa9606b5ffe1cbeaf19efb70a0b4c9a5d0
+Assisted-by: LLM
+Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
+---
+ meson.build | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/meson.build b/meson.build
+index fd14952..98cc114 100644
+--- a/meson.build
++++ b/meson.build
+@@ -50,6 +50,12 @@ if not libcrypto.found()
+   libcrypto = dependency('libcrypto3', version: '>= 3.0.7', required: true)
+ endif
+ provider_path = libcrypto.get_variable(pkgconfig: 'modulesdir')
++
++sys_root = meson.get_external_property('sys_root', '')
++if sys_root != '' and provider_path.startswith(sys_root)
++  provider_path = provider_path.replace(sys_root, '')
++endif
++
+ libssl = dependency('libssl', version: '>= 3.0.7', required: false)
+ if not libssl.found()
+   libssl = dependency('libssl3', version: '>= 3.0.7', required: true, method: 'pkg-config')
+-- 
+2.47.3
+
diff --git a/package/pkcs11-provider/Config.in b/package/pkcs11-provider/Config.in
new file mode 100644
index 0000000000..d6b2b6ca0e
--- /dev/null
+++ b/package/pkcs11-provider/Config.in
@@ -0,0 +1,15 @@
+config BR2_PACKAGE_PKCS11_PROVIDER
+	bool "pkcs11-provider"
+	depends on !BR2_STATIC_LIBS # loaded with dlopen()
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	select BR2_PACKAGE_OPENSSL
+	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL # OpenSSL 3 provider
+	help
+	  an OpenSSL 3.x provider to access Hardware and
+	  Software Tokens using the PKCS#11 Cryptographic
+	  Token Interface.
+
+	  https://github.com/openssl-projects/pkcs11-provider
+
+comment "pkcs11-provider needs a toolchain w/ dynamic library, threads"
+	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS
diff --git a/package/pkcs11-provider/pkcs11-provider.hash b/package/pkcs11-provider/pkcs11-provider.hash
new file mode 100644
index 0000000000..8003a4abd3
--- /dev/null
+++ b/package/pkcs11-provider/pkcs11-provider.hash
@@ -0,0 +1,6 @@
+# Locally calculated
+sha256  b8bbc30cfb7865603fff1dd0fb516cce90437d8ddb267e331cd89d6121960538  pkcs11-provider-1.3.0.tar.xz
+
+# Hash for license files
+sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSES/Apache-2.0.txt
+sha256  4c42a835e1a5754dc85a3ac746b482005fec41205cb8843d335d9231550eaa66  LICENSES/LicenseRef-Public-Domain-PKCS11-Headers.txt
diff --git a/package/pkcs11-provider/pkcs11-provider.mk b/package/pkcs11-provider/pkcs11-provider.mk
new file mode 100644
index 0000000000..ac2e7afaea
--- /dev/null
+++ b/package/pkcs11-provider/pkcs11-provider.mk
@@ -0,0 +1,19 @@
+################################################################################
+#
+# pkcs11-provider
+#
+################################################################################
+
+PKCS11_PROVIDER_VERSION = 1.3.0
+PKCS11_PROVIDER_SOURCE = pkcs11-provider-$(PKCS11_PROVIDER_VERSION).tar.xz
+PKCS11_PROVIDER_SITE = https://github.com/openssl-projects/pkcs11-provider/releases/download/v$(PKCS11_PROVIDER_VERSION)
+PKCS11_PROVIDER_LICENSE = Apache-2.0, Public Domain (src/pkcs11.h)
+PKCS11_PROVIDER_LICENSE_FILES = LICENSES/Apache-2.0.txt LICENSES/LicenseRef-Public-Domain-PKCS11-Headers.txt
+
+PKCS11_PROVIDER_DEPENDENCIES = openssl
+
+ifeq ($(BR2_PACKAGE_P11_KIT),y)
+PKCS11_PROVIDER_DEPENDENCIES += p11-kit
+endif
+
+$(eval $(meson-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
