Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C286A606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sb688i14;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XWiR12L2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EB3F80538;
	Thu, 31 Dec 2026 15:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwLtPSqOGLMd; Thu, 31 Dec 2026 15:16:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AAD8A80593
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730195;
	b=rT7pO9MKr4/ACxI4KhRJibMBh9mL5K/KjEUi6Bu1dYn+U8of6AsJmza+vnLimRagO7Fl
	 bu+SW0Xk0+NIcofD8brUsMJJsIj063UTToOORYAt4E4mVhqvW4s3zpUSAWdLzoENgernE
	 kSBkr0qAbYjMYkdzM0feaMEnIkKw2AIbR4h/53dFRmllware1WAaYUVUGgItMYuPR2Pmy
	 u61fmHFM/4s5e+2PL9Fh8xIR2jdbsqsMBMbyz22Q3FmQFKkX8X6GiF5zU7E1A7jZAygsv
	 Kp3oKP5Y9vkKE+M6pWlsGFF1ePt/boVk8hDzJDisBKDjnFgzJt9gZMS3t0n6AvJaPhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=u35Nsx4jQ2j7VDPScnwXFiFyrYAigEe9Wjhp/wpzTGE=;
	b=ZDfPeMfm7QBE/Ke9mbDz5vBLbVMFF2Uk7NMwgvxJSCjqcN0/6gKPiNX7KjWcMnB322eC
	 eI9C6nScYpvgcgWcOA9ttoWFDpV5DMRtb7CQIDlnSb3wLJE8xWvvx5jdDwsZ+UMBC7I1x
	 LWjslJXibznKj1cGiT2TmgfrpKWwMMS3WKUpyy62J3oVCZLRf9uaCqcq3CvOcULJfsZeP
	 d4s87SPF/XKpXtV9oVZVL+kLpZThw/l+kRnYxqz9+n2od0o1z88F7d3EevczNST5J51eV
	 ux/DIORer/yuodkpcveZQNF4Bgrs2GLeIUzGA+ajBEr8Xcy6HxVwg8pQ6K3Lk5XGRPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XWiR12L2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730195;
	bh=u35Nsx4jQ2j7VDPScnwXFiFyrYAigEe9Wjhp/wpzTGE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sb688i145MTgOnYfJnFTjcQjQoBBy+/bWYd1aNJf7yUXQBH75PDp4lmUlKTqbKyjQ
	 JVdRsQha1yhW5YlVvQXIdDr0Xxl0QGg9r7zRTj6fn9ZJVtX2Y3iDPr8FbzGL/TyYzj
	 o/fRPgUijxnYmuYzY4+5ODIIRBILLtB9INYTd5cHQVDWHbAu5O7ftNRsZx3cvaFG0d
	 UvtvqwKbXSd5npWHU7q0My3r3wF+AuwuHlgDupJEZMa9DH9FXwDN0E/Jtj8sIDwoM6
	 tZCHT6ObF7lMhedGAXYbE3UZnmj8C4p/2XILFtb9jUmY2IA7L3rT6k6lYL+Dfkjnlg
	 KcCxEXhd2d/bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAD8A80593;
	Thu, 31 Dec 2026 15:16:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 957E2E95
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 777AD80BAA
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HWJa6ikoo9y6 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4543680BA4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=XWiR12L2
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4543680BA4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jHtDxzhwcLOpzjHtDxPa8e; Thu, 31 Dec 2026 16:16:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798730187; bh=jqDFvurEJtAFBYnwcXY8j2YKIhPRzWdmipjEVPKPGxY=;
 h=From:To:Subject:Date:MIME-Version;
 b=XWiR12L2fPLT4x4MAYkG5DWf2UZQ+VszGcBVSy0rsebbSxZa2i9TUlqo+m5kzj7EH
 MpO6gRgorCzYFt5NCD6/dDKHc+7Qwf7+u56WbcQhJ6iiws7PoKvyJ04nolJF/ge7Hz
 8lCFwkJ75mrTnyMcj9dUI9J0rkpTwQfPXSlJprLt49tHMVAjLIiv0lP4vIF+0HDb6O
 c/kauxRdAWh7jbmB0V5LM4ZJ1o5K+E/wxIDKW6/j9hifvYdL1TT+Uw7AsBX3fM+XKp
 /AdjjXEVSSF/271pTFAEQh+7LHpoJIf/dA8m/YuFqFt0nwlxO+NXWXX6Tt7nRxdTOA
 5EpJ7f9YPFQJA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 16:16:25 +0100
Message-ID: <20261231151626.2497602-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-13-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-13-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD704xjObVv7CUvhABJRHaHrFyGfVbQwvYsSoyD6d9By7Wm35GfN0+wQ73QZAGKVgv0mmNHXpbNa6AMpI627bcaJGABWk1gcoTu9oG1pQO/s2DsAHVyt
 WNEWACGbPJtGKxzh1D/UcXLlqrojuplEgqkWR90wBGZIqaBHsrttRLK/MZR+PTpwu2Evi3pYmJnG6oNUMh9Y9jC1zPOlOJOlNs3m7pWHTGHSsHUXRvMdc4n1
 dLV+moj13vOIkG48jJ3S37jYTLkDVed2fOkxZT6c6rk=
Subject: [Buildroot] [PATCH v2] package/kismet: fix build of the rtladsb v2
 capture tool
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

capture_sdr_rtladsb_v2.c uses stdio functions without including
<stdio.h>. This only works when kismet is built with libwebsockets,
whose header includes it. Without libwebsockets, the build fails:

  capture_sdr_rtladsb_v2.c:143:9: error: implicit declaration of function 'fprintf' [-Wimplicit-function-declaration]
  capture_sdr_rtladsb_v2.c:143:17: error: 'stderr' undeclared (first use in this function)

Backport the upstream commit that adds the missing include.

This capture tool was added in the version we bumped to in February
2025, so 2025.02.x is affected as well.

Fixes:
https://autobuild.buildroot.org/results/32ed268c837efae6be3efad2d9c0af469677706b

Fixes: 65503c219def ("package/kismet: bump to version 52bcb902e36b2df1562cfbe644b113362248d029")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - add the Fixes tag: the problem is there since the bump to 52bcb90,
    2025.02.x is affected (Thomas)
  - fix the explanation: <stdio.h> came from libwebsockets.h, not from
    rtl-sdr.h

 ...ed-stderr.-I-think-rtl-sdr.h-was-imp.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch

diff --git a/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch b/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch
new file mode 100644
index 0000000000..389e053b17
--- /dev/null
+++ b/package/kismet/0001-Patched-undeclared-stderr.-I-think-rtl-sdr.h-was-imp.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: o7-machinehum <ryan.cjw@gmail.com>
+Date: Fri, 23 May 2025 10:58:25 +0200
+Subject: [PATCH] Patched undeclared stderr. I think rtl-sdr.h was importing
+ stdio before.
+
+Upstream: https://github.com/kismetwireless/kismet/commit/ad6987d5f6db8228c8c30d4a164d2e388aa06364
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c b/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
+index c0cd7b5..36b7559 100644
+--- a/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
++++ b/capture_sdr_rtladsb_v2/capture_sdr_rtladsb_v2.c
+@@ -65,7 +65,7 @@
+ #include <sys/stat.h>
+ 
+ #include <stdint.h>
+-
++#include <stdio.h>
+ #include <rtl-sdr.h>
+ 
+ #include "../capture_framework.h"
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
