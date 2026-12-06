Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B039606A326
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 19:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h7o/XLgs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B2CD8109E;
	Sun,  6 Dec 2026 19:01:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3AStF8YI1EkW; Sun,  6 Dec 2026 19:01:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2881F8108C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583662;
	b=JZhL1OIw4fB5VGJOIce6PqgAAk4mDAhzGU785l3rHmaj6TkcSmu/DVCSAfX9uUV2utZ8
	 zCQu2DeDxEXH9ruFLela8x15Tqo7mDJ6yYSSu+Nb4e/EWdnmfxaXgffmtvAjMhvCZOgr0
	 VaKcv+ww75SrCj19lGrWGRHX4PH78qadG4PCwdNtk73qafh6TGbwqRamS80PJ6yna/dfs
	 w3GjHc2eRRKtPckda6tpbUOVl58FoARfCLQ0HSuYig+R5hfHBg5R5KZr9i/ipLc5QQMlU
	 PgE4k5eWKYLCl+2MYHUxOwECczstzzbBMdf3MZ7IppeLKMuOZVHUEiQLKG2rNO61F7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kfHsWqqaflkoltLstQrOi1Cxm1/ChOIdZN5nt2ZxIgs=;
	b=C7HjGqR2k0nPE7/J8cOQHglf1YncwqLKuIT96aD43ew1e9JU9Oyd8+x2W+IKqJ8uHzZv
	 Hzk58LsJkH7ds97+L4pqAv2jGgdvS0IGVoNJdJhQvx7Sj4bdvg+x2h0cs6lEz4gx3BUZf
	 EO9QqtQC7xcI2DQqabg0aXVTrc7KmyHehYCuLjBZocmCFI57y4RR7XodUidBgSEtYsbtI
	 WXiVclkQV4QTVgyHW7y/fNe0IBD3Fqo1CmKd/ikQo//2n7HuiFrc9C7jXSFnLm9yOIP76
	 I6+AWye0ttd63q2JECdVLt2gMRQdiZrOcIE+lFHwccpl4OezQHz9Afh2yY++wwqmg5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583662;
	bh=kfHsWqqaflkoltLstQrOi1Cxm1/ChOIdZN5nt2ZxIgs=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=h7o/XLgsl8j9mhPPIyQy+RwPI96ktlSm3NjLoWAbS4RaVlFLviiDOwLLtRJus1qm5
	 j0dzKOIKGZtRQc6BrPIHIHGeJBS5tuyImNRroonlAbNbr1+KhGG854OkEH5KyPlT2C
	 2GQZvwsUu2x5S+fL3hOoxW9lwtTBsrbWdfMuq2XUVx1DvZ/ydtqzacyi+o0ANxgBDT
	 +mlzn3JYA4N6n7VDLSt0KJXYpoxLYVIlsQetXJmdoQSRc8r4YtzGLyzNd977s0ThxD
	 yTfQyZU5CI8zaPhMzVk9AMDqnZp5ls5iYk8A7Tsyi5g75JZ2DFr1JFnBfRD9x2a71y
	 61jRZHZP6JHUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2881F8108C;
	Sun,  6 Dec 2026 19:01:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 94B80E0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:01:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7AA9C81094
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tAlCm0vmE0TP for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 19:00:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3353480FBA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3353480FBA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:00:58 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id B816F2C8203F;
 Sun, 06 Dec 2026 20:00:56 +0100 (CET)
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <bubu@bubu1.eu>
Date: Sun,  6 Dec 2026 19:55:29 +0100
Message-ID: <20261206190042.267471-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/nethogs: bump to version 0.9.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This release contains the upstream fix for the missing time.h includes,
which fixes the following autobuild failures:

 - https://autobuild.buildroot.net/results/7b3/7b366de7f70fddb755de01a096e57d3a01b6e275/
 - https://autobuild.buildroot.net/results/8f9/8f975abdb9fea5d6bed0d8cc34c219ffbb5c2ea0/

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
V2: 
  - patch added in v2, replacing the backport that fixed the same build
    failures
  - reference newwer autobuild failures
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
