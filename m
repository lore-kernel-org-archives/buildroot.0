Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A17606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nS0ILXJh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aUUeun/0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 952F6608B9;
	Wed, 23 Dec 2026 21:51:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNdxxzQOYOqG; Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9AFAC60B0C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062699;
	b=MevQ/7TXxE4gDFPbDwAsarJld4louqY2RYPJznp5RG10cw2Ubyt3nq6lcaICWaXb3P7p
	 GbANYiz6Vx6N3cGis66OznE4HbzUCHmFzCO7WpT0dLTEEVJvyuv6pDTuzETe5i5n88rhG
	 BeqkIuBe/LCxnVyEx78rXuNcP+JKxbr5ZqHa8D/418ukF+5uy4erAvLqktk7I/t408nix
	 VxCBwHWDxErvIEy5gEh7oqzG3gjcu1y/nYVFIWSXr4wnaRMGxL2IA8GmWFukUl1355Bcm
	 l+kaxia5w9Zd5Vi6+D8BZuT8Xq2pNKpHloAfwNpcWHuAvwHBdwz3YEVBNGK8LskPJ4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062699;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Nh4I7mM1daSkYl29f7QZA5ga4ldo+PAjuhlYOoWxUa4=;
	b=U4UGlZCQLtXaDo08euhi8UpvKEql/mH7vLOn0abJk6blf0FVV3HIfOgOzeoKdverm2Ln
	 A95hlX1AuvKHgTgcqL5ExoeT6djrZp46SQpg0Wnx4QHjxtJotLp1t0tL7j2GwTIrCTRh0
	 R1uP2Rqmr66TX44zMs/VgEddB+HsobYjf32VPcUGfueZkHwXVjXxnz5cFbLVQGzj5mg8H
	 gFVLw7AJUG9RYTeDB8fy3ksrBPaHSqrx+Pts6ZsjcTvQzcvIvRxj/0KMNC0UYPIlBSMbZ
	 jQB48h9oukOWUoj8gSAM/fv97y9vtIhAnF0+Mj5HJ+RpEQorcUYQAMltXpCCiOkuAHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062699;
	bh=Nh4I7mM1daSkYl29f7QZA5ga4ldo+PAjuhlYOoWxUa4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nS0ILXJhNobJadylcjeuGHbMNITNWwpZZ3+96uurlN0o7XAgbM9exgFyYHSRmlFei
	 Mn9NSStX+gTwdFq9C4K5rSY2aYJMRpaHLFWaH6rU0n4n/uwtGviHGJ/2K5ly4hazUV
	 kJb36JeQcsX0o54hz7pu9eT91FIaDIkiM/D3GhpcxhhHF4U2ts9vjsgBOEbO2/ZkEo
	 L2WSWrDY+z46TqG4a7mEMRAcwtlGKLxk+nfCcNvbvLzJVscbVHr8DQA31hR1DQqV36
	 qM/P2zVqlsWwJaUtLTPLUEi8UDygvAbPqw3B+LhAWq/Z6aV+PSeM9JGq0wk/JNz0mW
	 d0XKU+CBQmOxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AFAC60B0C;
	Wed, 23 Dec 2026 21:51:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C459B1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B5AA540B41
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFz9NEEm_OyA for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 768A940AE5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aUUeun/0
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 768A940AE5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:36 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFDxpesRkTaPgUFExQkc0; Wed, 23 Dec 2026 22:51:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062696; bh=XSW6wTSy4YOFLXDIiWMneUMSQW7an1p7Il3C/+MZPqE=;
 h=From:To:Subject:Date:MIME-Version;
 b=aUUeun/0pt3+k4WcRXgic6E/TxpGlGKxPR4MiL9+CmYbnnNOGBNMYi1Q+atA3B3Vt
 UoNeQGtKrBJzqBaGBLYk5SDE2rhaAeIPaDHGCdJBUStNOqtTqaWqKNId+f/o1u5/Uw
 p0REC4iyQIOZGMFuD0gl/1dP+I5VvjXseicyTN+ayJxeMmlMAp8tmxBmCcGfPF9Lh1
 anJUNjjHoeKrb4gt3uCZWZERqwxeMsIogOyrO4icji/pXnaafjUD+WH1SzjcmHGwmN
 ud6OfRd8fF/3Cpz91///5LF15qAS0FA6VGIXiqg1kISuIi2wg5YTGRdIkE2xKhPKV+
 8dcKOAr5zFePw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 22:51:26 +0100
Message-ID: <0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDicWoGwmoxeZa0m3oenVVUU72n2H/363LsYUUfYciZE6A6p6J/UeNspky/HoS1QJg65B3uT+bQR1ForcYncX8YDZWaunXVt77EHgr7B8579it916Eps
 rhpLskdRNTLBq3u5FyFE4Fzj602jV3B3NlHak9d3iBig9SyBiM6RE2KaBPc8xcygjZzlDNu/n1Ug99BiGj4t8+M0lrlazHe7tHhmvsUftgGoNdKz9UW9XFPy
Subject: [Buildroot] [PATCH 02/10] package/tinyproxy: fix build with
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

loop.c includes pthread.h before the configuration header defines
_GNU_SOURCE. This exposes copy_file_range() without the definition
of off_t in unistd.h. Include common.h first so the C library sees
the same feature test macros in all headers.

Fixes:
https://autobuild.buildroot.org/results/29dc13130a0682c5c0c65bf4b1241d8b3a968371

Fixes: 32ca386dab8c ("package/tinyproxy: bump to version 1.11.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...include-config-before-system-headers.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/tinyproxy/0002-loop-include-config-before-system-headers.patch

diff --git a/package/tinyproxy/0002-loop-include-config-before-system-headers.patch b/package/tinyproxy/0002-loop-include-config-before-system-headers.patch
new file mode 100644
index 0000000000..9be27874fe
--- /dev/null
+++ b/package/tinyproxy/0002-loop-include-config-before-system-headers.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:10:15 +0100
+Subject: [PATCH] loop: include common.h before system headers
+
+The configuration header defines _GNU_SOURCE. If pthread.h is
+included first, the C library has already processed its feature
+test macros. On uClibc-ng this leaves off_t undefined when unistd.h
+declares copy_file_range().
+
+Upstream: https://github.com/tinyproxy/tinyproxy/pull/675
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/loop.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/loop.c b/src/loop.c
+index d696760..f77f0d8 100644
+--- a/src/loop.c
++++ b/src/loop.c
+@@ -1,3 +1,4 @@
++#include "common.h"
+ #include <pthread.h>
+ #include <time.h>
+ #include "loop.h"
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
