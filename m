Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FFE606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WW3+RJ7d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CGNvjapn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A50EF80D1E;
	Sun, 13 Dec 2026 22:03:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bNTHQmwz6gb3; Sun, 13 Dec 2026 22:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CCEE80E64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199397;
	b=jqp8JKsdorBwuwOgs5AAm3DhDFpkP93xI0j5vJFOljIAipv028VvuarT3LrWylkwlcJb
	 H08AvbhuO5vz6eFFcHzXDxCHFGi7voI+o+k3xI035OSAE9Llj1FasLsoIUcqvxYP025Ok
	 tcLNvpkuIzqr6DlTZNgCwHeY1jv5uoU0vYr0QjK2AA9tIN3zGOEtxSD8b2/FueDZTfYCB
	 +pYCSJ0K6d6eo9yiBs6yMXs7wWEe3ky5CAo7N412K9+JzP4AL8mMM1dD50wOUE53bikIU
	 8j6+7ryyGLjPCCVpA6btY6H4UckdKkIFhQy20gsq45c8RcYZM+OM/njxO4ESS5etGgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=glt4pF6B3pfH8ObuYEHj71hCPNRsqaFfwM8rBh6AfIw=;
	b=qN+aeV/bGoKMiYa6Yd+zFcu0ajdvw22z2VDsx/F+nxIeEDEq3I6gd5OrmeomKWau9Aid
	 0vDWI91FMc1UhWN297BUtDIZ42BwTWz2dLnzDr3KGFg2pwjMMnSwJCVOykX+msyiy2o2c
	 jkrS05TbKvLda+5sfbsBnBx3jAigNc2nnVlDPanse24HmoQB/Vj7/tWeAAtI/r59CRTcp
	 TJmfzihdbEXS5gp+vneZJmKK0xq/MWWgr6TpOQ75ed8bnvmb542LK94JbFQBlQGhgBivn
	 Z1+ZKjJmqIKuqKpm+zaw8Gt4eWfPZFCAXva27LzXjwTCUo+f/QvLTmXMj7n+N+WTNgA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CGNvjapn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199397;
	bh=glt4pF6B3pfH8ObuYEHj71hCPNRsqaFfwM8rBh6AfIw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WW3+RJ7dmX0GXZN8C/Fc0zFeFB67iS7HTihD4YT6alOKkh00eGn+7tahNsFqBJWGU
	 W5W03+lW/NKyblEukGRL8krn6NTN2Q8Hl9s3Z1DvCkGQGSXd3uWiYvd0VZNbn0hwtC
	 /96Ko1E/y1YkSr3kIqNnA5RgkHYV7451IBAyEnCibXNflmV+kBp0C1Zhvo6s09r1NQ
	 3t+0VgSvyxHNUaq+4rH8yxh08U156e3YDXTF/MFYcvmkRDBdsWTMLroQI3Gw5pRQij
	 fgQwZ62CejpD1JSM4qdQZ+IrjWkiwhiEWM4FWapIpU5hjubFLmSmtZbZ/bw6AdMWed
	 42ILxlKWURtxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CCEE80E64;
	Sun, 13 Dec 2026 22:03:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C6518F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4DF7980C5C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6o0bxqXciJNC for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABDB180C8E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=CGNvjapn
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABDB180C8E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id creuxqTegyeI3creuxOxc1; Sun, 13 Dec 2026 23:03:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199388; bh=MWET1qRBPhOe5L36dj/iQlJOjXNsL3WntaSsakRac14=;
 h=From:To:Subject:Date:MIME-Version;
 b=CGNvjapngvFBie7ckNGhNhX32U9XbAtWSBDUYtRvEz0sBHsMZI0XhWYhX4FpVsy0S
 bR0qjVI64ybZccreGGxOAaBsdlM8kXmsT+IuqthZol96zhzKNQt4vfeD1lTBQxgruZ
 6i49He5VIq2PtbtL2i9KczoowMZKGy5XhInpDalHcD897bM1/L463A/M4+wO+06Uxd
 RWW7eoErKn5UCL/w6FUALQr6VJrYypRhfgE7KcHgt3Fp3fItGnov9SyMuOpDdmGQnR
 yv32wlvX1k6DH5YgPzoAxCUXW82lwJZJ5jwT944Nf/b+Hbs4Qbb4p4mta/mJBOOoMC
 7m/+dCAoWcd/w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jim Reinhart <jimr@tekvox.com>, James Autry <jautry@tekvox.com>,
 Matthew Maron <matthewm@tekvox.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:04 +0100
