Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BBD606A330
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BGwCAd7i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AFBFA86438;
	Thu,  3 Dec 2026 21:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jMPjg2dUARG6; Thu,  3 Dec 2026 21:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8026E863FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796334335;
	b=PyShstgIiyyceKsgGxqOSVTbLrsS/ixc5V1UksIRFGGkATWRte7ivYmuPHTbSd9LVRLb
	 f5YS/r4wHayOB+DZnqVYpWTWShUlzE0T/r77VD3CyzKQhIVH5u/QAcPfrJVcQgELBYCx2
	 ohEbSW4PIfj9nwM476O6pL/OKXCEFkSp5kV8FiIfnVzXvWnAMBalhRAULuzioiI7h11Sb
	 7VrjFAEV25RhHECpMmdTp4e4Cpswvu2TwR2L+64QHBv/iQKrGD8TLI7DTH4xtP33OSHJM
	 aG3bl5hp7srp8THcR/1H11si7yo04I9xrpR8dBXP5/jIinMuThHtt0VrWhIZdvNE3Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796334335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=Id2/SQ3RM8JlLfm9SeqrWFHhdvdGyYrpt8hQD6q0FxI=;
	b=jlmWGFCXZRqulWsAlnKskPzs0rPnJUnKXxd1WRl1AgRQ2Vy7JKU0LBSu9Roolckoys1a
	 KATJuWy1Xcbpb8gl3B2TUSC9mYdrpN7eBjSxRZ/kIrEy7tBrsITTZdV2s4eeyK9boTYaT
	 kFcWNEBwGKBnlcF5vpre5eb1vVbZy/5ya6Q1PxI8/d7JxVnJmb+78ry1FfgjDTkbkYmsT
	 EW095fvR8O5M6pQnw4NzXhKb4RYP2lTdPb5Cemjf4G+sY9ZOqLykVxf+3vGuBZO0gix/l
	 apX0voiPe5Qy4UBVteh3Q8xNvwTY4wMuzubkulMb55Sgyov62i8nZOK/WToTHqSgnng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796334335;
	bh=Id2/SQ3RM8JlLfm9SeqrWFHhdvdGyYrpt8hQD6q0FxI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BGwCAd7ikHM9QVLPOJUhzxnXANAVcGR0cFnwdGxnW20vOzzPy27UqQdlW4VQj14zZ
	 fVbeAgU5hU6gnU7ceCGgHHoQ7U2VrnzNKl5EFbyigiakOpQZtGclS3oPe8CIS1V9U0
	 l+wSVh+WFuLX4+T/Yk53T3KXCbWtv+Bys7pB/jRvYHYSejV7Xi790pUGgtuPHpUY27
	 YS/CLv7LixJti9obyRvzg2YmrHxPNutHx96qk+5Af1vrE75gsebfuaAicFFpRmag9s
	 +Bt8M1/Q9dA1rwjS60aWBYeMCoIV+Z0H6VMHOsWYtFSW0LMDtVQOyp9hZ2QjlW6o7X
	 nswa27eDojRUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8026E863FE;
	Thu,  3 Dec 2026 21:45:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58F542FF
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3F1F2616FB
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ojDkkviB5Ys for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:45:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD95261ABB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD95261ABB
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796334330; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:nUwv+sG/rS4nQBwzoUQhx8Ff2Wna
 nBmk507SIFwZq06/ePelbavepuZhvAYE0MJJNRAZn/+Z7qd75z6FN5T0I1+snW/3sWTMuTNT8ID
 3n+B6Zf3aes9WHODDqsNuDppdzJO2V43EhvN5RIrk/Hp6L+mpUzxk0vtLmbKCRRtZc3cE/lQfck
 s4wGAfgyXB9GvA4qlrdf0jcA/9zT9QFJjjerXhihzn9WILBwPIIp6DLqJuGF0m/GU5XerLThrgD
 7wu4+LehRjHWsd6hayQip0wiD8HqNngNxm7n9Q82pJ4gpoSH+pPSbzTHqg4N490yFRcsksBilSa
 gcg6mKWRYf/Kbg==;
