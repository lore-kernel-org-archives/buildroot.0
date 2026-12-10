Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE501606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gGpcIprg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PLZjRWmz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E6B260AB6;
	Thu, 10 Dec 2026 14:09:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U6cZkn2PkNji; Thu, 10 Dec 2026 14:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C68C6608C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911753;
	b=aBn0ssleoZKpeeXdHKXkexHXdAcnFBteSizEJU7Mh9EyN02uWvHfpF4j7cRQ6iHSUMdH
	 bAjLZXfmDl+hOi376EVPz1L5hm7k9IOdSkqv4H/7uk/MYCnaG5qD0UdORp6to8W83r4Q7
	 6TpkHP4NMQgx9LpNMLZKMvVAdNaCXvUnaqZTcJavlFzJCJmkCJJE256cTF6eYm7fkrjpH
	 RNqhDSe+YhvqcMjMBVA6qPUjaZwWM97gUsWv1hpO/FEqTV3s8sa8zv/9g2aFirOAG52ts
	 uNeMDHjgCr9V8TvQkRUgNXySPgbAwBk1E2xlxij3GasCCip2+h5g75mZpnrFCxOQSwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gjxEol9oQtQkOQbYJEQ2eWZXIJ73B4Lq74mT/elOi4Y=;
	b=JWeZJpS7cvRDgWezgHrFSRwCK4zGlOraUG45pWvhYfgvzsA98RR2uufSG0JxU9+6oVG7
	 qF5pk1RsXvG9h15AYZL6ZnklSqY2yNFMcv4aUgtrk4pPNWQAfCDgFjPpXe1zdxlhPc/On
	 g2jJ+aEyGbIlUEIlkgJNYy3g5RLcc9P6o/g406GxUA5RVCaSRZ0G2VKmEnF2RP1czEdYW
	 KKCjrDuVjNmDcnaF9wrg5gVbIc7RZXPUjYcgxL4uDTBDTNVb8dlHnulBYJ6Ox/yP8IHXj
	 be4RgcHDpODrTsifctTmYUPJI2TWCd9fFXmXSua+/TEqvEU+sGwGPZVLVFXfIJn66Aw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PLZjRWmz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911753;
	bh=gjxEol9oQtQkOQbYJEQ2eWZXIJ73B4Lq74mT/elOi4Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gGpcIprgu8ydldvG8u2JHUL9I0YsCl1H9GTP8GDjJznbeepuXpLIZSs9HBtC+goWX
	 kLW1vQxp+rxolAOBzFHGRJFOJATnbkDstxURfL5nPq1f276A3ljpXX23nlHrSe878C
	 xSYjdzveYwMdQnte6L5MA9srezNU7bCluZiCy+5dNcBMzR8JAvMoZOrA0BtH2bZJXX
	 shH6iErNnBhezIV4PfZP5SG+NRhpzf+CGKgyPJ53bdsw/Xo4Nd3giXwIdoPJJ+Kgjz
	 44tovrH4Q7e86NnvKD5PaZG/oGyM0gv1Dayvb3f9un98cQfmjy/9bbMks9Hlxp68c+
	 kpMqNsNlE6JFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C68C6608C7;
	Thu, 10 Dec 2026 14:09:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 316BB325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 17DBA608BB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9BwWw6u0zST3 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5E2F608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PLZjRWmz
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5E2F608C7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepXxcoov6VShbepXxX6td; Thu, 10 Dec 2026 15:09:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911747; bh=l7QtkuA22YfAlwMcS4ehUKofCr9D5g2PtJ+vIm+063k=;
 h=From:To:Subject:Date:MIME-Version;
 b=PLZjRWmztLbOfGLYll4W6qZFai4rqOilI4Vy1IP0klLRsYXOKVU41K4k42F586lXO
 kEebFuCci3Coat7nURjo3e7BN47bi5pq9hWpRLkQWvLehom03dQSf10Z9OUPdphKFj
 Ae5GJD/JaidDoWlb18V8bC58SOXns7Z3Zun+dL8lP/KOcfq/tGWhN8RqjiNjp5W2lo
 DItsHaA6VKbdGxM5FKpd6ydS06K2ACZ1YRRYtQTtIp9V3O0FKeg/3vFRwxKWeYt+SO
 hmpc/r7gqLf51XBFOcKLaob+Aap3rK0ZW6pFE81PMTUnc5oh/5Bakpt0de50mPRxkU
 UT9AbfBEZ1E/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: christian@aperture.us,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:07 +0100
