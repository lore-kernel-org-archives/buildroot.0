Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7B2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tou/5sKV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H/7Jsgdj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 784DE40C64;
	Thu, 24 Dec 2026 00:06:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MPPOuMZlZAsf; Thu, 24 Dec 2026 00:06:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 872C240C7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070761;
	b=BrXrRtuluoJzA1kLdjB/eJf60iu+XmUfJVQE+LR50y0E9vhIvf1JyhUvWegXXAVOtBXY
	 ebHZlmq7F/Olal4CjC2TtjTW6MSDMm3DizHh9OrZPf1CGEZ050B3HpTaWnQhwAx8NHKBJ
	 0GJ86vgo1zOE+DfOIGlO5rv1XxqyJjryT7fkll3/Ihm8jHICe2A6WNp/6+goOLa/KORtb
	 1iQy1CaeOisQEyF6zNuCFM9JRyQu6fjzmk8ZgHZiiDQ5Iqe8mfUNo/g8K/CiPPyHMSIDf
	 7pPtFS45G2+QFL/GFTnBhIAOLd1jI21awrpJlPTmwApa1Ra7FvhIXXUPck2kGCpVa0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ryuADcn3jprj+N6dXwgNXFh4R/i+lCgs3IlMn/mT/Xs=;
	b=QBBK8ZAdRpAPg9kOFshKogYtBjJQzhKEADHlPu4JiOyOcei+DpSVRsZh6uuN84iHpBAC
	 qXY5KtUvT4gV96XCdyR3MweoZU8DIs3JtXTcCNPEoClqGh8ViKNJ+6Y4gE/wijoiDjJQv
	 KhRThl7lnkk0ew9w6RZUzQ/a9DSZ1yq1Zi1qDPdA3QFE07eRzPm52s0DJSIXLEdZ/gIo4
	 K2ePRLXmKbg/DjmXLjPkhBnMls75GdWM8ZEl7jHkp91HysuNwPFSva3kRCe8cbPBaQ7wQ
	 5lwZ/6yXJSycZx+LeQvnor/RMXuGcWC1Lzl90WgWBFadqI0sirE/5JHeD//FOG3ekMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070761;
	bh=ryuADcn3jprj+N6dXwgNXFh4R/i+lCgs3IlMn/mT/Xs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tou/5sKVZY0AEVIP9FeimFdDWvItUAKl6+jGc9trHQDGvKaRjAAK+sfLqta/yXEJn
	 P4OxawK86t4MSyDKr8AmOj0zRTg2w5/o2a/bKZOt11MVGiX3duh6g+vaB2/wnSk6yx
	 a36pHCbROegQO73+gnl8xngHHalklWrYGqsvp3N1SGKgMLG+XozjK1Vd/2cVqyHgOD
	 5Uegs/iHd9Ey5KqW/cX55w67YU4SNC2zVf3ZlLWsHpGPAvHzNu3QuVs8TpXqTVvoBe
	 ZMrJLzZMB0ozGLwMIWQZioECyLZYZNENtS+L+YUZ3wL17cdnoBEW1tdljawaoMolq6
	 o5E3ikLhbqbLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 872C240C7A;
	Thu, 24 Dec 2026 00:06:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C53002A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AAF2C400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PYD0_XQ_fpp7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 86F054008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=H/7Jsgdj
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86F054008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWL9xqBNJkTaPgWLExQvGn; Thu, 24 Dec 2026 01:05:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070756; bh=rbiTI32RNBboqWVi3+kCIKjfixhkScqrFmp0Z4LFZtM=;
 h=From:To:Subject:Date:MIME-Version;
 b=H/7Jsgdj/zQapE2KG7ZkP0jItsdqgmQUP7U9SVTFVixXTvLdF9zb8H+xK0/6J1Oqj
 s5em+f6lS7L+eXrsMIF+4yabrN2OvNbpslh/1m4rcBnX+WLKylL0ExWVfr3eSthuYr
 +8Hn9cFvdyL3WI/1UH9RUqBpynIDGgqsh+17XABa4nUU3rJTbTAziZa4ILv1IPEx84
 gIMYbp+NPq/CJbbECYJe7UWbaMcO3k+BhNPz6X57N1Mx0LvOYP1fjM6NoRNSaYzTY6
 OHXwJJ/zuZ5D0Lmh++2rjwRYiU1BnNkzx/s7AFW0252AjqCYu2nXhYS7qHaK/Cqccg
 wTOKMO+F/ts4A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Thu, 24 Dec 2026 01:05:45 +0100
Message-ID: <0f94a9f76034203001f20422c87c81053c093329.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ2SS6V4g2XMuTJCSb+IcnE2/LNZb5YUaG3zpmueVJ1kbnvzgfz/PY5GagtaYsLDy5ez6dq9Ra9YobX6ESlQkE745XcSlNoVHDMIiZIgU6buSRPIen2u
 5+o+r4Tn5bYEqWet890yROkUpETIo9dswL0lIYIX7MhlCEGDaHVnMqDNlNeVah1eSxhjVSqdDZ5Dd4Xh18ehOtfMyZ60TpE9iDva1trKRqHLkcByHRNRpPFp
 WifhGGC0zifp6wpjbpInw7NHLE190mnu+7lT/uQOI/c=
Subject: [Buildroot] [PATCH 10/10] package/oprofile: fix PowerPC64 build
 with musl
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PowerPC64 event parser introduced with ocount uses MAX_INPUT for its
line buffer. The headers included by op_pe_utils.cpp do not define it on
musl.

Include linux/limits.h explicitly.

Fixes:
https://autobuild.buildroot.org/results/3736d74136dfb33801a6a38144147869d06d6568

Fixes: 8ad6acc02990 ("oprofile: bump to version 0.9.9")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...include-linux-limits.h-for-MAX_INPUT.patch | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 package/oprofile/0005-libpe_utils-include-linux-limits.h-for-MAX_INPUT.patch

diff --git a/package/oprofile/0005-libpe_utils-include-linux-limits.h-for-MAX_INPUT.patch b/package/oprofile/0005-libpe_utils-include-linux-limits.h-for-MAX_INPUT.patch
new file mode 100644
index 0000000000..bfefdd98b5
--- /dev/null
+++ b/package/oprofile/0005-libpe_utils-include-linux-limits.h-for-MAX_INPUT.patch
@@ -0,0 +1,21 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] libpe_utils: include linux/limits.h for MAX_INPUT
+
+The PowerPC64 event parser uses MAX_INPUT for its line buffer.
+Include the Linux header that defines it instead of relying on
+indirect includes, which do not provide it with musl.
+
+Upstream: sent to oprofile-list@lists.sf.net on 2026-12-23, Message-Id <20261223225736.971592-1-giulio.benetti@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/libpe_utils/op_pe_utils.cpp b/libpe_utils/op_pe_utils.cpp
+--- a/libpe_utils/op_pe_utils.cpp
++++ b/libpe_utils/op_pe_utils.cpp
+@@ -11,6 +11,7 @@
+  *
+  */
+ 
++#include <linux/limits.h>
+ #include <linux/perf_event.h>
+ #include <dirent.h>
+ #include <stdio.h>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
