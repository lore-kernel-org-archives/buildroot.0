Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40872606A329
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 17:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Iq/lwoTg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F4F060766;
	Mon, 30 Nov 2026 17:14:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uj3xEoVlXNuF; Mon, 30 Nov 2026 17:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05E4F6076A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058869;
	b=YnFLoCBtm2p3gAWxIO5MoTYEGlBV3i8DTV078HQ9iLb1VSnw+pplyEcLVu7sUPk29Ktb
	 QjJEzlVQg3xzitTx0LjWmMEjML6JA7d2GixBuA6Krq2VkJKJEspAPXg+JpQC9a2euP3E/
	 4av+Anp8U3b5fdXcjq/fxYxknF8siHu0GM8H1OLMrziCIKTzJ4AACCupo7v+SsqAwhD2A
	 fNKztk86+kYYPNWdKnHMvwoDzmSUwy4JuhFgo7LzNSiMFzGNvAI5FePHJQhPAvSQ4secI
	 AiUyXHdrPKqxUWGq/CTI2VSRMBBBk3CBqaaxx1KtQA0yPaACEyCUdxW+mWjZ5f3EX6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=lxD9hHfc/n5vNtH4BTxz7XYtTSv1Cz73MhdpjaxqGQo=;
	b=p/RkTSJ/5xkoSEqtmQxO19+QJ+KfW9rFNgP8AUrQ6S6Zt9e8l7IjRkoy9kYbs31PKx3q
	 +e4j3TTBd69J5PKI1vMh92kwlashfEKAyFRy+xtTCjqedK3OaKDp/5BDdF0X0+qLWWTWZ
	 ASriucMcfNUY/fSn6Lof4pbS/0v64JvnxJFTA+Ei8X2mQNEYjimF63O3sNQ6q8uZ2jE/j
	 IK35y21NBH9n/LusQDk1Egn7Q80lnTOnEPq+otFVsmXjK6jmjz5uuTWCQ/BlyitggBIQ/
	 bI6CXi8Xl6Rg/Pl4c8I56VhQ+5LfYcyZnUWeX1M4RE8IQrEvrbV3FJkaVdNEoysNang==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796058869;
	bh=lxD9hHfc/n5vNtH4BTxz7XYtTSv1Cz73MhdpjaxqGQo=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Iq/lwoTg160BaVOrNxoWWLrgh/9RP9ArGzVNuKF7uu+U9pXJ8Kr9u8ppmLzgI7eYN
	 WWLmDymc5OOCpnursr4DmpLja9h7ivyHmtXO4Jkq5Y56i1qSyVZubazvu1ZY2QLA1L
	 WcWAYStUFdTNJveFRAUcRTIg6jAt+MA0LHfbo0vjq8veXITHPdV3AOjDx+KzrijdKU
	 w887ebO85gFS78cpNIFzQzB1ctWhE/00aM0uYwQds6EMlR+wnuEzunAlvul/txic3u
	 x9xyH1AB+V5cVpUn2INI6FlQnsHL2sBp+AcgYNNCAkUYS1tC/r/fOVZCfHNrJrgxO4
	 6Sg4YbavH2poA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05E4F6076A;
	Mon, 30 Nov 2026 17:14:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 591EDD1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E40440281
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M37IhT4wmJHu for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 17:14:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DCF094016D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DCF094016D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796058863; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:kae6MX7+LVXk4VWI7I0CScmILKXq
 j3gfJWefkoWObgYv9xFDSCSPYZgOs/GKnDqY7UPeIT3zps5kKrnKZ9EfKVsEjq6XObuvC7eIe/m
 nDXQss5jwZiW+nUWQH6xR5p209YDGHKzpLkoaHKV6rKk8JMlf1tDzfGHMMUuqFysE5fvpcXqb68
 2PScxH+uxSDLh3ZBUsmdkNeM+knIrhDevxgQ/cnVdPThtu5Tw8hvOgnLnA1DUvY8CDR9vQvG7TD
 YwKsu/k4EKtAXxSf0EpsIlgiCFJ0ForlY2lqj/ma6RFfFX4BQfDvs8VRhGt1i4T/aZkdnEp6yOx
 GpkF/ZorQassDA==;
Message-Instance: m=1; h=sha256: pwSTS7+u14pgI7j2tjJhWac8Jhuc9YAxLPHoaqlwsbY=:
 hCOf2lhx7qT20hVfxS6LipfeZOqrDAsKtQI5tsXvvNY=, sha512:
 rwHfmDu1zJx6XRsoJhTBTvKdz0twJjrB0+kqubTCByphywgqGDa+pFYd7cig+ewc6tjSsiicN/+IBjGaz/xHeg==:
 HehfPhLamfDermH6iZs1VYuVcz5HI0u4VB0SSBrBmags0IxQoNb1LcwPQuKyimSEkEttBE9qzDzXJlQ0MCtPjA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N3siA-1yXZSY3eoy-00xQ86; Mon, 30
 Nov 2026 18:14:23 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Mon, 30 Nov 2026 18:14:08 +0100
Message-ID: <20261130171408.3637890-3-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130171408.3637890-1-fiona.klute@gmx.de>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:hS0Eyq1dSIdnqLRerNZwLHPOJYxAy07/xJZcrYhv39gyPgTJXWU
 MRS6QjmzgDRX/XvG8sf3Ni9+NVD8eGOsH8L/7ziXelK6QNpJtDPxKITNKRWzzfOQSquZq8l
 vvxaYd1VpQjQK5F48WiwRHYhRRVWlMCwB9Sna7hX5v8PsgNmzrXgDfrKz1JRqnX+XWsDENV
 u2sBhWvdWGViIl7/oY/ZA==
