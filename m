Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A9D606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D6M5eKGL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M6axe7ZV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E1996F7C8;
	Wed,  9 Dec 2026 18:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yjBRzHzckN7T; Wed,  9 Dec 2026 18:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF83A60D4F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842069;
	b=Kg9WUTtdck8V+QjQQeTyU/VH91gKB/PdYmsHTiNISk2K9Zi/pYWMxjIXSBfJD9v7yoXD
	 PPiWfoM488j/ZwkE7UOKYpJeku1VJZeaB/H5hkIh6FDiVOcw3s6ByuMLlQeHyCG3Tmcgf
	 djb3q07mR4bKR2GuLFwjg61u75DiVRKDRDkTw9QW6RyqyfwvTZ98BmcnX8Ynn/mJPqFER
	 +xDA6zjiZ1ZdskYeK4bgrpsiIWPYPzV5Sbb4AQ66q/tzGY1gUMk2Mbg6pol7ZsSkSochG
	 hUXdssze+XU/+rvZTTU3uzfJUacf5NgUWSrM+WsHBaz9qa8NjFGY0tPihfn6KBnGuHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=A958mu3TC6hgIDPISFLtljN1K42RoGD6sYQI9cr44to=;
	b=fb4hb3DGFIYflG4NZtbiUfgPX20dnUwDlLbjlFKr5yA1H252d1jWKBuj5TgSorsAmFxZ
	 BSDvQby8rzualelEF5QXBHfT44IVzXq4X+0wp+cS4NHKQTjaowiOFTgwAwWH4ACzNy9VU
	 XJJltDvzZs/n+TLT71cCQ6y+bE8s4S1yT3FVzmX6koyEtSGDS0KHs0169MFDBoSJq9sZ4
	 p7N2FZex3Z8LwemsD/LcPar7F9IezBMIU8DI+LBRMWLe5YVRz7A/BL6+tckF8BVAshxmw
	 u2qC3+UArWy7kBfJYaQ+c3wJp9CSwqMS2cOVG9Asebfb0rku+yqd18ZiiExF2/Gqzsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M6axe7ZV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842069;
	bh=A958mu3TC6hgIDPISFLtljN1K42RoGD6sYQI9cr44to=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D6M5eKGLCrZ5zD77YnWq+KPyMZbsEz/Zj2XZuv7YZ8DbhZdKNS0rP9UYg/GNtxGU6
	 Hfa/DiOvpDmIUglZi5BSrs5A+jXS/t/inbKGjc3fDDskNn7xOB5ituMTAf+h3m4tY5
	 vRGs03l9s2dQ0HS9WY1knhcR6qtzq1re9OvL+FGcR5HgvcUt1ePELdcPN9iQ7VqAZ1
	 hn06vMzyU10knFNdow2t3rMz+Cc/axkY+8KnTaAYy8u4+8iUs6C4VRitK/UDu7rLjM
	 RjBspa2aQDe4MvdQx3iRCe9oD2DGAVaEi65niq87KQYp6OBNT2Uqzei6Y/zsoecEMm
	 5aBxg4pVQQH5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF83A60D4F;
	Wed,  9 Dec 2026 18:47:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C39571BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B03BD6FA35
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lbJGMlCXDXCc for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1491F6F97F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=M6axe7ZV
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1491F6F97F
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:25 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhHxZK5G2DgZbMhHx8XgQ; Wed, 09 Dec 2026 19:47:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842043; bh=EKvvdooV2Kk2wGsMRmOBzTrcNAGypOe88bydmOGp6Lc=;
 h=From:To:Subject:Date:MIME-Version;
 b=M6axe7ZVe4rxw0DITVBy1zTLTGqSciEPjHu0t8SzYQ4xQB6E1G0eYI4kZRdKNa/Br
 L+64dxoPtdzsDw1fjtj3JW29h/Aejr7RJwOjzksv44k0oBrFbnpyOG6eXHfqxvrTiC
 JkyOEBbQaLtd+OB3RHYH+xSpflRNqGPuwvuhn0rBEA+JXsg0TQEsADfaSexQYaxe7g
 iApHLrbxPo2ADDWOki2UGwnE6Rh0BeXE8cCz2uHrWo2CW2g9vdOniMVjX5Af+Che/M
 +fmWdzpw6CoxK5A3VqTWWL0wexw/j7gVEdFB6Wk8UwVytUPl8A7nncc7fU37M/95ck
 gDCcp+TsW6fEA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:47:16 +0100
Message-ID: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMkfJInbjfK7ewCD9KrgFYoZCPUu1r9U/PzjLxAqI3/CUMeT9884A+oohf9pdrXVp6tHY7KoT4poqHjpZcdVYEtEkgAMGoJcncl/XS+yQARzVireW0Rv
 eDph7kLbX+QJ3+M+E155/jyOz6+KThn3h2U7XcnKGu8b+APAl4sYkcHTJAyliLS1il9/po7lJAgaAnzN1Mi5P4XKWBZ392l5WTwHSgfGO1sOME9c8K2Dew5X
 lt16jxBbjdcVZ7cUa2N6n4UMB6M3rZLTaizO1yf5Vq6il3g5w2ylHtSXhnuZNA6W
Subject: [Buildroot] [PATCH 1/5] package/dahdi-linux: fix build with Linux
 >= 6.11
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Linux 6.11, <linux/minmax.h> defines a MAX() macro, which
conflicts with the local MAX definitions in some drivers. The
redefinition is an error when the kernel has CONFIG_WERROR=y, which is
the case for the x86 defconfigs:

