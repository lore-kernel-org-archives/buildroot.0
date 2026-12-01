Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555D5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 16:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NXeBi/Oz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 111E260ADE;
	Tue,  1 Dec 2026 16:15:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gaiAYkjOuBv3; Tue,  1 Dec 2026 16:15:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 379A060A73
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796141733;
	b=EehEcJNGwh3auboDhtJ3ZkVNA8nZ0vRIA//KIBYz3wnyLrnakDgqkk4wbEjJ5k4SO2xf
	 y7VnO6ry1pvLKkeV1+2M7H4oF8/13MzdLHnjt9L5+tnDCI70s+vl0FVYunQX6JtjMS0rI
	 I3qr22Q7n6MSQI+Pi52MhYVbn/LGZaVtc5Ig/izaG/qYmyAt9JFhcdI+/ky4L1/x7oye8
	 mV/sB+FpynaGhm+wnPhXrwyLqg1LMqXlhSplEcSqCZ/591we4AmcIKZQnBuWUuC6H29DG
	 idoITpPMKxanzAypaV5hXFhKDI4Kj0eSSRHGxAj8QJYr9Qz7J7EqdjIXhCPvxnZsG4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796141733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=CR1rnaAUuMmg8F3gLv6mzMalFhX/lekcfjkZjYudm5w=;
	b=Cmr2lVl8MyqSNLfGhhCx6ha4DZQoDKm09MJeA8JfLXpd6tjLrKGgYMT+x+J9BL4dFZnV
	 6TQI5bRTBZWhBgp0AAiLnojllaGUCV9cA6lDgoqA1t+nHggphnp7WOaTfJ1akcUoHl7Hg
	 C2cdpvbYAno6pBM7siynFxx4otNDzVHuMUVJUc9rVHBISJ8cEs5toeRIpuVtUuI5ujrkp
	 ngoT9g6Trivz3x4sz6zc6ob8/ZH4cH8HxPzFzK8KRhGUbvuqTYZVtygyc7I44KPVSc8uO
	 9QkX51/cpOLFmBwHCW8vCZzOrbRdtq+3Ty6jZ22b0hs4M6yubTMuvMkMQ7niDlYvfUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796141733;
	bh=CR1rnaAUuMmg8F3gLv6mzMalFhX/lekcfjkZjYudm5w=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NXeBi/OzTjQ1uUDGNejrBgtaxjzccqVAPgi72UubczRJww+CJS42+QoJ6eKGutD7T
	 MsHOKuTHX45z8XItkuRO4vtvmn+NFkgyD2C3YMwQpg9TaJbAw3NVUim5DGboJqHakN
	 pAazHuKbXuiA8bF06qhedTM8Q6oLhNQC20R+TB1kxzOaOmcr/oP6u4iuhPXfFSeaBp
	 80sIDoyVISvCHCW+BwmNfSZl9bYFBJwUbVpgVsub+zC1vlTBAxuCBL1rj/wSmuP2Z7
	 +Xf39v719oQlN6zlC1PdDDx+WXqh8kavjLRLP3Se3RgkzgVw07upDUk9G2mE//ERtO
	 MSX9FKkqmR0Lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 379A060A73;
	Tue,  1 Dec 2026 16:15:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 441FF49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 318C960A6E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9o7XFFTwdG9B for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C997460AB0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C997460AB0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:27 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796141726; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:AnGY68fnoytUYglm8bCkbkcnicvc
 G0XzWEtpa4XHEIM8fFdTmct9fQxvJXYZVJL0nNtaQz2NTOJIRE5M167+mTFWmS9ObR2b+IKm3Am
 Vuovwpz0+605PenW7mcOkbmZ+Zl9O8CCcbfjMF0EKwBWmQrRtg0AfyDIjsuAD8NyHjjqZ26VYHS
 t59I7HIXN1vw8Wdo1Rjndbxifa2aBQeXnJefzbvFWoRfQ/RunnFx1K7zAMUO4PchJogl8q0plfq
 ZL2OG2hmIWTABzzGa3+8lUPeXwgY7kpYm85PTDHMzrWm+ejAMDunHwf/IA5UhgvG7rc4BMcIVrG
 vWyEG7aKRnpBjg==;
Message-Instance: m=1; h=sha256: MCh5OZr+qI0KOsGE6C1XjSL6+o4iio+M5Bt79MV6504=:
 tZnNFOdqgUwvZEAqFtBh/JJ80Q5itxZ73JSXZ45WOyU=, sha512:
 jGjrB2h4h7vwz2no+I5VuswV4cg+y1xFVE91CFlzUAwt2MJ9MpL59ZxCMT3it8Jd+UV2KLwJvcQ+HKa23dJwMg==:
 KGdjl6+A/wpQN7F/XoptlGd62Z4YhUYnZt6PCRtLz+cJVJVpYcdg1BrauvirrPnN8I/Zm1VIkQFcANNfVNpv9Q==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MhlKs-1yBrvU0BxQ-00kJLD; Tue, 01
 Dec 2026 17:15:20 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 17:15:00 +0100
Message-ID: <20261201161501.2150863-4-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201161501.2150863-1-fiona.klute@gmx.de>
References: <20261201161501.2150863-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:iJT0jXxStwQWAwIUA111RbfeQJvpLpXu5VknN9sk7C9dHvd/VF0
 W5EilIZKB7aMqezy1OfOFbylEcaICXWb7gE+OYtkJQDJHTaSAbEStZ+QPYXMtff29Hp8omp
 LxpHP3AnUZpaizE2FftpTiyslcqMcI1pU4OlEWR6qZKLj66cgVjFyaz+5YxvHwKmvnFW2FT
 o/VSaw8jV/sSNt/EwGBlQ==
UI-OutboundReport: notjunk:1;M01:P0:xfIHMT6+S8o=;TYGDxO2JKB/VEGyg5HZC8Xjwqm/
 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
 N3LOlOQ4alE0=
Subject: [Buildroot] [PATCH v3 4/4] package/dracut: let busybox-init module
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Patch added in v2, no change in v3.

v2: https://patchwork.buildroot.org/project/buildroot/patch/20261130171408.3637890-3-fiona.klute@gmx.de/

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
