Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D68606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZYgfnaLK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kxrN4tY+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A613C80E7C;
	Thu, 24 Dec 2026 18:00:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ACmoNDGWem3L; Thu, 24 Dec 2026 18:00:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CFB4D80E45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135254;
	b=F+X1hK6xSFXOig1G24qPkgOIn3Ws3+P9c36TiYBiQxLTebaabzA+KXj66/S/ksnf/u8+
	 YCWhs1jyqEdh5KFEv0hIX8ozMi68U0xVLbx6RHKPkTvRWOodF8sigO7jb1gt5nVKkSBeX
	 fIJs1t/ssOAXpivEy51n7CCHcqyaXFrbOPKkEDy5lBD8KLethJmmSkDJU7liRKj1wqMOg
	 LA4xvblPzU07r4LCVyFGh1Xg0s4ycWRPUas0YCr9yE5AqhedpnRLnklDrtz9E1W39RIQF
	 HcfJKr94OXiSV6wVizX8wtVEgXRa5F1aNtKSu7P+QFEQCFhA03pay+lW9OTPo1Dq1QA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=t9xWfKPBI5g7bzj6UYphLCgRcpXs5BojVF4410EEp3M=;
	b=Ux3/HDdFZNLsNyT3p9xoKI5FxH9MzogGEg8LklrYRBPTFZbZgMT+/qHX0Jy5r2AWMA5t
	 pnx3wUijRVUAEppVLtVsrtWYthkGwcyyw3i+tdilWs6I1eWIC3qmdOJ3TW/PdoovV6KtP
	 QvXnPONfSd/QC35tVdjvLs/UzEM59kKnP7DpBfztW1hoYuTEWHR+Spqo5qxwr0JnwIgfa
	 i+XZzZjWMZG2zW0iN1hVNAnsSVSH5ia+weqL4QtMxOQGtyUN8BbWbni8WfG/P8HBy9MMH
	 dQNglXqjvTU3lzAuicIGXRVCX6rX+8dJZKLaocREyptpdRPzs1Gg1BV1L6rPjnCL0XA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135254;
	bh=t9xWfKPBI5g7bzj6UYphLCgRcpXs5BojVF4410EEp3M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZYgfnaLKqnLzPTQpnl/qJVzR7Lk5EiWbNzPjGQ72SfuE3ajqg+eDtxqc3OjI6zLZc
	 1mFbcqDArPIDk3tMVs+1GAstXEnavAZod2+wEsF4ti98TrTXCBjDRg2X+/cVB5hAFk
	 NTaOkfQCPUdL5TbrI64FzqP4A4XamEMYcAhayxZQlCjk4wMCigqvXrZPMH4yrCvtVa
	 KZlvPxJhuHfIUz5dWrdHL5bvZYKvF+x2BoysWKfvB115GtlngFdgU1njZbmwHNwVBw
	 djW7WeZmZ6dBeevhUmdh2iIkS4Qffhe6Uq83k8HSKBV97W2oM9ehsrp46d9xSord9e
	 YMDcNZQ/auoMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFB4D80E45;
	Thu, 24 Dec 2026 18:00:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 14FC42F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 116924074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gtxSLTnVIfbJ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD07C408A5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kxrN4tY+
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD07C408A5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7MxReaZFTWRgn7MxBSLq; Thu, 24 Dec 2026 19:00:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135244; bh=ys5VDaxCLYSmOXwFT3zAJvcHjqVRi1LGgb8YKK4IXUI=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=kxrN4tY+D2Zh3QtIJMjJgOm8ALrof+CVsPJUWGVCIgBh77BKI2mDNmzvqrg/PZzIH
 8Eu5LlgDgCraj8W4UPoHkLl8xBzcHomd3nMBq5lIK6p5uSzcr+1jPZn9O+CMQQUx6o
 AWD71xkvqnKZiN5gwkKAr1CwNnB2m6jt+l0b1wOWrWEbMV1GzFtfjJBXjmOk7ReO+2
 jBA++ABHE2R/YboqNQUhp/qEAC8YqaiOKSNG4i16mEI8CIDPYmUBqfWKpjhkv5cnZ4
 82SWXCxY6iXHydkqMpL69I/DY9Mc6agbAjRos9IzdduPjx/oapFicMCF+afdNb9Udf
 fNKlLpY8Rniag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Waldemar Brodkorb <wbx@uclibc-ng.org>
Date: Thu, 24 Dec 2026 19:00:44 +0100
Message-ID: <179813524464.2708924.15496640122527653136.br-v2-5@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIMmTwpsW7CZjxq/IyoMe6vTcG7tEqvBtpACGDgKTrXaWdQz73zd/QA4JX6FKrmH5y/8UCZ4TlptPSVMmXwaaYu6AHvC+lTcfjH8ndP+WV382zG3BuPl
 fSZsRBuRnhhh0eCB4Fm0clAc61U8D22g2eOzBRuNnu+Q8bwcVFNsb0Av+G1+WH0GvNYbuGtlqX8wr1/N4fgKfzZHtajMhuTgR+QSSIZtFSiPFJQhWL30o78N
 lgRNrZgZvug7YPVLTiirGzY6VKRlF0qWFGrdQQ4Sxm5ywVtkItxvtX43khhrarutsXtkktbsNjLifMGr4AR/BQ==
Subject: [Buildroot] [PATCH v2] package/tinyproxy: work around late
 _GNU_SOURCE with older uClibc-ng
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng 1.0.60 includes 63e630f4007b, which guards copy_file_range()
with __USE_GNU. External toolchains using 1.0.59 still expose the
prototype without off_t when loop.c defines _GNU_SOURCE too late.

Include common.h first until those toolchains are retired.

Fixes: https://autobuild.buildroot.org/results/29dc13130a0682c5c0c65bf4b1241d8b3a968371
Fixes: 32ca386dab8c ("package/tinyproxy: bump to version 1.11.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Document the uClibc-ng fix and when to drop the workaround.
  The Bootlin AArch64 toolchain tested here still uses 1.0.59.

https://patchwork.buildroot.org/project/buildroot/patch/0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com/

 ...include-config-before-system-headers.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/tinyproxy/0002-loop-include-config-before-system-headers.patch

diff --git a/package/tinyproxy/0002-loop-include-config-before-system-headers.patch b/package/tinyproxy/0002-loop-include-config-before-system-headers.patch
new file mode 100644
index 0000000000..2146c8cdcc
--- /dev/null
+++ b/package/tinyproxy/0002-loop-include-config-before-system-headers.patch
@@ -0,0 +1,30 @@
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
+Upstream: Workaround for external toolchains, drop when supported
+    uClibc-ng toolchains include 63e630f4007b (v1.0.60).
+    https://github.com/tinyproxy/tinyproxy/pull/675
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
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
