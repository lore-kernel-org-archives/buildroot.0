Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B204606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 20:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cixAsHqN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F24F40599;
	Sun, 29 Nov 2026 20:14:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WFGACUQTKGiz; Sun, 29 Nov 2026 20:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DA7A44058C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795983247;
	b=llCQ6wKazwIUkQKufC6EvjNABKzTd5MR7egqF8vbc9KgXzJkUf2OSJ8LzIdrEXjA7W46
	 7dHaxTAUd/Fy8hEhwUTDbV/6kROMu+AZn5KS4YgSGo/Br34+HYpARs8M8NgWAWVll/cns
	 04BmYL/sfYT7ECzhXG31c2YDeKTXGJpLThxZrvsUI8VqlEqjJZx/XbblHi0hpsNvVN3cp
	 9RHG6mO7dR6LX2Rk5wvwdNTXTppvsd2BpSvUuOsuevnJhzXUDTAD9m9A9oH/6NTqezpvh
	 OHxwQM0YGiuj5VQd9nZYpMgigz8wlvhaCgCa7pJXPvbbjAeMN+5ZBLAVNfXhM5AUkjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795983247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SMoLb1Jr+znStVVGM8EfOPa/MQ3TchEEtTfx+1d3X+4=;
	b=jYWsWwtU+ASmkZ9mNk01AWLGoSfY0zVcAs5LlTriEJ+sMCDnce8wIybkr68BH7sUC1pV
	 8HEVdxczSRSe7nAhzKzOJrrFheQ/Me6KItJyVp6CN3WKmd5r4Z7QEsf+FVNYeiBjugetH
	 olv+V6qoUGFgL4oUpLScGJp/ZTHGO95qB/mi7hv2hnwrmAGX0jiH6GcF9+72yk2KDBgR8
	 UmcL5vhIhCvixWAGHK5a5juqNGFn4p6MdRCqrFoHEW85/Q1q1f7IWV6MHHnSdCO1+O66C
	 NOFrRjNweAfMkqAxJJo65FQdOdb0iRhjQVa9xXc9ONnCIhq232HHOtCaveqApkZwhyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795983247;
	bh=SMoLb1Jr+znStVVGM8EfOPa/MQ3TchEEtTfx+1d3X+4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=cixAsHqN+CLJrfxIjN6Vy7lUq04TYihvWqa+XtTE47ZSlaP08h71jyXjm94nDNQs2
	 c3DWKUpaIUCs8WatcsYeAAz/m5+vyGc3M0U6c5Irr4+zot+LLOulFGJKKBLE2+9JZx
	 Hy1sNw2azAKYZngJFMPaw00XW2tEh3b0mhlFFsygWEnauYRh7exOdMwGiVd6JpZUpS
	 C7jO8dnoDllJp+CdUPKiYH/BQ5Q4q8rBvVyCQl14Fj48AiAK1woczHkU1i5XFIxdvn
	 P2WDormZA3geJCXwrBBHT/bZyNck/LQk/q7rJhctmE2+wqaSx0lFx9UIBnOAl8pNMs
	 R/5XlnDzO7moA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA7A44058C;
	Sun, 29 Nov 2026 20:14:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E5BC2373
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB61460607
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wesP__MDCuYj for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 20:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68626605FA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 68626605FA
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:14:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1795983239; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:bYZJRfAjsK5LhHOKKtDbMPfbbLVB
 9AyS9IqfHONcHWNe8/7TUxb6WzULKyw6mqZTnRe/ayYja7YIUa+CjqxVNk40rX73i18QrxI363c
 A6yRDVNFHfU2qtuhLPXloGIC5MEWGmkQhZMnYnuvMQsPvM76dPLqDQRGlMlYnw6Tjok2lx9g3H1
 38GKnOQt83VFWCIzMD1PEG3jYGhRk03VkNZRuKZmv3TsMQudV9d4hBGcTO/ndjuuxYwl1oyupCB
 xyN/TUmMZF92tAkrsRs7dTBqTb8NbuEBynUal2JQFk2En/of47kpGYbESG2THIopqYGX763ZUf0
 Qf/d/P3h/B7NlA==;
