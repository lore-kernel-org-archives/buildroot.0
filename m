Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068A1606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N+U6X6jV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBEA18103B;
	Sun,  6 Dec 2026 21:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NS7BH9RXrx7y; Sun,  6 Dec 2026 21:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBE7980FA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796592400;
	b=XwwBDJxYEQAgazEeTP7qrGuhlPhd4obn32KxjYIbUntdTSemGFujanOvVFbb9cDdkBHS
	 v90lLyfN3OP4eKbqKwRDxGxLlXij3W4hloOm6a6KfaVlLmJpyuf8/dMeYqkPDEIFqASSE
	 rgDvoDLAZTrBRP9dJ7QstA3lpm2KK8hA3T8W4uzV2SNwZIJZjePx6l5FD0GD2Lcx7qfsM
	 kjJ4R7rsUw1yorDjC04FocPmfV8hD1G0/2JWNLDu9KKmxEMN3wBuc7I0eamnmUrai6dKS
	 TTesyPooGsdRh/sWwVgwDBRweWVGHxG+FEh3W9un4li6JErswjs8E6oTMJ+BAJAgD5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796592400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1AvKlpwJArVtCZMc/2Jl2L4u/ugJRrFJB6O3FRhYlhY=;
	b=CMxFywmCIUj3/TINzBVbI4r0wHY8pwHq4SC8wbTfNEVj3bcFSP4OD6gBCVrFJnH4Sbhx
	 W/Gsqen9DhYL2j2YRzoJuCy4hHmhW+X0lK/bb30zEtGNm9jmH/Cgz0tnn9KS477rINBv4
	 7l1w1y45XnlJVFQan3ujygu7BaWHUKGY/Uaqg+PVkZoWQvfCLYB1penJeFznm/ubinLer
	 HLtya2Cua4NA29t6wIFB9dUaN7yGuAgRpKlv0xs2KoEslzLVhSQrLEOWZlIN/OHEkGPzZ
	 ScJxN6AjfilLeRt9FmCKYu2OwJIDWkelDtBqofkBuJc+HlgGVH0y9kFWi/Tk5ehOPIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796592400;
	bh=1AvKlpwJArVtCZMc/2Jl2L4u/ugJRrFJB6O3FRhYlhY=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=N+U6X6jVPbU1HqB34Px4he/EC5ntKiNfpNN+Wg4rQOl3Cifgas3Fuz11HzIqUuiDL
	 St0QV/nQeLhno0WHr5FVKLUppo+M1L8LTJc2s9BeVjuDZu1vo3RHwJhfvRcUmU9vX7
	 Xzm5yoBTjLrNNr/rLKrpoFwgr5sd6KRAcEIqmIlZZdn/Ys98gUSQhDJBAjGODHF3Ao
	 UQPNLHvmyVHN8jcxFLEzGAjDdJz81S0M80algc067XF39sNt3SUirVCtbLr0B4/j9T
	 zkqdXO02NygpymAnmM1GKMXga3Zh9cft1g1jNIYknAw96ifWL9SXYZvy7dqCmLQy3m
	 /d9gCiGC5PHww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBE7980FA1;
	Sun,  6 Dec 2026 21:26:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5BF531F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:26:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C714A60673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:26:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4oN74wJFWUr for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7C656060C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C7C656060C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:26:34 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796592393; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:NFwsBebbqLbe7o1d5eDXhzXOe1yy
 VGNaJ/Z8wMytzEK/PxXzfdmpfVovd9o03Jae1aw99JrC1VehA2b5trvFhr69PA7iGXHM2lAjZhX
 W3Nao949LnQxnnrajCG1OUCI3sWz5bEea6eSTdrpcOa0OnM2ajDjJQ/CCQt0IjwmOCpi4qtGOsx
 NNvA+8Gd9GO3oue7rHcTUFeTpirOKihNM0yfaDfW5uYiD8a4y2n4MEriUBbG+t5+5JrpTn8GPC2
 W1re5LjKVBKVHQas867meDyVAZRMXzP3ywSXRGD45D3ZYRgDI5QMNryuI7geipWm3Vv2kZ7kZzr
 6pYCckT2in7HBg==;
Message-Instance: m=1; h=sha256: pjFjzCGhWv5s/VE+kQt1FUxOn67vVCvw66c+EPykEOA=:
 4v/y0Pw1qS8BUELYbXye9N6rgR0DL71K49rR2SD6GU8=, sha512:
 RVW4vmeI1W4PTvQ0h1w9Z9T3He1aTC9Q0+jUj1NaLavYJRy1HZOZWSJ0M4ra/sngUM//3GQk7cmsxEWIe9w/uA==:
 F52ymTRDAsDI2xexu1luJC26QnSFbKdhvkY3x8DZzsiuGp9Qj6IPbZrB+XTaRTbrCX/VCQcyO4lQZSLbDpu1ow==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MIdeX-1xdMZJ3vID-00CdvT; Sun, 06
 Dec 2026 22:26:33 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 22:26:31 +0100
