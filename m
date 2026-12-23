Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2E606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O3iKpv9P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AXEOdM8j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE18360B30;
	Wed, 23 Dec 2026 11:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9v0PtL0JRgLU; Wed, 23 Dec 2026 11:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7DE860B39
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024664;
	b=pin+/2KWVRHVQ3e44SOwkln49iSdIWmzpUXrA0hfgIX64iSSML+ueQXOQ1c7LKORH66l
	 a/T3++y9G3oUBfCm3pPDjOe8jJHeuZqYPA6xEKLgEeUKHmc74gDEKPIg4CS4lCnMDmSVS
	 nT9ZPJAmv/oq5QqQX2F0hE33lyBMur1pFqlUEC6LPWJmzSQXSOdTGe81e6o+Fzhm0KNxO
	 6vpihLRVcyPYb8wAI+9l5ThwBfXNIi98oQvRa1jFj4VtF7uZ4ZkSMjKO+T/UVnNbcx7Pt
	 LRfpMzVZp5rgRlWouLBdT1a+jNgY03Ja24fys/asyp0HMjodciS0KS2rp9YmyOi8bOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=W9JpcizyLIAG26Ff1WkaY/aTSk1mpM905P3FGMpZdf4=;
	b=CQHXjWQxxApUSvcPO2xfIlto6iO4ZlYVnY9IuTFGtghfSpYVE/FilSK+ZVRonqMmr0qo
	 EqBN7azBee9ZlSvPJaCkYRwR7iVBG5QIC5Y+d/4X2oDCFLKRee4Brrq9vb690Vo4Ej/07
	 dcuweTIR3sXv/9Pm6U4L84L5PKPdm+4DytvTiM6KmWDLTlW1d8sVu+S2BRyp52QEABFNm
	 oE0zy8cHg78d5gVrkUYj4Ue/XwG8SMQBvWPaGPJIFik6zVjSgPYo1vg3+E0aLZU+O14As
	 pWXEGuQ7vgyaQaO7VGrChGGwT+/hP53TrO9+ACDhvYTD7Qws3jb7MBTRqyVGcEEJ4Iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AXEOdM8j;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024664;
	bh=W9JpcizyLIAG26Ff1WkaY/aTSk1mpM905P3FGMpZdf4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O3iKpv9PyOc4qKloplC9MXv0foA/B6PmiN9UKQf5l+KjGABu6YGy15Q59GiZ6SQGu
	 Tkjl8mOOsf6UAIZsLBsRT54I8jKQlXd/Cs1+JQfZemJcS2Jj60bOMiBYWsjHijI5J4
	 zC2eD4nc59gXYCVn5qTc8Y9g5WrPtlSbfWqQVhwkVpTG5oopK5FiuAESAZl8RPE7c5
	 2enm3sAqv25+Eq5ZF1fa/myzKlKvjnUwdcC79GkgnLpnbUJ8zEGxG/nJpYCamOFrEA
	 zJYOau/hwF0N+9SH5oFB05QYBEstPgPdgKf6TveDBapotU8ZRiuInxD47n7Wq7hraq
	 jzFzPfl4H1gCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7DE860B39;
	Wed, 23 Dec 2026 11:17:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A9FF352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 207686063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PYhjO_zQq49f for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B893B60AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AXEOdM8j
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B893B60AEA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:38 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLfxTeVDV5J9gKLhxEgSP; Wed, 23 Dec 2026 12:17:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024657; bh=6dIfYgkAjq5+PLb5oOTxYh3rT4l2UuRw+4jPncBcNpo=;
 h=From:To:Subject:Date:MIME-Version;
 b=AXEOdM8jwzhIgLR140SjLiJr5cTjcOHm1fmQtM4+zjfJgsln4Gad2LYazOv/m1F2S
 mdQxP1Cfc5wVR0TIXCS0zxXGWrR+NDbXFdD//h0wUyI0b7cgU323PEq4RYeR6VGcK0
 fm7NBJ3mWxE0PVckfdLeLTU8Qu946/6EVxogeFLQ9vPwaEjJ4rSRK5BXmlwHPH/Mb1
 /fTcx2Z21kNl5j/yL3yZTrTa5qpnmIfOuWuenKgRlf6PXnPN6j6ymAzJJGPSHhh7h/
 ADF020LCS3aF/rtVm/C3IyuZDCPtijUQXe53mIEBqgPPbnBjIUwfZSuuTMNeUZOYpx
 JRF+ENJlHhL4Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jean Burgat <jeanburgat33@gmail.com>
