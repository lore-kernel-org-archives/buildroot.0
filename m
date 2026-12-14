Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52366606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aDO2i1/R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1EABC4050C;
	Mon, 14 Dec 2026 13:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9DhMJIJCZbXE; Mon, 14 Dec 2026 13:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BD724051D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797256177;
	b=jcNIeaWaC95pSiiUhy7R/5pHmBSgyEQaDHEXRKFcbLN58toS9Ee7mRTlFDThx5hV/hYE
	 PDiRMiQsjg3FW/gPPQkokO6Wu9E5mhNDqzR8m86wTcsWvEv7Xyx2T/AmUU7ulWZsyl9Aw
	 0UNEKEm0NOT164Gj74nyhIo4iOiGuZAHAtyhjsa04KfecS+GfU4rwTAzjxlWk74tzmSzg
	 7PIIxOfcOkhTfAKk0fjRdozoRhxenm2V9phb/ud6YUPPuQGlulqZew+TKpBLOONCH90oS
	 b/jz34U8E9zt42E7vc3gzU33rVoW7+7Em8XlwdXcEIIcIUtemrMrk6VrH754pUFQ5Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797256177;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9B1eWn9ZD8oXcnkLnfvfef1Ow4oUAZRF9NS5yU8VAFY=;
	b=owT9oQ1BDMXTjVtwkzo7SxIxEvvC7newL3L3tuJUgAfY/8pIQHKfrpGKiYFCRlHDKrAi
	 e2IUolG4WURtd/jORjaQaZuwKfcZyuDYzSX+teE21SQxR+yrlBLUmB6cFVj/aQW2R3gEP
	 7Nmb3Louo3WF7BjFBGF8G5e/f//ZzyLokPjuw5zIcRI2FJQJzmk9zhI8ePctViV+jQKB9
	 WWD3x5a3PDFRygj4p6uOhF46ThU0LxkGwaqZboR/wRVNFhhFaA4HRec8+5jjZrSjr/Gcw
	 CYxDe7LsiRHj+R7CfmM0uN5xiYrDAzQxNPxA+fGCM5swp45TqkAN28kzGDiUu6yxzpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797256177;
	bh=9B1eWn9ZD8oXcnkLnfvfef1Ow4oUAZRF9NS5yU8VAFY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=aDO2i1/RHDFb10eCBT/cqzALcxdNz6sF6rNaGhLyxF2VgPDpX4E+Xi9Z1/65f96ab
	 /M24ZFvdgC/i/LUMTnSloJXrhWdIDqQ6dnOQLyMcqwY2Qh0BeEEG+ZzmIo26FX0StQ
	 E1VwtWtjVAMB64fyMVvQ1+UErJ2+8WqtHMpan/m4boT9zC7ZUA60MIePMlcBRqH6yQ
	 ON/Y0v7AK5vI0ANRjnsBB8R0VpMIS5lgY4WAYLnhXAQPHhiMmTA3/C8zqeJiCQStIX
	 KOyjifRjJeA7dYSLQaxYlzQvzLFpmSfK3NhhDMCrLXldTe8ZXiTGqD7cGJ1ijjeFcf
	 fixWj3M3dusNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BD724051D;
	Mon, 14 Dec 2026 13:49:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A9921BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:49:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4C7C580DC7
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:49:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7YtwL5Ck7efn for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:49:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 397C080D9F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 397C080D9F
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:49:32 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so447030566b.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 05:49:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256171; x=1797860971;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5i4Akyybc31Tl97BaLmDFHOi0mKXVBMIWiEcZpwcGnM=;
 b=wJFaPV0nCkAvuA7NeMao1MHJUJYXoPCi1+YglIayAHHaykZ4cJgHQ0mTOmINYUB9eL
 2ponm/3uml7ymwIKwfGXOxOO88s4uKAFoD+ARRRf5Ni7bRW2EhKMRlaq4924g1LdpwdL
 sfvCNJKsz8zMA7xMywlymbPx+iwDtDjZmV05weXZFjjlVrFmO5yVLgeAs/f3Ty7G3HMD
 e6soZIFozb6qJ8Bo0AQK512mbqDEteiPUWHjRK6jw4lkLHyKceMnTxSjZY3RJhC5/WMB
 xYxXfdTpRdcYh147KSnsyFzA2xdlGeYVAF9LQRX1s/4vb1bDWjqbykIDdpy2WsVUrUxC
 U8+Q==
X-Gm-Message-State: APuU4Z9XT3Na3c1My4sskDy7sY+KMon2BQ+6qt8uFWCLp+HfPloZRF0y
 pAeCuK4fWLFov3UIf85f3CpZ/bi0t86k2pZpxWcsjfcBoA1qCWhvq/6UuSstiw==