Message-ID: <20261206212631.445972-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:/Ps1dvHrhpBEs2JJp4hAth/rdGoWvtXF8g7W8jyByYt8/Markc8
 61f/JupLS8nvkFo0nrXP5nN/T1SqgXF/N/DNrkHgKTO+7GLGmKPQM881iSlpsJm7VuZ0lvw
 TjYfNAwapPe/xjolmmU9dY5Rg2pcWA5rRUARWqwJVpIYZavJk+GcUjEsPGx8EjOxVciT5W2
 BQHa8igaA1LZ/KtyjcbCQ==
UI-OutboundReport: notjunk:1;M01:P0:xh6tU15IIR8=;6638BzjYwO/zyojB80c1OxBc2es
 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
Subject: [Buildroot] [PATCH v1] package/eudev: bump version to 3.3.1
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 3.3.1 (for details see [1])
- remove 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
  (from upstream, see [2])

[1] https://github.com/eudev-project/eudev/releases/tag/v3.3.1
[2] https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 ...util.c-add-missing-import-linux-fs.h.patch | 44 -------------------
 package/eudev/eudev.hash                      |  2 +-
 package/eudev/eudev.mk                        |  2 +-
 3 files changed, 2 insertions(+), 46 deletions(-)
 delete mode 100644 package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch

diff --git a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
deleted file mode 100644
index 9241f19c59..0000000000
--- a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 8c4317c7b76e15aa18f0c80678179599aedaad08 Mon Sep 17 00:00:00 2001
-From: Fiona Klute <fiona.klute@gmx.de>
-Date: Thu, 19 Nov 2026 21:43:53 +0100
-Subject: [PATCH] blockdev-util.c: add missing import linux/fs.h
-
-In Buildroot tests using toolchains with kernel headers 5.10 (glibc,
-musl, uclibc alike) building eudev fails with:
-
-blockdev-util.c: In function 'blockdev_get_sector_size':
-blockdev-util.c:199:23: error: 'BLKSSZGET' undeclared (first use in this function)
-  199 |         if (ioctl(fd, BLKSSZGET, &ssz) < 0)
-      |                       ^~~~~~~~~
-blockdev-util.c:199:23: note: each undeclared identifier is reported only once for each function it appears in
-
-BLKSSZGET is defined in linux/fs.h. The missing import is masked if
-linux/btrfs.h is available, because it imports linux/fs.h in
-turn. Except with kernel headers <= 6.1 [1], where linux/btrfs.h does
-not import linux/fs.h.
-
-Systemd's src/shared/blockdev-util.c imports linux/fs.h, too.
-
-[1] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/include/uapi/linux/btrfs.h?h=v6.1.192
-
-Upstream: https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08.patch
-Signed-off-by: Peter Seiderer <ps.report@gmx.net>
----
- src/udev/blockdev-util.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/udev/blockdev-util.c b/src/udev/blockdev-util.c
-index 823b0dc5c..fc9355143 100644
---- a/src/udev/blockdev-util.c
-+++ b/src/udev/blockdev-util.c
-@@ -5,6 +5,7 @@
- #include <fcntl.h>
- #include <limits.h>
- #include <linux/blkpg.h>
-+#include <linux/fs.h>
- #include <stdio.h>
- #include <string.h>
- #include <sys/ioctl.h>
--- 
-2.56.1
-
diff --git a/package/eudev/eudev.hash b/package/eudev/eudev.hash
index 58aa19b695..01118be832 100644
--- a/package/eudev/eudev.hash
+++ b/package/eudev/eudev.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  8fba6e4f49ea4b1938828a3c2e7cc48874816c68621386e527076b6477f5d6ef  eudev-3.3.0.tar.gz
+sha256  4d43e291ae0bd4dae220742425f05726a374f4db105875160ae07fc8784d61c9  eudev-3.3.1.tar.gz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
index 4510536eaf..93beaa905d 100644
--- a/package/eudev/eudev.mk
+++ b/package/eudev/eudev.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-EUDEV_VERSION = 3.3.0
+EUDEV_VERSION = 3.3.1
 EUDEV_SITE = https://github.com/eudev-project/eudev/releases/download/v$(EUDEV_VERSION)
 EUDEV_LICENSE = GPL-2.0+ (programs), LGPL-2.1+ (libraries)
 EUDEV_LICENSE_FILES = COPYING
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