Message-ID: <e4555a9e38aff81ca09954ced3b90bbb59a3474d.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBYbf9OCcEB8CYnRFoz4u4EDnlTw0mEXyjusq+XlaceIqdIjmk2QMWYoHqWsfwh/NgfIRBn5rr+lMMvrkknOLFqizILNPFsj244U94I+BqqmzA4itBNY
 xAU82mm788woX7Zo5MZ4KEn4UsM+h4tOSZxo2NkNefNVPk/hwGykUPap0QNxcjjT2acm7GkvCvJ1KgsV7vkGZ7mpuqCNyVTHUlIAPh9P7vMZTuwpeNlulCNq
 /fEZ8KH/FgQk63+W2b8nmNo6qgveX6yznWhpzSnEVfNHB0sBWKNWyYG8f6avofGwVZGECFVtc9to+8uZMQL7ymx4NMOve9Yu+Pi/c511xSouSxphN2wUAihU
 KmtIcIWzhGHIwSVnaq9Y3BhIeTxB50fKuTbgJFrPXb8ttNENEheGg2w8xW9agieQrKHvJVI+xvfKwynxn4C1MSpMApnb+KP9GEPqDK4Gb/4Bwc3B/hNHBGAt
 O+Q02Gh/SZNIhlmC
Subject: [Buildroot] [PATCH v7 01/17] package/dotnet/dotnet-runtime-bin: new
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the pre-built .NET runtime provided by Microsoft, to execute .NET
applications. The tarballs for aarch64, arm (ARMv7-A, hard-float, at
least VFPv3-D16) and x86_64 are available for both glibc and musl.

Only .NET 11 is supported: it is supported until November 2028, like
the 10.0.x LTS version, and the applications built for older versions
run on it with the Major roll forward policy, as the help text tells.

Also add a dotnet-runtime virtual package, so that a variant built from
source can be added later, like for rust and go. dotnet-runtime-bin is
its only provider for now, so there is no variant choice yet. The
architecture dependencies and the options are in the dotnet-runtime
package, so that they are shared by all the variants.

The packages are in the package/dotnet/ directory, like for go and qt6.
dotnet.mk has what they share: the version, the download site and the
.NET runtime identifier (RID) of the target.

The runtime is installed in /usr/share/dotnet, which is its default
location, so neither /etc/dotnet/install_location nor environment
variables are needed. A /usr/bin/dotnet symlink puts the dotnet host in
the PATH. The runtime loads its native libraries from its own
directory, so LD_LIBRARY_PATH isn't needed either.

The runtime only links against the libraries of the toolchain. ICU,
OpenSSL and libkrb5 are loaded at runtime only when an application needs
them, so they are installed with the ICU, OpenSSL and Kerberos options
of the dotnet-runtime package. They are enabled by default, so that
applications work out of the box (without ICU, they even fail to start
unless they use the invariant globalization mode), and can be disabled
when they are not needed.

Some files of the runtime are not installed, and their list is in the
dotnet-runtime package, to be shared by all the variants:
- libcoreclrtraceptprovider.so, only used for LTTng tracing, so that
  lttng-libust is not needed
- createdump, libmscordaccore.so and libmscordbi.so, only used to write
  core dumps and to debug the applications, unless
  BR2_ENABLE_RUNTIME_DEBUG is set

