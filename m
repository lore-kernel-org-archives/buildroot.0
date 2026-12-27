Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80AD606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M8RfP9hD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE3224056E;
	Sun, 27 Dec 2026 23:47:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJmQZVC63v0A; Sun, 27 Dec 2026 23:47:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2AC8040586
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798415255;
	b=msLQXULDoB4Y3RxsMHTrHFzbmW+TXzBTXbZgRuWroQDC1cWoOg9qKiZseCDrxndFHAg6
	 QWGo1zw92NKFydH0ZyUuFCAqjGvLKd6DOxdBBRUU/hppJ/H8Cev2yrJG/rDBQideS9il7
	 T0LAp7fNQzFFiDVRVrEM0uE4f2kEscjYm69Pf74REf52ZmkDgJ5lvQakZDJvrfPY/gv2b
	 YekWkOCVocBfp49yfiYDkGe37iql2CQBZjPbli+8GwNutkp7MnURN1sJgurHuHuQovRMd
	 puiOmQR40Jnahkk91Smq+asLI1cjUxolEQfF6b/0PVeo7/XSoEZHAfNbn9JYfxABetg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798415255;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pQTcr+Dm4Ds05O7yAk6La8uDdXOO0u4+dwcPdpW40t4=;
	b=dqlgV0JtGZSYehTLauSCgbMxSssUBp5lff2ALSI1kvo2BXY+Ze8SXhwtVGg6i/FapcUA
	 CIH/uAr/ZkQoolE+Vb9R+Z0MLrUbNIB+pDmhXp72Oczsdd0afW6d5lucJicEYu3CizJqD
	 dozfbyz9JRm9pjncYyktjYUFVV6ZjfRUnpr2ZZi/heTHjcaIesZyCgVEoBERikOk2cp/f
	 s82fjsUnj6rSu4iuKbA4oOlMjcp0bfZGW5Zq5VhJIO1aC7Si1E38rM9O0K75u7rs5t8aR
	 7pRmCDoPOtDteHSInXkC4WS0x6G/zLkHsSKNVlGNulW3LUe9lYf2fpGQ7KMq+CVawHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798415255;
	bh=pQTcr+Dm4Ds05O7yAk6La8uDdXOO0u4+dwcPdpW40t4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=M8RfP9hDzfJuhCoc47cX3Xr4mo7rW3r0KSfQ7Z87I5rvUrWvBvgADidzgVW3/XDRe
	 8eKnSVSwVFX+Tscu/3nYUgqLSQa3XH2zqpui34ASb+pWjHR0piQYV5m2FbblUVLdaQ
	 ar2nIihiBvQcJ6T2CnoC0YrOsvnUhtGSayqYN52kXMFXoZGraqR4AXs3fEPGzsW8pJ
	 LHGQi/z4MP0wgifC0SP+bZqA99tFPfLSDRdr1PAj7/VnDeQlW7OL3+xCh4dUlidvNn
	 OUhYDZkQm1HtwqxftGS4XqOsjexU6bSv3LRZMVbcZJWZVkaf58gOJsL30JSEhGfrOm
	 L36vr9XhT9hlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AC8040586;
	Sun, 27 Dec 2026 23:47:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B6C4EA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A84DC400D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S6yA4pAsHPOq for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:47:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3B36D40095
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3B36D40095
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:47:29 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 2A2572C833D2;
 Mon, 28 Dec 2026 00:47:27 +0100 (CET)
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <bubu@bubu1.eu>
Date: Mon, 28 Dec 2026 00:47:17 +0100
Message-ID: <20261227234720.749109-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/nethogs: bump to version 0.9.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Contains a fix for the following autobuild failures through upstream
commit f451eefaf4ebf5042f15cddad440722d5078b571 ("main,inode2prog: add
missing time.h includes"):

 - https://autobuild.buildroot.net/results/7b3/7b366de7f70fddb755de01a096e57d3a01b6e275/
 - https://autobuild.buildroot.net/results/8f9/8f975abdb9fea5d6bed0d8cc34c219ffbb5c2ea0/

Fixes: 9ef47358431814d752f1005f99415f3f3e205fe6 ("package/nethogs: new package")
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/nethogs/nethogs.hash | 2 +-
 package/nethogs/nethogs.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/nethogs/nethogs.hash b/package/nethogs/nethogs.hash
index b1ef5d7042..150cde29d2 100644
--- a/package/nethogs/nethogs.hash
+++ b/package/nethogs/nethogs.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  111ade20cc545e8dfd7ce4e293bd6b31cd1678a989b6a730bd2fa2acc6254818  nethogs-0.8.8.tar.gz
+sha256  5961bef2155c05695d2fe7e79aa11194981b5afd1cad9bf1f259c7f30d5487c3  nethogs-0.9.0.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/nethogs/nethogs.mk b/package/nethogs/nethogs.mk
index 74387d7397..965573c83b 100644
--- a/package/nethogs/nethogs.mk
+++ b/package/nethogs/nethogs.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-NETHOGS_VERSION = 0.8.8
+NETHOGS_VERSION = 0.9.0
 NETHOGS_SITE = $(call github,raboof,nethogs,v$(NETHOGS_VERSION))
 NETHOGS_LICENSE = GPL-2.0+
 NETHOGS_LICENSE_FILES = COPYING
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