X-Gm-Gg: AZFdTZdbf1y3WnbTiup6Jbst+q2hVUVeyfZkA0w9NsJfMyEIid2JXdoRbz4f2Kju19o
 UTOIf1HlPo/f2LNJBXZxQym+/zmNsQpcrEZ9V8I99fCUKCW5FkyF27bsDz6XXf9GifVmwbtTWEq
 JXUp8Wyubkcjzzl5XCzOTp7gYtRiE3rbcIy/Eee0LVvPEvxbi6mA87vI26oh/fMYYikg7LruYFj
 5V0rTcz4jIZ039kBeDZl/yWzcRJiJ7oSVd8FjQVHzGnXlNKSk/UBbPeL7YuCllSQEO0F9oaCO7w
 ZGiENMPzVrEscvfVGsv5IzvpYPze3zXT73byx5kqpG68knETVR/2Nkj7XlkTqMHCeWme9FAQmy1
 zsamvK868eQtBRy2KOso9Ux/tnwrYKmmQ2CGonT5T8RCjet77Jihi7spA+izy4q+7gbTfBGi2Ri
 XbrBGfwolKGFFLrlyTvyznPMEjo6IvY/PH2yuObCRk8NiyJKZz3H1hhd6yriq6YhI32DlqoqKHH
 8weMnykCqF3GAQO3w+MxhBGWYli0/3oxUJnxvAGLvL/xWui1Mzj6pcn/Ac5d5mV+wXAjEIf93oB
 FGrbzHaj0IVaRaPsg5qbejJMRqvvGkU2Pf4wWF+BQzTiMfnKwY0wtOwgNwOydhOPITQDF+UHz7h
 Igc2kqb/x
X-Received: by 2002:a17:907:948b:b0:c52:4b0a:bd26 with SMTP id
 a640c23a62f3a-c55f3c00e3fmr422679466b.43.1797256170567; 
 Mon, 14 Dec 2026 05:49:30 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5601817e57sm177074266b.83.2026.12.14.05.49.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:49:29 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 14:49:29 +0100
Message-Id: <20261214134929.2966536-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/can-utils: work around GCC >= 15 ICE on
 m68k
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With GCC 15.x (and 16.x), building can-utils for m68k fails with an
internal compiler error in asc2log.c:

asc2log.c: In function 'main':
asc2log.c:963:1: error: insn does not satisfy its constraints:
(insn 874 1693 1692 91 (set (mem:QI (post_inc:SI (reg:SI 8 %a0)) ...)
        (ior:QI (mem:QI (reg:SI 9 %a1) ...)
            (reg:QI 0 %d0 [orig:603 ctmp ] [603]))) ... {iorqi3}
during RTL pass: postreload
asc2log.c:963:1: internal compiler error: in extract_constrain_insn, at recog.cc:2787

It happens at -O2, -O3 and -Os on all 680x0 CPU variants, with or
without stack protection, but not at -O0, -Og or -O1. Disabling the
late-combine pass, which was added in GCC 15, avoids it, so pass
-fno-late-combine-instructions on m68k when GCC >= 15 is used. GCC 14
does not know this option.

The ICE is not the one of GCC PR 122438 (also an m68k
extract_constrain_insn ICE in GCC 15), as -fno-ext-dce does not help
here.

This issue has been present since commit 75891397abe6 ("package/gcc:
add support for GCC 15.x"), which made GCC 15.x available. It
therefore affects 2025.08 and later, including all maintained
branches except 2025.02.x. Since 2026.08, GCC 15.x is the default.

Fixes:
https://autobuild.buildroot.org/results/a89f5b7b040127d239d07c8d8f4b148ec8b418af

Fixes: 75891397abe60dbe3d82a1ec39654ff81d1b1406 ("package/gcc: add support for GCC 15.x")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/can-utils/can-utils.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/can-utils/can-utils.mk b/package/can-utils/can-utils.mk
index fc5170ed9d..cd3192f963 100644
--- a/package/can-utils/can-utils.mk
+++ b/package/can-utils/can-utils.mk
@@ -9,4 +9,12 @@ CAN_UTILS_SITE = $(call github,linux-can,can-utils,v$(CAN_UTILS_VERSION))
 CAN_UTILS_LICENSE = BSD-3-Clause or GPL-2.0
 CAN_UTILS_LICENSE_FILES = LICENSES/BSD-3-Clause LICENSES/GPL-2.0-only.txt
 
+# GCC >= 15 ICEs on m68k in asc2log.c ("insn does not satisfy its
+# constraints", during RTL pass: postreload) due to the late-combine
+# pass
+ifeq ($(BR2_m68k)$(BR2_TOOLCHAIN_GCC_AT_LEAST_15),yy)
+CAN_UTILS_CONF_OPTS += \
+	-DCMAKE_C_FLAGS="$(TARGET_CFLAGS) -fno-late-combine-instructions"
+endif
+
 $(eval $(cmake-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