Message-Instance: m=1; h=sha256: wQDZW3dN5QcHqJm3CZG//QZ3J33rmbO1e8gvTMMBrI0=:
 iRpwBiYwfQ20iSoBQ6w8nyjUHVdGsoBT5HPL1xUCQtM=, sha512:
 FpPl7Cg2K0WHh0uOYf4UMQOuQMF5xjJZQzvgsZNZrk7Tr1eIvOLUWjs//g1xyl4PgqEmmHyuHTZULdXRqzr1Sw==:
 lMvoTyraKgivq3KWqEBXs5gx3GrVMpJkzWGH/gsxrIbWUdAJZrGjTfDeGd+XQ3J9fJEWfO5y3xwS0qqzp+UZiQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mw9QC-1yQvdF2f4u-00wYMJ; Thu, 03
 Dec 2026 22:45:21 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fiona Klute <fiona.klute@gmx.de>, Norbert Lange <nolange79@gmail.com>,
 Sen Hastings <sen@hastings.org>, Peter Seiderer <ps.report@gmx.net>
Date: Thu,  3 Dec 2026 22:45:15 +0100
Message-ID: <20261203214515.2242827-2-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203214515.2242827-1-ps.report@gmx.net>
References: <20261203214515.2242827-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:1PxQZaz4ai1q64La3axc8tuvpC2OxNGYxtIhgnx6zJVYloyRS6c
 IBtIPJjUUEE8mAPrzX4O06Jrg+ObBduIGNla4EIqQyMgk33UQXxs8FmP1sBhIJTeggLdTIN
 mzIEHNLTNeaait7piU3In7VoGob3dUHDaF0R3XSPyi2J+OfAI+z6xxdhqNK+sluHwNJ/yR8
 uERXY/pYxV2Sh3OFe8mBg==
UI-OutboundReport: notjunk:1;M01:P0:2fYPJPhlK+c=;wViM9AV+8nz9sP1PTnGM5wLbrmL
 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
 9zVNcS++ovlrW96Cu3Lxfgh1Zi1gmbUHn4JSA==
Subject: [Buildroot] [PATCH v4 2/2] package/eudev: bump version to 3.3.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 3.3.0 (for details see [1] and [2])
- disable new/optional systemd-hwdb (not needed on target/host)
- add '--enable-tpm2' for target and '--disable-tpm2' for host compile
- new group 'clock' (see [3], [4]) already moved to common udev package by
  previous commit
- add upstream patch 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
  to fix compile with toolchains using kernel headers <= 5.10.x
- change sysv start script usage 'udevadm control --start-exec-queue' to
  'udevadm control --ping'

[1] https://github.com/eudev-project/eudev/releases/tag/v3.3.0
[2] https://github.com/eudev-project/eudev/blob/v3.3.0/NEWS.md
[3] https://github.com/eudev-project/eudev/commit/bce05987bfea5cda8060f59159becb7de7353a46
[4] https://github.com/eudev-project/eudev/commit/82956a47e9191f4c1d8a8ceacaeaf1a9d7581847

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
Changes v1 -> v2:
 - disable systemd-hwdb
 - add '--enable-tpm2' for target and '--disable-tpm2' for host compile
   (as suggested by Fiona Klute)
 - add new group 'clock' to common udev package
   (as suggested by Fiona Klute)

Changes v2 -> v3:
 - remove existing group 'clock' from systemd
   (as suggested by Fiona Klute)

Changes v3 -> v4:
 - split group 'clock' move to extra patch
   (as suggested by Fiona Klute)
 - add 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
   (as suggested by Fiona Klute)
 - use 'udevadm control --ping'
   (as suggested by Fiona Klute)

Notes:
 - This version bump increases the target install size from 11.8 MB to
   14.0 MB (according to graph-size). See following (uncomplete) list of
   installed file size values:

   eudev-3.2.15                        eudev-3.3.0

   /lib/libudev.so.1.6.4  199K         /lib/libudev.so.1.7.15  339K
   /sbin/udevd            435K         /sbin/udevd             927K
   /usr/bin/udevadm       459K         /usr/bin/udevadm        979K
   /lib/udev/scsi_id      139K         /lib/udev/scsi_id       275K
   /lib/udev/cdrom_id     139K         /lib/udev/cdrom_id      271K
---
 ...util.c-add-missing-import-linux-fs.h.patch | 44 +++++++++++++++++++
 package/eudev/S10udevd                        |  2 +-
 package/eudev/eudev.hash                      |  2 +-
 package/eudev/eudev.mk                        | 10 +++--
 4 files changed, 53 insertions(+), 5 deletions(-)
 create mode 100644 package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch

diff --git a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
new file mode 100644
index 0000000000..9241f19c59
--- /dev/null
+++ b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
@@ -0,0 +1,44 @@
+From 8c4317c7b76e15aa18f0c80678179599aedaad08 Mon Sep 17 00:00:00 2001
+From: Fiona Klute <fiona.klute@gmx.de>
+Date: Thu, 19 Nov 2026 21:43:53 +0100
+Subject: [PATCH] blockdev-util.c: add missing import linux/fs.h
+
+In Buildroot tests using toolchains with kernel headers 5.10 (glibc,
+musl, uclibc alike) building eudev fails with:
+
+blockdev-util.c: In function 'blockdev_get_sector_size':
+blockdev-util.c:199:23: error: 'BLKSSZGET' undeclared (first use in this function)
+  199 |         if (ioctl(fd, BLKSSZGET, &ssz) < 0)
+      |                       ^~~~~~~~~
+blockdev-util.c:199:23: note: each undeclared identifier is reported only once for each function it appears in
+
+BLKSSZGET is defined in linux/fs.h. The missing import is masked if
+linux/btrfs.h is available, because it imports linux/fs.h in
+turn. Except with kernel headers <= 6.1 [1], where linux/btrfs.h does
+not import linux/fs.h.
+
+Systemd's src/shared/blockdev-util.c imports linux/fs.h, too.
+
+[1] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/include/uapi/linux/btrfs.h?h=v6.1.192
+
+Upstream: https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08.patch
+Signed-off-by: Peter Seiderer <ps.report@gmx.net>
+---
+ src/udev/blockdev-util.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/udev/blockdev-util.c b/src/udev/blockdev-util.c
+index 823b0dc5c..fc9355143 100644
+--- a/src/udev/blockdev-util.c
++++ b/src/udev/blockdev-util.c
+@@ -5,6 +5,7 @@
+ #include <fcntl.h>
+ #include <limits.h>
+ #include <linux/blkpg.h>
++#include <linux/fs.h>
+ #include <stdio.h>
+ #include <string.h>
+ #include <sys/ioctl.h>
+-- 
+2.56.1
+
diff --git a/package/eudev/S10udevd b/package/eudev/S10udevd
index 8eb764f652..4dc5eb3566 100644
--- a/package/eudev/S10udevd
+++ b/package/eudev/S10udevd
@@ -42,7 +42,7 @@ start() {
 	# start-stop-daemon returns before udevd listens to kernel events.
 	# Wait for it, or the events triggered below may get lost.
 	i=0
-	while ! udevadm control --start-exec-queue 2>/dev/null; do
+	while ! udevadm control --ping 2>/dev/null; do
 		i=$((i + 1))
 		[ "$i" -lt 50 ] || break
 		sleep 0.1
diff --git a/package/eudev/eudev.hash b/package/eudev/eudev.hash
index 0e24957621..58aa19b695 100644
--- a/package/eudev/eudev.hash
+++ b/package/eudev/eudev.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  eb69809fc0d1187f2463ab2149c53aa9f42a78e59f14ebea68eae6cb6b4fc1c3  eudev-3.2.15.tar.gz
+sha256  8fba6e4f49ea4b1938828a3c2e7cc48874816c68621386e527076b6477f5d6ef  eudev-3.3.0.tar.gz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
index 0deb0e53c6..94634f4405 100644
--- a/package/eudev/eudev.mk
+++ b/package/eudev/eudev.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-EUDEV_VERSION = 3.2.15
+EUDEV_VERSION = 3.3.0
 EUDEV_SITE = https://github.com/eudev-project/eudev/releases/download/v$(EUDEV_VERSION)
 EUDEV_LICENSE = GPL-2.0+ (programs), LGPL-2.1+ (libraries)
 EUDEV_LICENSE_FILES = COPYING
@@ -14,7 +14,9 @@ EUDEV_CONF_OPTS = \
 	--disable-manpages \
 	--libexecdir=/lib \
 	--enable-kmod \
-	--enable-blkid
+	--enable-blkid \
+	--disable-systemd-hwdb \
+	--enable-tpm2
 
 # eudev requires only the util-linux libraries at build time
 EUDEV_DEPENDENCIES = host-gperf host-pkgconf util-linux-libs
@@ -79,7 +81,9 @@ HOST_EUDEV_CONF_OPTS = \
 	--disable-manpages \
 	--disable-rule-generator \
 	--disable-selinux \
-	--enable-hwdb
+	--enable-hwdb \
+	--disable-systemd-hwdb \
+	--disable-tpm2
 
 define HOST_EUDEV_INSTALL_CMDS
 	$(INSTALL) -D -m 0755 $(@D)/src/udev/udevadm \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