Message-Instance: m=1; h=sha256: uxcSeteADUtSx0XC54JWjgAvbTLPiXcfvXWzw9jBeW8=:
 4nQuj5lcs2cy87l9Thuo2yshUCr1p+hjEvKvOBTeViU=, sha512:
 +SzH/XJPKvqt6nq+dHyVzyTbmYrlSap/G3kiSOB99SHH7Lohrh36jKcVYFCSnM1UnkspPAeLWN33fMrGJBvH4A==:
 7nPDrh1HjDxTSBJbNcVDqykab0z9NBVZ+Zg6qDg2IajQ27oTHx9tsvXJny84lgDw29oT2B8WxdyG/r4zKfTJhQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MEUzA-1xjMwn1jpq-003koU; Sun, 29
 Nov 2026 21:13:59 +0100
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>, Norbert Lange <nolange79@gmail.com>,
 Sen Hastings <sen@hastings.org>, Fiona Klute <fiona.klute@gmx.de>
Date: Sun, 29 Nov 2026 21:13:49 +0100
Message-ID: <20261129201350.1163690-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:o313FeFo3hXqOmDCUSYK46rnbqVdbpJinFC2rhvMTFr81qHfFq2
 9FpkTrEa50KNhZIByhza7OOWbf8M0OhW23RfnGZUPxaE1F2MLHnCEPuiAzbBrz/CTsZ6Eva
 loWbhad3PU+HVPbb+jAzjYjyT80Vnh85yfHh4ifL7nGmavWRMYEj9m3hoxBQ7qXuuQpIsVt
 D674lNnXkOwLceyTZw0Nw==
UI-OutboundReport: notjunk:1;M01:P0:ziPCzyDIJLc=;OnQgBp060T04VYj3Wov5K8rXaUR
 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
 HO6PtX4IgPK8bTCkkLt0Ao=
Subject: [Buildroot] [PATCH v2 1/2] package/systemd: support building for
 musl target
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set -Dlibc= according to the selected target C library. When building
for musl, libucontext is required, and libxcrypt (which requires
glibc) is not. Some systemd features are not available on musl,
notably all NSS integrations (because there is no NSS), disable them
when building with musl.

The option to build systemd with musl has been added in v259. Since
v261 musl >=1.2.6 is required, so toolchains with old musl versions
will not work.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
This patch only enables building systemd for a musl target, building
host-systemd on a musl host has additional requirements that require a
bunch of additional patches.

Changes v1 -> v2:
* disable NSS-based services without glibc
* remove unnecessary condition on "default y" for
  BR2_PACKAGE_SYSTEMD_MYHOSTNAME
* set gshadow and idn options depending on libc
* require BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS to select systemd as
  init system with musl

v1: https://patchwork.buildroot.org/project/buildroot/patch/20261105100736.3688772-1-fiona.klute@gmx.de/

 package/systemd/Config.in  | 16 ++++++++++++++--
 package/systemd/systemd.mk | 35 ++++++++++++++++++++++++++++++-----
 system/Config.in           |  7 ++++---
 3 files changed, 48 insertions(+), 10 deletions(-)

diff --git a/package/systemd/Config.in b/package/systemd/Config.in
index 59257bbb41..6b9845ed60 100644
--- a/package/systemd/Config.in
+++ b/package/systemd/Config.in
@@ -19,7 +19,7 @@ menuconfig BR2_PACKAGE_SYSTEMD
 	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
 	depends on BR2_USE_MMU
 	depends on !BR2_STATIC_LIBS # kmod
-	depends on BR2_TOOLCHAIN_USES_GLIBC
+	depends on BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)
 	depends on BR2_TOOLCHAIN_HAS_SSP
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8
@@ -29,7 +29,8 @@ menuconfig BR2_PACKAGE_SYSTEMD
 	select BR2_PACKAGE_HAS_LIBUDEV
 	select BR2_PACKAGE_HAS_UDEV
 	select BR2_PACKAGE_DBUS if !BR2_PACKAGE_DBUS_BROKER # runtime
-	select BR2_PACKAGE_LIBXCRYPT
+	select BR2_PACKAGE_LIBUCONTEXT if BR2_TOOLCHAIN_USES_MUSL
+	select BR2_PACKAGE_LIBXCRYPT if BR2_TOOLCHAIN_USES_GLIBC
 	select BR2_PACKAGE_UTIL_LINUX
 	select BR2_PACKAGE_UTIL_LINUX_LIBS
 	select BR2_PACKAGE_UTIL_LINUX_LIBMOUNT
@@ -160,6 +161,9 @@ config BR2_PACKAGE_SYSTEMD_ANALYZE
 	  It is also used to access special functions useful for
 	  advanced system manager debugging.
 
+comment "services using NSS and NSS plugins need a glibc toolchain"
+	depends on !BR2_TOOLCHAIN_USES_GLIBC
+
 config BR2_PACKAGE_SYSTEMD_BOOT_EFI_ARCH
 	string
 	default "aa64"  if BR2_aarch64