Date: Wed, 23 Dec 2026 12:17:27 +0100
Message-ID: <e454c4e414573a5f5980ab867120d04fd3e3a59e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKrXpM5YPIE8v35bA5XJF4SsPxXnh8jr0Dj+QMX7Zqn0WzQcWDFH9RERAmUYZPYap9cui3/UCNqFbbLb9u5Gv+h89TjJXxptaFtIlwvS9BB/iuGmMNvc
 A9AAyLlJmcutUISoX+PLALw7QgBSaNd7nW0ikLym5I/l7OhPl2dd4QhAzNRQvLJWuwiHTgml7auSdCuglV8CLnmn15WUkx6ts5O60FUk1VrGuXFo2klh3wur
 v456mrQXhtHkZwYbpkAcR/kcMlrO5UhDfLbeef6AIXg=
Subject: [Buildroot] [PATCH 7/9] package/openfpgaloader: fix build with
 uClibc-ng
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

The bswap_32 macro expands to __bswap_32, which conflicts with the
inline function already provided by uClibc-ng. Rename the local helper
in the Gowin driver.

Fixes:
https://autobuild.buildroot.org/results/9c799549bbfaf3042a0b7bb134bba76d3a065740

Fixes: bdccb251a2d6 ("package/openfpgaloader: bump version to 1.0.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...0002-gowin-avoid-bswap-32-name-clash.patch | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 package/openfpgaloader/0002-gowin-avoid-bswap-32-name-clash.patch

diff --git a/package/openfpgaloader/0002-gowin-avoid-bswap-32-name-clash.patch b/package/openfpgaloader/0002-gowin-avoid-bswap-32-name-clash.patch
new file mode 100644
index 0000000000..c2a670d8a5
--- /dev/null
+++ b/package/openfpgaloader/0002-gowin-avoid-bswap-32-name-clash.patch
@@ -0,0 +1,39 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 20:44:16 +0100
+Subject: [PATCH] gowin: avoid a name clash with bswap_32
+
+On uClibc-ng bswap_32 can expand to __bswap_32, which is already
+defined by the system headers. Use a private name for the local helper.
+
+Upstream: https://github.com/trabucayre/openFPGALoader/pull/794
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/gowin.cpp | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/gowin.cpp b/src/gowin.cpp
+index 1383494..53195ca 100644
+--- a/src/gowin.cpp
++++ b/src/gowin.cpp
+@@ -578,7 +578,7 @@ bool Gowin::pollFlag(uint32_t mask, uint32_t value)
+ 	return true;
+ }
+ 
+-inline uint32_t bswap_32(uint32_t x)
++static inline uint32_t gowin_bswap_32(uint32_t x)
+ {
+ 	return  ((x << 24) & 0xff000000) |
+ 		((x <<  8) & 0x00ff0000) |
+@@ -734,7 +734,7 @@ bool Gowin::writeFLASH(uint32_t page, const uint8_t *data, int length, bool inve
+ 		sendClkUs(16);
+ 		for (int y = 0; y < 64; ++y) {
+ 			memcpy(&w, &xpage[y * 4], 4);
+-			w = bswap_32(w);
++			w = gowin_bswap_32(w);
+ 			_jtag->shiftDR((uint8_t *)&w, nullptr, 32);
+ 			sendClkUs((is_gw1n1) ? 32 : 16);
+ 		}
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