UI-OutboundReport: notjunk:1;M01:P0:H97RA4UXeRA=;uyQD2jXkQ+NZmh+vwnYTOmzd+Ck
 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
 lCVlozFL7kLJKU5pLH8F1Djz
Subject: [Buildroot] [PATCH v2 3/3] package/dracut: let busybox-init module
 depend on busybox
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

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

With DRACUT_MODULE_BUSYBOX_LINKS the upstream busybox module works for
a cross-sysroot, let it install busybox and have busybox-init depend
on it. Install tools the busybox module skips for compatibility with
other modules in busybox-init if available, so the init system can use
them.

Remove the busybox module from the "omit" list in fs/cpio/dracut.conf
so it can be installed if requested.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
Optional for the v113 update, but I think it'd be good to reduce the
difference to upstream. Maybe more importantly, with this change the
Buildroot tests verify that DRACUT_MODULE_BUSYBOX_LINKS works as it
should (otherwise commands would be missing). :-)

Patch added in v2.

 fs/cpio/dracut.conf                         |  1 -
 package/dracut/busybox-init-module-setup.sh | 29 ++++++---------------
 package/dracut/dracut.mk                    | 13 +++++----
 3 files changed, 14 insertions(+), 29 deletions(-)

diff --git a/fs/cpio/dracut.conf b/fs/cpio/dracut.conf
index 2337736c4e..18534842e0 100644
--- a/fs/cpio/dracut.conf
+++ b/fs/cpio/dracut.conf
@@ -24,7 +24,6 @@ bash \
 biosdevname \
 btrfs \
 bluetooth \
-busybox \
 caps \
 cifs \
 crypt \
diff --git a/package/dracut/busybox-init-module-setup.sh b/package/dracut/busybox-init-module-setup.sh
index d6ea94350f..f9455f68d5 100644
--- a/package/dracut/busybox-init-module-setup.sh
+++ b/package/dracut/busybox-init-module-setup.sh
@@ -6,24 +6,18 @@ check() {
 }
 
 depends() {
+	echo "busybox"
 	return 0
 }
 
-install_busybox_links() {
-	dir="${1}"
-	linkname="${2}"
-
-	(cd "${dracutsysrootdir?}${dir}" &&
-	for x in *; do
-		if [ "$(readlink "${x}")" = "${linkname}" ]; then
-			ln -sf "${linkname}" "${initdir?}/${dir}/${x}"
-		fi
-	done
-	)
-}
-
 install() {
-	inst_multiple /bin/busybox
+	# The dracut busybox module omits links for certain applets
+	# because other modules require options/functionality Busybox
+	# does not provide, see comments in the dracut source at
+	# modules.d/10busybox/module-setup.sh. Install the affected
+	# tools if available (which may or may not be Busybox symlinks
+	# depending on build config).
+	inst_multiple -o blkid losetup mke2fs mount nbd-client sulogin
 
 	# wrapper script for early console; will launch /sbin/init
 	# after having mounted devtmpfs
@@ -39,13 +33,6 @@ install() {
 		ln -sf lib "${initdir?}/usr/lib32"
 	fi
 
-	install_busybox_links "/bin" "busybox"
-	install_busybox_links "/sbin" "../bin/busybox"
-	if [ ! -L "${dracutsysrootdir?}/bin" ]; then
-		install_busybox_links "/usr/bin" "../../bin/busybox"
-		install_busybox_links "/usr/sbin" "../../bin/busybox"
-	fi
-
 	inst_multiple \
 		/etc/inittab	\
 		/etc/init.d/rcS \
diff --git a/package/dracut/dracut.mk b/package/dracut/dracut.mk
index fac29dead0..314d4b24d2 100644
--- a/package/dracut/dracut.mk
+++ b/package/dracut/dracut.mk
@@ -42,18 +42,17 @@ endef
 HOST_DRACUT_POST_INSTALL_HOOKS += HOST_DRACUT_POST_INSTALL_LIBC_LINKS_MODULE
 
 ifeq ($(BR2_INIT_BUSYBOX),y)
-# Dracut does not support busybox init (systemd init is assumed to work
-# out of the box, though). It provides a busybox module, that does not
-# use the same paths as buildroot, and is not meant to be used as an init
-# system.
-# So it is simpler for users to disable the standard 'busybox' module in
-# the configuration file, and enable the "busybox-init' module instead.
+# Dracut does not support busybox init (systemd init is assumed to
+# work out of the box, though). It provides a busybox module, which
+# installs busybox and applet symlinks. Add our own busybox-init
+# module that sets up busybox as init within the initrd.
+#
 # Note that setting the script as executable (0755) is not mandatory,
 # but this is what dracut does on all its modules, so lets just conform
 # to it.
 define HOST_DRACUT_POST_INSTALL_BUSYBOX_INIT_MODULE
 	$(INSTALL) -D -m 0755 package/dracut/busybox-init-module-setup.sh \
-		$(HOST_DIR)/lib/dracut/modules.d/05busybox-init/module-setup.sh
+		$(HOST_DIR)/lib/dracut/modules.d/11busybox-init/module-setup.sh
 endef
 HOST_DRACUT_POST_INSTALL_HOOKS += HOST_DRACUT_POST_INSTALL_BUSYBOX_INIT_MODULE
 endif
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