Cc: Jim Reinhart <jimr@tekvox.com>
Cc: James Autry <jautry@tekvox.com>
Cc: Matthew Maron <matthewm@tekvox.com>
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
Changes v6 -> v7:
- bump to 11.0.1: ThirdPartyNotices.txt has a new notice for
  ICU in 11.0.1

Changes v5 -> v6:
- move the packages to the package/dotnet/ directory, with the version,
  the download site and the RID of the target in dotnet.mk
- add the CPE ID
- only install createdump, libmscordaccore.so and libmscordbi.so with
  BR2_ENABLE_RUNTIME_DEBUG
- download to the dotnet-runtime directory, that will be shared with
  the variant built from source, which uses the same tarballs

Changes v4 -> v5:
- only support 11.0.x, and drop the version choice: 8.0.x is end of
  life since November 2026 (zlib is not needed anymore), and 10.0.x
  is supported until the same date as 11.0.x
- document the Major roll forward policy for the applications built
  for older versions

Changes v3 -> v4 (addressing Arnout's review):
- rename to dotnet-runtime-bin and add the dotnet-runtime virtual
  package, without a variant choice since dotnet-runtime-bin is its
  only provider
- add a choice between the 11.0.x (STS), 10.0.x and 8.0.x (LTS)
  versions, in the dotnet-runtime package, bump to the latest releases
  and use the sha512 hashes published by Microsoft, drop 6.0.x
- depend on !BR2_TOOLCHAIN_USES_UCLIBC, drop the redundant threads
  dependency, fix the comment and add "dynamic library" to it
- drop all selects but zlib (BR2_PACKAGE_ZLIB +
  BR2_PACKAGE_ZLIB_FORCE_LIBZLIB, only for 8.0)
- add ICU, OpenSSL and Kerberos options to the dotnet-runtime package,
  enabled by default, to install the libraries loaded at runtime
- require ARMv7-A and at least a VFPv3-D16 FPU on ARM
- use the upstream homepage in the help text
- add ThirdPartyNotices.txt to the license files and the licenses
- simplify the tarball name with _LIBC and _ARCH variables, drop
  AZURE_FEED and the copy-paste leftover, use the new download host
- drop /etc/dotnet/install_location and the profile.d script, add a
  /usr/bin/dotnet symlink instead
- only install dotnet, host and shared (not the .stamp files)

Changes v2 -> v3:
- drop the DOTNET_RUNTIME_PREBUILT_IDENTIFIER check, that breaks the
  whole Buildroot build when the architecture is supported but the
  package is not selected (a testing leftover)

Changes v1 -> v2:
- add depends on BR2_INSTALL_LIBSTDCPP and drop the select of
  BR2_PACKAGE_LTTNG_LIBUST
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/dotnet/Config.in                      |  1 +
 .../dotnet-runtime-bin.hash                   | 10 ++
 .../dotnet-runtime-bin/dotnet-runtime-bin.mk  | 29 ++++++
 package/dotnet/dotnet-runtime/Config.in       | 98 +++++++++++++++++++
 .../dotnet/dotnet-runtime/dotnet-runtime.mk   | 24 +++++
 package/dotnet/dotnet.mk                      | 29 ++++++
 8 files changed, 193 insertions(+)
 create mode 100644 package/dotnet/Config.in
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash
 create mode 100644 package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk
 create mode 100644 package/dotnet/dotnet-runtime/Config.in
 create mode 100644 package/dotnet/dotnet-runtime/dotnet-runtime.mk
 create mode 100644 package/dotnet/dotnet.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 9f7ebb8496..a498bf5ab7 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1344,6 +1344,7 @@ F:	package/bind/
 F:	package/binutils/
 F:	package/cryptsetup/
 F:	package/dash/
+F:	package/dotnet/
 F:	package/erlang-jiffy/
 F:	package/esp-hosted/
 F:	package/gcc/
diff --git a/package/Config.in b/package/Config.in
index 31f7688123..7492d62d15 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -666,6 +666,7 @@ endmenu
 menu "Interpreter languages and scripting"
 	source "package/4th/Config.in"
 	source "package/chicken/Config.in"
+	source "package/dotnet/Config.in"
 	source "package/duktape/Config.in"
 	source "package/enscript/Config.in"
 	source "package/erlang/Config.in"
diff --git a/package/dotnet/Config.in b/package/dotnet/Config.in
new file mode 100644
index 0000000000..5b3e609d43
--- /dev/null
+++ b/package/dotnet/Config.in
@@ -0,0 +1 @@
+source "package/dotnet/dotnet-runtime/Config.in"
diff --git a/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash b/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash
new file mode 100644
index 0000000000..3718068e48
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.hash
@@ -0,0 +1,10 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  d918ed6e891c1d8fae3c433409ae2136e40451387057fa96cf725b77c13bc45d54b4f3bff1243ab0c6f8d6afb4148ee2e12bc5dac24ce904f0ae71e1b468f247  dotnet-runtime-11.0.1-linux-arm.tar.gz
+sha512  a5fb1ed3d8410f58e1bc7612920db4c26be799e3908283a71218a17d782de1652d6f55da2e416208618e5f560126e8edf4b22980875226c46df51b2a164d6d95  dotnet-runtime-11.0.1-linux-arm64.tar.gz
+sha512  a8ad5880dc0c11d23f84301195d7763affa8b4804b965eb574d9b0669dc365303d55ec4f54f5953132bc10c3a3c11aa76a83b17eb2636b743c62d73713729b05  dotnet-runtime-11.0.1-linux-musl-arm.tar.gz
+sha512  6392094bbee8308401cfd523a50ebb90e6dc1729ad1e58ae30a98f10d726a12cc62b9fe8750805b187b4aa005d2c4cb48270b28a2e0220c3a19cbcf34a6f6721  dotnet-runtime-11.0.1-linux-musl-arm64.tar.gz
+sha512  76191dd2197ed57cb2370f6a4771e4df071057c7e99aba6266419a1aaf7ea6643393458d116cc7a8d27ea2f2995432d35ade05d73abd1b4fbae3994d284c6920  dotnet-runtime-11.0.1-linux-musl-x64.tar.gz
+sha512  9fab9a585caf3b67338603403e9ba766fa886da51b1bf6ddb73fab1a4d435defbee99f760405fc93f6c8f824a91c9e0f2d51d8c965db032eb3779e7923c5ae7d  dotnet-runtime-11.0.1-linux-x64.tar.gz
+# Locally computed
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  837cceee3c6c32726edbc08ae9f07c45be7d50191e318b7e2f9a2ec103723c29  ThirdPartyNotices.txt
diff --git a/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk b/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk
new file mode 100644
index 0000000000..2ec5fde7ba
--- /dev/null
+++ b/package/dotnet/dotnet-runtime-bin/dotnet-runtime-bin.mk
@@ -0,0 +1,29 @@
+################################################################################
+#
+# dotnet-runtime-bin
+#
+################################################################################
+
+DOTNET_RUNTIME_BIN_VERSION = $(DOTNET_VERSION)
+DOTNET_RUNTIME_BIN_SITE = $(DOTNET_SITE)/Runtime/$(DOTNET_RUNTIME_BIN_VERSION)
+DOTNET_RUNTIME_BIN_SOURCE = dotnet-runtime-$(DOTNET_RUNTIME_BIN_VERSION)-$(DOTNET_RID).tar.gz
+DOTNET_RUNTIME_BIN_DL_SUBDIR = dotnet-runtime
+DOTNET_RUNTIME_BIN_STRIP_COMPONENTS = 0
+DOTNET_RUNTIME_BIN_LICENSE = MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, \
+	Zlib, CC0-1.0, Unicode-DFS-2016, Public Domain
+DOTNET_RUNTIME_BIN_LICENSE_FILES = LICENSE.txt ThirdPartyNotices.txt
+DOTNET_RUNTIME_BIN_CPE_ID_VENDOR = microsoft
+DOTNET_RUNTIME_BIN_CPE_ID_PRODUCT = .net
+DOTNET_RUNTIME_BIN_PROVIDES = dotnet-runtime
+
+# /usr/share/dotnet is the default install location, where both the
+# dotnet host and the application hosts find the runtime. The runtime
+# loads its native libraries from its own directory.
+define DOTNET_RUNTIME_BIN_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/usr/share/dotnet $(TARGET_DIR)/usr/bin
+	cp -a $(@D)/dotnet $(@D)/host $(@D)/shared $(TARGET_DIR)/usr/share/dotnet/
+	rm -f $(addprefix $(TARGET_DIR)/usr/share/dotnet/shared/Microsoft.NETCore.App/$(DOTNET_RUNTIME_BIN_VERSION)/,$(DOTNET_RUNTIME_REMOVED_FILES))
+	ln -sf ../share/dotnet/dotnet $(TARGET_DIR)/usr/bin/dotnet
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/dotnet-runtime/Config.in b/package/dotnet/dotnet-runtime/Config.in
new file mode 100644
index 0000000000..c79c47f5c4
--- /dev/null
+++ b/package/dotnet/dotnet-runtime/Config.in
@@ -0,0 +1,98 @@
+config BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	bool
+	default y if BR2_aarch64
+	# The official ARM binaries are built for ARMv7-A with the
+	# hard-float ABI. The CoreCLR JIT also needs at least a VFPv3-D16
+	# FPU.
+	default y if BR2_arm && BR2_ARM_EABIHF && \
+		(BR2_ARM_CPU_ARMV7A || BR2_ARM_CPU_ARMV8A) && \
+		(BR2_ARM_FPU_VFPV3 || BR2_ARM_FPU_VFPV3D16 || \
+		BR2_ARM_FPU_VFPV4 || BR2_ARM_FPU_VFPV4D16 || \
+		BR2_ARM_FPU_NEON || BR2_ARM_FPU_NEON_VFPV4 || \
+		BR2_ARM_FPU_FP_ARMV8 || BR2_ARM_FPU_NEON_FP_ARMV8)
+	default y if BR2_x86_64
+	depends on BR2_USE_MMU # fork()
+
+config BR2_PACKAGE_DOTNET_RUNTIME
+	bool "dotnet-runtime"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	depends on !BR2_TOOLCHAIN_USES_UCLIBC
+	depends on BR2_INSTALL_LIBSTDCPP
+	depends on !BR2_STATIC_LIBS
+	help
+	  The .NET runtime, needed to execute .NET applications.
+
+	  Applications built for an older .NET version (for example
+	  net10.0) only run on this runtime with the Major roll forward
+	  policy: RollForward set to Major in their project, or
+	  DOTNET_ROLL_FORWARD=Major in their environment.
+
+	  ICU, OpenSSL and libkrb5 are loaded by the runtime only when
+	  an application needs them. Use the options below to install
+	  the ones needed by your applications.
+
+	  https://docs.microsoft.com/dotnet/core/
+
+if BR2_PACKAGE_DOTNET_RUNTIME
+
+# The pre-built runtime provided by Microsoft is the only provider
+config BR2_PACKAGE_DOTNET_RUNTIME_BIN
+	bool
+	default y
+	select BR2_PACKAGE_HAS_DOTNET_RUNTIME
+
+config BR2_PACKAGE_DOTNET_RUNTIME_ICU
+	bool "ICU support"
+	default y
+	depends on BR2_USE_WCHAR # icu
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # icu
+	depends on BR2_HOST_GCC_AT_LEAST_7 # icu
+	depends on BR2_TOOLCHAIN_HAS_THREADS # icu
+	select BR2_PACKAGE_ICU
+	help
+	  Install ICU, needed by the globalization features (cultures,
+	  string comparison and casing, time zones, ...).
+
+	  Without ICU, applications fail to start, unless they are
+	  built with InvariantGlobalization set to true, or run with
+	  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1.
+
+comment "ICU support needs a toolchain w/ wchar, threads, gcc >= 7, host gcc >= 7"
+	depends on !BR2_USE_WCHAR || !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || !BR2_HOST_GCC_AT_LEAST_7
+
+config BR2_PACKAGE_DOTNET_RUNTIME_OPENSSL
+	bool "OpenSSL support"
+	default y
+	select BR2_PACKAGE_OPENSSL
+	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL
+	help
+	  Install OpenSSL, needed by the cryptography and TLS features
+	  (System.Security.Cryptography, SslStream, HTTPS with
+	  HttpClient, ...).
+
+config BR2_PACKAGE_DOTNET_RUNTIME_KRB5
+	bool "Kerberos support"
+	default y
+	select BR2_PACKAGE_LIBKRB5
+	help
+	  Install the MIT Kerberos GSSAPI library (libgssapi_krb5),
+	  needed by the Kerberos (Negotiate) authentication
+	  (NegotiateStream, HttpClient with default credentials, ...).
+
+	  NTLM authentication also needs the gss-ntlmssp plugin, which
+	  is not available in Buildroot.
+
+config BR2_PACKAGE_HAS_DOTNET_RUNTIME
+	bool
+
+config BR2_PACKAGE_PROVIDES_DOTNET_RUNTIME
+	string
+	default "dotnet-runtime-bin" if BR2_PACKAGE_DOTNET_RUNTIME_BIN
+
+endif
+
+comment "dotnet-runtime needs a glibc or musl toolchain w/ C++, dynamic library"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_USES_UCLIBC || !BR2_INSTALL_LIBSTDCPP || \
+		BR2_STATIC_LIBS
diff --git a/package/dotnet/dotnet-runtime/dotnet-runtime.mk b/package/dotnet/dotnet-runtime/dotnet-runtime.mk
new file mode 100644
index 0000000000..84aa88259b
--- /dev/null
+++ b/package/dotnet/dotnet-runtime/dotnet-runtime.mk
@@ -0,0 +1,24 @@
+################################################################################
+#
+# dotnet-runtime
+#
+################################################################################
+
+# Files of the Microsoft.NETCore.App shared framework that are not
+# installed on the target, for all the variants.
+
+# createdump and the debugger libraries are only used to write core
+# dumps and to debug the applications.
+ifneq ($(BR2_ENABLE_RUNTIME_DEBUG),y)
+DOTNET_RUNTIME_REMOVED_FILES += \
+	createdump \
+	libmscordaccore.so \
+	libmscordbi.so
+endif
+
+# libcoreclrtraceptprovider.so is only used for LTTng tracing and the
+# runtime doesn't need it: don't install it, so that lttng-libust, that
+# it is linked against, is not needed.
+DOTNET_RUNTIME_REMOVED_FILES += libcoreclrtraceptprovider.so
+
+$(eval $(virtual-package))
diff --git a/package/dotnet/dotnet.mk b/package/dotnet/dotnet.mk
new file mode 100644
index 0000000000..4ad227d907
--- /dev/null
+++ b/package/dotnet/dotnet.mk
@@ -0,0 +1,29 @@
+################################################################################
+#
+# dotnet
+#
+################################################################################
+
+# All the .NET packages have the same version
+DOTNET_VERSION = 11.0.1
+
+DOTNET_SITE = https://builds.dotnet.microsoft.com/dotnet
+
+# The .NET runtime identifier (RID) of the target, <OS>-<architecture>
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+DOTNET_OS = linux-musl
+else
+DOTNET_OS = linux
+endif
+
+ifeq ($(BR2_aarch64),y)
+DOTNET_ARCH = arm64
+else ifeq ($(BR2_arm),y)
+DOTNET_ARCH = arm
+else ifeq ($(BR2_x86_64),y)
+DOTNET_ARCH = x64
+endif
+
+DOTNET_RID = $(DOTNET_OS)-$(DOTNET_ARCH)
+
+include $(sort $(wildcard package/dotnet/*/*.mk))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
