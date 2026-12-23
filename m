Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337D2606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rs5lAqFZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Rp/FaDi0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE15D40A88;
	Wed, 23 Dec 2026 11:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iPazd95Stu_T; Wed, 23 Dec 2026 11:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C23CE40656
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024640;
	b=SXHciUdJ2o8qPmUr8C2rDwlWIv89oypIptmFr4l1j6C/67qlu8dBVBS+X/K1JnMYlFGi
	 S0Cu7bIssKGN9xcUnQs0rswm4Iz+m7KNx5/grVR5S7SpAmW6+9bNf/aCbXd0NqZ/8ZbnT
	 6OjQgH79+hihM8qfU/oOaQ9wIQRn2jrCVoMmqvFC7rqJjhbHj/w0U0uPGonOtG2f72mDP
	 H9ATaPNs3t545H2DNVVBsYGPvHIw2jNIJrpVrm5lxDL7C2YVAOR8Hqz3ioH7YIh6y8JjO
	 0EXzf2YyzYejt6Ip1Z8vz2KndapKFO2WojTxhfowL2hADExPtFEX2iMSduwxXpRSKoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4Q3WS4UUxk8xzei6ko3DxBOwoxqR6jyVi7xbnkJ4310=;
	b=XW2PQjGCLlIxaEkxVegS2rRffCRn2HhYwGYOQR6e0fsZgG06xHXGFEEiKEQ63BCNmbuN
	 E+sPY0E+Jglof7K1Vwei0Bvi+eDEgvUVC6NT6cP6ADdlX14yMzcqwdBO8pebufnUsFLg3
	 d0O6fQ4bwuw7iW/0G+pBr3IgsxaWel65I7aOTY7UaK+p/68fLf0rCvarogV2ts67g3LH1
	 CGIrtBXlEHdxzcKndT8g1Z1FqSIlj7ZxXnAPTMjmpICOUqax2z0cWlgkUJdwiaQ+YCe+Y
	 o4auLYXfEeSGd9hUCVBv/O6CUlubOZCfuT2zAsUGjZEkfU/KTObSP3YDzt1tuPYTjFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024640;
	bh=4Q3WS4UUxk8xzei6ko3DxBOwoxqR6jyVi7xbnkJ4310=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rs5lAqFZ+pUUplwVkZ3M92wyidMpirElwGzQHM3/7OIDM8rnhT0XG/r/3DusZ3jdh
	 8cbiYKqXSU1rfMnPzG9g/saDAoVfrIeZgI5ip099ytavPvriZonc9O7c6htLmBspqS
	 WCRs828VBRr4EMvwmlHmTnS73x3+ff+0flIxXfFHxyl5qi5MUvoU/fweXLOdqaywc5
	 ccPNHXSb2cu4XmZvtpURJ9AWRKEf9XlP2wowD+SOj3w9HjTqA7kv/4k6//oObALjce
	 RHoYWFrAUKvTMe0ZGV0LY3h1b/g03z8ndyr2eHhWKUIVhMHH+vi1Sl6HPkfh6XuEC/
	 DybGOjojSrKTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C23CE40656;
	Wed, 23 Dec 2026 11:17:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA6E7352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC6C780B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u7FBaMcHgBxt for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A14C80AFE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Rp/FaDi0
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A14C80AFE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:15 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLJx6LLE6VShgKLJxiPnf; Wed, 23 Dec 2026 12:17:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024634; bh=mIeBiZz8uvgq3Nq9Dya3wZXBLGakv5QfJb6gxgKhEPY=;
 h=From:To:Subject:Date:MIME-Version;
 b=Rp/FaDi0kHm/Ui+q2TfJh00cFprv2mZjY5Di51pi2wfRiF5bQR9c/lny3omYNL0xa
 3OMSCf1YED13k33f5UKwd3/NSJp0bEobsTFQdQ7yL1yZZKR6xeYP1xjhJ1Mm6LjYzF
 k9Y0No27sdWCELuSmpoxhpMQbsBqDudo/MdQ4ZoKu1h6ZIuinVgUyeP+itcIifk273
 Pu0/ygfgLj/jl66R+bRY0oIovXB/LJ5N1gPwjl8uLyfmn1NYVVPyVn6LlxNvtANglI
 /Fgv0uiCINVIx5/d8ppD981vI5tSaNck/uxxYH1hn/9tx3EumVITI9XwwWpU3pcRWS
 sDpeDsWUP+RQg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>,
 Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>
Date: Wed, 23 Dec 2026 12:17:02 +0100
Message-ID: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfANpjN35Fj7uE1QP3YHHjkpwWyiSe1n6clNgLr03FaEiS86ZdqCn+dBHrkMetwGz1/jk5dvEA4ARaC1T4KpRKPb0PJxniK9eqExYCHt2qpPEDRtr//dX
 Je+qpJmiJEZ8i3C0ytW/w5XbML/boq7XIYwpaFmloGEmeiKYhTLKdu4EBd9SGEQ+qv9HGuruVWHo/FpiO5OEzFNGWY5Fy7F5knfcUyv8ou1AdZZ0zzfy2Ql4
 qT+LRhhp6f5pYeBd6mAJA23k0y8Z0oh2cdGGcWD1zaBB0rswETK/E7JAgjbv9bJI3AoP1T/eowLWs+1KOrVfLg==
Subject: [Buildroot] [PATCH 1/9] package/freescale-imx/imx-lib: fix build
 with GCC 15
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