@@ -247,6 +251,7 @@ config BR2_PACKAGE_SYSTEMD_HOMED
 	depends on BR2_TOOLCHAIN_HAS_THREADS # cryptsetup -> lvm2
 	depends on BR2_USE_MMU # cryptsetup -> lvm2
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # cryptsetup -> json-c
+	depends on BR2_TOOLCHAIN_USES_GLIBC # needs NSS
 	select BR2_PACKAGE_CRYPTSETUP
 	select BR2_PACKAGE_OPENSSL
 	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL
@@ -345,6 +350,7 @@ config BR2_PACKAGE_SYSTEMD_NSPAWN
 
 config BR2_PACKAGE_SYSTEMD_NSRESOURCED
 	bool "enable nsresourced"
+	depends on BR2_TOOLCHAIN_USES_GLIBC # needs NSS
 	help
 	  systemd-nsresourced is a system service that permits
 	  transient delegation of a a UID/GID range to a user
@@ -355,6 +361,7 @@ config BR2_PACKAGE_SYSTEMD_NSRESOURCED
 config BR2_PACKAGE_SYSTEMD_MYHOSTNAME
 	bool "enable myhostname NSS plugin"
 	default y
+	depends on BR2_TOOLCHAIN_USES_GLIBC
 	help
 	  nss-myhostname is a plug-in module for the GNU Name Service
 	  Switch (NSS) functionality of the GNU C Library (glibc),
@@ -563,6 +570,7 @@ config BR2_PACKAGE_SYSTEMD_TIMESYNCD
 
 config BR2_PACKAGE_SYSTEMD_USERDB
 	bool "enable userdb daemon"
+	depends on BR2_TOOLCHAIN_USES_GLIBC # needs NSS
 	help
 	  systemd-userdbd is a system service that multiplexes
 	  user/group lookups to all local services that provide JSON
@@ -575,6 +583,7 @@ config BR2_PACKAGE_SYSTEMD_USERDB
 
 config BR2_PACKAGE_SYSTEMD_UTMP
 	bool "enable utmp support"
+	depends on BR2_TOOLCHAIN_USES_GLIBC
 	help
 	  systemd-update-utmp-runlevel.service is a service that writes
 	  SysV runlevel changes to utmp and wtmp, as well as the audit
@@ -593,6 +602,9 @@ config BR2_PACKAGE_SYSTEMD_UTMP
 
 	  https://man7.org/linux/man-pages/man5/utmp.5.html
 
+comment "utmp support needs a glibc toolchain"
+	depends on !BR2_TOOLCHAIN_USES_GLIBC
+
 config BR2_PACKAGE_SYSTEMD_VCONSOLE
 	bool "enable vconsole tool"
 	default y
diff --git a/package/systemd/systemd.mk b/package/systemd/systemd.mk
index f5fa0920ef..c4c0766a21 100644
--- a/package/systemd/systemd.mk
+++ b/package/systemd/systemd.mk
@@ -57,7 +57,6 @@ SYSTEMD_DEPENDENCIES = \
 	host-gperf \
 	host-python-jinja2 \
 	kmod \
-	libxcrypt \
 	util-linux-libs \
 	$(TARGET_NLS_DEPENDENCIES)
 
@@ -90,7 +89,6 @@ SYSTEMD_CONF_OPTS = \
 	-Dkexec-path=/usr/sbin/kexec \
 	-Dkmod-path=/usr/bin/kmod \
 	-Dldconfig=false \
-	-Dlibc=glibc \
 	-Dlibcrypt=enabled \
 	-Dlibfido2=disabled \
 	-Dlibmount=enabled \
@@ -101,7 +99,6 @@ SYSTEMD_CONF_OPTS = \
 	-Dmode=release \
 	-Dmount-path=/usr/bin/mount \
 	-Dnspawn-locale='C.UTF-8' \
-	-Dnss-systemd=true \
 	-Dpasswdqc=disabled \
 	-Dquotacheck-path=/usr/sbin/quotacheck \
 	-Dquotaon-path=/usr/sbin/quotaon \
@@ -130,6 +127,22 @@ ifeq ($(BR2_OPTIMIZE_FAST),y)
 SYSTEMD_CFLAGS += -O3 -fno-finite-math-only
 endif
 
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+SYSTEMD_CONF_OPTS += \
+	-Dlibc=musl \
+	-Dgshadow=false \
+	-Didn=false \
+	-Dnss-systemd=false
+SYSTEMD_DEPENDENCIES += libucontext
+else
+SYSTEMD_CONF_OPTS += \
+	-Dlibc=glibc \
+	-Dgshadow=true \
+	-Didn=true \
+	-Dnss-systemd=true
+SYSTEMD_DEPENDENCIES += libxcrypt
+endif
+
 ifeq ($(BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW),y)
 SYSTEMD_JOURNALD_PERMISSIONS = /var/log/journal d 2755 root systemd-journal - - - - -
 endif