wctdm.c:626:13: error: 'MAX' redefined [-Werror]
  626 |     #define MAX 6000 /* attempts */

Backport the upstream commit that renames them to MAX_ATTEMPTS.

Fixes:
https://autobuild.buildroot.org/results/886/8861a033df64d27b9f39412f0a065021c59c90f1
https://autobuild.buildroot.org/results/61c/61ce7208b1f23e13f23c9d4e4b8358fa36cf2af7

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...AX-definition-to-avoid-macro-naming-.patch | 96 +++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch

diff --git a/package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch b/package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
new file mode 100644
index 0000000000..87143a8850
--- /dev/null
+++ b/package/dahdi-linux/0007-drivers-Rename-MAX-definition-to-avoid-macro-naming-.patch
@@ -0,0 +1,96 @@
+From 9118246da8a8c28259a501b3d2ac2bf6a96c5569 Mon Sep 17 00:00:00 2001
+From: InterLinked1 <24227567+InterLinked1@users.noreply.github.com>
+Date: Sun, 22 Sep 2024 16:34:05 -0400
+Subject: [PATCH] drivers: Rename MAX definition to avoid macro naming
+ conflict.
+
+MAX can already be defined by the kernel headers and cause
+compilation failure due to the redefinition, so use
+MAX_ATTEMPTS to a more descriptive and non-conflicting name.
+
+Resolves: #61
+
+Upstream: https://github.com/asterisk/dahdi-linux/commit/b821026c73588e927ae882f904642c2103781395
+[Giulio: drop the opvxa1200 hunk, this driver is not in 3.3.0]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ drivers/dahdi/wcaxx-base.c      | 6 +++---
+ drivers/dahdi/wctdm.c           | 6 +++---
+ drivers/dahdi/wctdm24xxp/base.c | 6 +++---
+ 3 files changed, 9 insertions(+), 9 deletions(-)
+
+diff --git a/drivers/dahdi/wcaxx-base.c b/drivers/dahdi/wcaxx-base.c
+index eacfdda..0a562e4 100644
+--- a/drivers/dahdi/wcaxx-base.c
++++ b/drivers/dahdi/wcaxx-base.c
+@@ -1061,16 +1061,16 @@ static int wait_access(struct wcaxx *wc, struct wcaxx_module *const mod)
+ 	unsigned char data = 0;
+ 	int count = 0;
+ 
+-	#define MAX 10 /* attempts */
++	#define MAX_ATTEMPTS 10 /* attempts */
+ 
+ 	/* Wait for indirect access */
+-	while (count++ < MAX) {
++	while (count++ < MAX_ATTEMPTS) {
+ 		data = wcaxx_getreg(wc, mod, I_STATUS);
+ 		if (!data)
+ 			return 0;
+ 	}
+ 
+-	if (count > (MAX-1)) {
++	if (count > (MAX_ATTEMPTS-1)) {
+ 		dev_notice(&wc->xb.pdev->dev,
+ 			   " ##### Loop error (%02x) #####\n", data);
+ 	}
+diff --git a/drivers/dahdi/wctdm.c b/drivers/dahdi/wctdm.c
+index 26e3e7a..6b8d000 100644
+--- a/drivers/dahdi/wctdm.c
++++ b/drivers/dahdi/wctdm.c
+@@ -623,11 +623,11 @@ static int __wait_access(struct wctdm *wc, int card)
+     unsigned char data = 0;
+     int count = 0;
+ 
+-    #define MAX 6000 /* attempts */
++    #define MAX_ATTEMPTS 6000 /* attempts */
+ 
+ 
+     /* Wait for indirect access */
+-    while (count++ < MAX)
++    while (count++ < MAX_ATTEMPTS)
+ 	 {
+ 		data = __wctdm_getreg(wc, card, I_STATUS);
+ 
+@@ -636,7 +636,7 @@ static int __wait_access(struct wctdm *wc, int card)
+ 
+ 	 }
+ 
+-    if(count > (MAX-1)) printk(KERN_NOTICE " ##### Loop error (%02x) #####\n", data);
++    if(count > (MAX_ATTEMPTS-1)) printk(KERN_NOTICE " ##### Loop error (%02x) #####\n", data);
+ 
+ 	return 0;
+ }
+diff --git a/drivers/dahdi/wctdm24xxp/base.c b/drivers/dahdi/wctdm24xxp/base.c
+index 1c3e2e0..4b89cb6 100644
+--- a/drivers/dahdi/wctdm24xxp/base.c
++++ b/drivers/dahdi/wctdm24xxp/base.c
+@@ -1511,16 +1511,16 @@ static int wait_access(struct wctdm *wc, struct wctdm_module *const mod)
+ 	unsigned char data = 0;
+ 	int count = 0;
+ 
+-	#define MAX 10 /* attempts */
++	#define MAX_ATTEMPTS 10 /* attempts */
+ 
+ 	/* Wait for indirect access */
+-	while (count++ < MAX) {
++	while (count++ < MAX_ATTEMPTS) {
+ 		data = wctdm_getreg(wc, mod, I_STATUS);
+ 		if (!data)
+ 			return 0;
+ 	}
+ 
+-	if (count > (MAX-1)) {
++	if (count > (MAX_ATTEMPTS-1)) {
+ 		dev_notice(&wc->vb.pdev->dev,
+ 			   " ##### Loop error (%02x) #####\n", data);
+ 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