Message-ID: <20261210140907.1422283-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140907.1422283-1-giulio.benetti@benettiengineering.com>
References: <20261210140907.1422283-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJCcjyb7/4zv6Zi4ZobV40WVHKwEOXHBf5OMzVhvEL3sF96JUfjL6hXfpevevjBcyhKvsk6FxsNt8ykUUXhHSo6rPWap68JZ9nv3mI3dv/asOTi3rdfG
 sA8rVcvN4rBez6a2g2oBGz3/kDZLi8qXie3gFjVKE40vuFfI0RozNi+EAYU6FCuUhxKY09Kk0dRN3WZRR/9ghrrdPcH4QyRLH+cI7AFYFzhknBIg2SWd7kzs
 q2o9anktfkN3cbDpO2EkFHBc3knbvVA1adWGOliwuSEHBwIsaq/y2Il3cdUkuxOC2iaWaNsDJRMSNyg9E8OAfA==
Subject: [Buildroot] [PATCH v2 2/2] package/batman-adv: fix build with Linux
 6.1.193+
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux 6.1.193 backported commit 39ced19b9e60 ("lib/vsprintf: split
out sprintf() and friends"), so <linux/kernel.h> now includes
<linux/sprintf.h>. The batman-adv compat sprintf.h only uses the real
header from Linux 6.6, otherwise it includes <linux/kernel.h>, which
includes the compat sprintf.h again, already guarded, so snprintf()
ends up undeclared:

bridge_loop_avoidance.c:466:9: error: implicit declaration of function 'snprintf' [-Wimplicit-function-declaration]

Backport the upstream fix, adjusted to 6.1.193: upstream enables the
real header from 6.1.118, but 6.1.118 to 6.1.192 do not provide it.

Fixes: cda7e3bf3dc1 ("{linux, linux-headers}: bump 7.3.x, 6.18.x, 6.12.x, 6.6.x, 6.1.x, 5.15.x, 5.10.x series")
Fixes:
https://autobuild.buildroot.org/results/a75/a75d0ab6028c63abe31426b7c477ef1fbd56f248

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
---
 ...pat-Use-sprintf.h-with-Linux-6.1.193.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch

diff --git a/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch b/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch
new file mode 100644
index 0000000000..0707e6ad2d
--- /dev/null
+++ b/package/batman-adv/0001-batman-adv-compat-Use-sprintf.h-with-Linux-6.1.193.patch
@@ -0,0 +1,33 @@
+From 98aa628bd463f798db4b4764df433298914060fa Mon Sep 17 00:00:00 2001
+From: Sven Eckelmann <sven@narfation.org>
+Date: Fri, 4 Dec 2026 08:57:19 +0100
+Subject: [PATCH] batman-adv: compat: Use sprintf.h with Linux 6.1.193
+
+The commit 817703c8a80f ("lib/vsprintf: split out sprintf() and friends")
+introduced the linux/sprintf.h include and in this process broke the
+batman-adv build because it only expects this header file with Linux 6.6.
+
+Signed-off-by: Sven Eckelmann <sven@narfation.org>
+
+Upstream: https://git.open-mesh.org/batman-adv.git/commit/?id=f01dcf1853256f8b82b8bcf88a63037bc2822cd1
+[Giulio: use 6.1.193 instead of 6.1.118, Linux 6.1.118 to 6.1.192 do
+ not provide linux/sprintf.h]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ compat-include/linux/sprintf.h | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/compat-include/linux/sprintf.h b/compat-include/linux/sprintf.h
+index 40399b7..dcf5958 100644
+--- a/compat-include/linux/sprintf.h
++++ b/compat-include/linux/sprintf.h
+@@ -4,7 +4,8 @@
+ #define _NET_BATMAN_ADV_COMPAT_LINUX_SPRINTF_H_
+ 
+ #include <linux/version.h>
+-#if LINUX_VERSION_IS_GEQ(6, 6, 0)
++#if LINUX_VERSION_IS_GEQ(6, 6, 0) || \
++    (LINUX_VERSION_IS_GEQ(6, 1, 193) && LINUX_VERSION_IS_LESS(6, 2, 0))
+ #include_next <linux/sprintf.h>
+ #else
+ #include <linux/kernel.h>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