@@ -439,8 +452,13 @@ SYSTEMD_CONF_OPTS += -Dlogind=false
 endif
 
 ifeq ($(BR2_PACKAGE_SYSTEMD_MACHINED),y)
-SYSTEMD_CONF_OPTS += -Dmachined=true -Dnss-mymachines=enabled
+SYSTEMD_CONF_OPTS += -Dmachined=true
 SYSTEMD_MACHINED_PERMISSIONS = /var/lib/machines d 700 0 0 - - - - -
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+SYSTEMD_CONF_OPTS += -Dnss-mymachines=disabled
+else
+SYSTEMD_CONF_OPTS += -Dnss-mymachines=enabled
+endif
 else
 SYSTEMD_CONF_OPTS += -Dmachined=false -Dnss-mymachines=disabled
 endif
@@ -588,8 +606,13 @@ define SYSTEMD_INSTALL_RESOLVCONF_HOOK
 	ln -sf ../run/systemd/resolve/resolv.conf \
 		$(TARGET_DIR)/etc/resolv.conf
 endef
-SYSTEMD_CONF_OPTS += -Dnss-resolve=enabled -Dresolve=true
+SYSTEMD_CONF_OPTS += -Dresolve=true
 SYSTEMD_RESOLVED_USER = systemd-resolve -1 systemd-resolve -1 * - - - systemd Resolver
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+SYSTEMD_CONF_OPTS += -Dnss-resolve=disabled
+else
+SYSTEMD_CONF_OPTS += -Dnss-resolve=enabled
+endif
 else
 SYSTEMD_CONF_OPTS += -Dnss-resolve=disabled -Dresolve=false
 endif
@@ -717,6 +740,7 @@ define SYSTEMD_USERS
 	$(SYSTEMD_POLKIT_USER)
 endef
 
+ifeq ($(BR2_TOOLCHAIN_USES_GLIBC),y)
 define SYSTEMD_INSTALL_NSSCONFIG_HOOK
 	$(SED) '/^passwd:/ {/systemd/! s/$$/ systemd/}' \
 		-e '/^group:/ {/systemd/! s/$$/ [SUCCESS=merge] systemd/}' \
@@ -731,6 +755,7 @@ define SYSTEMD_INSTALL_NSSCONFIG_HOOK
 			-e '/^hosts:/ {/mymachines/! s/^\(hosts:[[:space:]]*\)/\1mymachines /}' ) \
 		$(TARGET_DIR)/etc/nsswitch.conf
 endef
+endif
 
 SYSTEMD_TARGET_FINALIZE_HOOKS += \
 	SYSTEMD_INSTALL_NSSCONFIG_HOOK \
diff --git a/system/Config.in b/system/Config.in
index baac35be14..85272c8123 100644
--- a/system/Config.in
+++ b/system/Config.in
@@ -120,7 +120,7 @@ config BR2_INIT_SYSTEMD
 	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
 	depends on BR2_USE_MMU
 	depends on !BR2_STATIC_LIBS
-	depends on BR2_TOOLCHAIN_USES_GLIBC
+	depends on BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)
 	depends on BR2_TOOLCHAIN_HAS_SSP
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14
@@ -129,10 +129,11 @@ config BR2_INIT_SYSTEMD
 	select BR2_PACKAGE_SYSTEMD
 	select BR2_PACKAGE_SKELETON_INIT_SYSTEMD if BR2_ROOTFS_SKELETON_DEFAULT
 
-comment "systemd needs a glibc toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8"
+comment "systemd needs a glibc or musl toolchain w/ SSP, headers >= 5.14, host and target gcc >= 8; with musl also libucontext"
 	depends on BR2_PACKAGE_SYSTEMD_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS
 	depends on BR2_USE_MMU
-	depends on !BR2_TOOLCHAIN_USES_GLIBC || \
+	depends on !(BR2_TOOLCHAIN_USES_GLIBC || (BR2_TOOLCHAIN_USES_MUSL && BR2_PACKAGE_LIBUCONTEXT_ARCH_SUPPORTS)) || \
 		!BR2_TOOLCHAIN_HAS_SSP || \
 		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_14 || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_8 || \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