C23 makes bool a keyword, so the typedefs in the HDMI CEC and IPU
headers fail to compile. Backport both the upstream fix and its
follow-up to keep bool available with older compilers.

Fixes:
https://autobuild.buildroot.org/results/50f8780b6b2a9fc4b00951e8466a80532f947cec

Fixes: 75891397abe6 ("package/gcc: add support for GCC 15.x")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../imx-lib/0001-Fix-gcc-15-errors.patch      | 52 +++++++++++++++++++
 ...-include-stdbool-for-older-compilers.patch | 39 ++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 package/freescale-imx/imx-lib/0001-Fix-gcc-15-errors.patch
 create mode 100644 package/freescale-imx/imx-lib/0002-include-stdbool-for-older-compilers.patch

diff --git a/package/freescale-imx/imx-lib/0001-Fix-gcc-15-errors.patch b/package/freescale-imx/imx-lib/0001-Fix-gcc-15-errors.patch
new file mode 100644
index 0000000000..c22b12e681
--- /dev/null
+++ b/package/freescale-imx/imx-lib/0001-Fix-gcc-15-errors.patch
@@ -0,0 +1,52 @@
+From 24e317b5cdc2b78735dfa7d4b2776b587b7a193f Mon Sep 17 00:00:00 2001
+From: Tom Hochstein <tom.hochstein@nxp.com>
+Date: Thu, 12 Jun 2025 13:15:28 -0500
+Subject: [PATCH] Fix gcc 15 errors
+
+Fixes HDMI and IPU headers c23 violations:
+```
+In file included from mxc_hdmi-cec.c:40:
+hdmi-cec.h:54:23: error: 'bool' cannot be defined via 'typedef'
+   54 | typedef unsigned char bool;
+      |                       ^~~~
+hdmi-cec.h:54:23: note: 'bool' is a keyword with '-std=c23' onwards
+hdmi-cec.h:54:1: warning: useless type name in empty declaration
+   54 | typedef unsigned char bool;
+      | ^~~~~~~
+```
+
+Signed-off-by: Tom Hochstein <tom.hochstein@nxp.com>
+Upstream: https://github.com/nxp-imx/imx-lib/commit/24e317b5cdc2b78735dfa7d4b2776b587b7a193f
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ hdmi-cec/hdmi-cec.h | 2 --
+ ipu/ipu.h           | 3 ---
+ 2 files changed, 5 deletions(-)
+
+diff --git a/hdmi-cec/hdmi-cec.h b/hdmi-cec/hdmi-cec.h
+index 7d466c5..2b66208 100644
+--- a/hdmi-cec/hdmi-cec.h
++++ b/hdmi-cec/hdmi-cec.h
+@@ -51,8 +51,6 @@
+ #define false	0
+ #endif
+ 
+-typedef unsigned char bool;
+-
+ /*!
+  * Enumeration of device type.
+  */
+diff --git a/ipu/ipu.h b/ipu/ipu.h
+index 278385c..1a55875 100644
+--- a/ipu/ipu.h
++++ b/ipu/ipu.h
+@@ -30,9 +30,6 @@
+ #ifdef __KERNEL__
+ #include <linux/interrupt.h>
+ #else
+-#ifndef __cplusplus
+-typedef unsigned char bool;
+-#endif
+ #define irqreturn_t int
+ #define dma_addr_t int
+ #define u32 unsigned int
diff --git a/package/freescale-imx/imx-lib/0002-include-stdbool-for-older-compilers.patch b/package/freescale-imx/imx-lib/0002-include-stdbool-for-older-compilers.patch
new file mode 100644
index 0000000000..9b1ee8006a
--- /dev/null
+++ b/package/freescale-imx/imx-lib/0002-include-stdbool-for-older-compilers.patch
@@ -0,0 +1,39 @@
+From 36ac3833badc62bd59eec4c33535c95805da7cd2 Mon Sep 17 00:00:00 2001
+From: Tom Hochstein <tom.hochstein@nxp.com>
+Date: Wed, 18 Jun 2025 07:46:27 -0500
+Subject: [PATCH] fixup! Fix gcc 15 errors
+
+Use `#include <stdbool.h>` for backwards compatibility.
+
+Signed-off-by: Tom Hochstein <tom.hochstein@nxp.com>
+Upstream: https://github.com/nxp-imx/imx-lib/commit/36ac3833badc62bd59eec4c33535c95805da7cd2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ hdmi-cec/mxc_hdmi-cec.c | 1 +
+ ipu/ipu.h               | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/hdmi-cec/mxc_hdmi-cec.c b/hdmi-cec/mxc_hdmi-cec.c
+index 00ce32e..0baf808 100644
+--- a/hdmi-cec/mxc_hdmi-cec.c
++++ b/hdmi-cec/mxc_hdmi-cec.c
+@@ -20,6 +20,7 @@
+  * @ingroup HDMI
+  */
+ 
++#include <stdbool.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <stdint.h>
+diff --git a/ipu/ipu.h b/ipu/ipu.h
+index 1a55875..6ce175b 100644
+--- a/ipu/ipu.h
++++ b/ipu/ipu.h
+@@ -25,6 +25,7 @@
+ #ifndef __ASM_ARCH_IPU_H__
+ #define __ASM_ARCH_IPU_H__
+ 
++#include <stdbool.h>
+ #include <linux/types.h>
+ #include <linux/videodev2.h>
+ #ifdef __KERNEL__
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
