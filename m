Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFAA606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FbhGc6ia;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KKBomC7p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5905840547;
	Mon, 28 Dec 2026 16:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zaNc5EcdnCRv; Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6D5D14054E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474244;
	b=XwvLCHU98QwzRjPyfGJYn/ZojdibF40wwI8Zn5KfEd3PBUA415QoWbPcRyA8nT0uXW4g
	 857gc2cH+DKv8LH6HHP6J5pO0qVOtavT0j06VANYxIElxKCkUEzG1LxfCbt5SFZeW8mEO
	 I/RLLgsUk5oINGThyUuwEMStEm7GHPBKzDAYOsqJg2oSoRyRQdmQ8PQ3InTNDcDMRrTQb
	 FSJHRwFlvtf0bjvS6IjpXlqTCh1iVCL5mmsMSHawNfpUY6xWPgV96nJQm4WgkEsu4giqf
	 d6DnAY3/X+8f5QtBZXUkXiI4FGj0iz38ZKqQ8XeqKKpNoGtaaMOWcS5Sualp4vxtPRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=y8uwD1eSfoYmFG/itmJfJU3a2uRBAkdOODDBvoHelkk=;
	b=oY/+4rLjDp6iXH3kc0XoLG1PDwmSlErs0cuWw34/6Y+OI7J1or6LCGrBUyGhIN3fcS7c
	 raKkjh8rwQZ8v00Y9YSKVNdkaZ3SpwUhNyEaYyjJg5/fm+hnypkY2pwRhvmU75sfZzZJz
	 XPkILgo6m8DU1qW4f5SGyflDBTfcOehBtDeRoqi99cuHB+uq38U0k9YvM6ugxq9YYixIU
	 p6kDz/JYBjD1vBGKaLNpL4e/0t7+2K8FElQJINXRT+0ejsNdK2UcJyLuFjQKVgN8zERL5
	 8plRgKAyY85zQLxMr+4dUfRoksSE5h8IxI0PpcG6FEmUPchC4GSVQV/tyXnH9oUi5yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474244;
	bh=y8uwD1eSfoYmFG/itmJfJU3a2uRBAkdOODDBvoHelkk=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FbhGc6iaQO4qOmbXXE4/1ubz6t7Og/4tswLMeI2RLi4s3wIg9tvWe4yKtGMrA47aT
	 V8JJ+LxCfk5slTEwjVViLyYepYcOX7cP3T/u9tNuKKuZQPeo0sTys9a2JhBCgahMwR
	 4fzmN/PYAKEBrUi10y3p4LttU6tVS2eQe/LyisDWx+d7FGBo+Laj/eqHbmvuHMbhus
	 o4uBAtICsqOttGROCZm1GTmuK4bz44L1b/Mjziwqm8YPi9nwP6omuYy1w8BxLGLcn7
	 Gfa5mMlYUYRf6PcQt4ie7uf+wkgTXXoKJzkmKhoCky+MDJSJSjqfxzOoCjHSi7o44N
	 eWvEypKdawkgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D5D14054E;
	Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7CD13C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D97F76062C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVEQ-nN5BEIh for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AAC9260601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KKBomC7p
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AAC9260601
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:42 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDJ1xOyrsLOpziDJ2x6WVS; Mon, 28 Dec 2026 17:10:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474240; bh=WwND1QZngSExT6gsivgzxLyviS3cgEjPTJNMhnRnqhw=;
 h=From:To:Subject:Date:MIME-Version;
 b=KKBomC7p10PJhYuRZWKqJ8NTPE8ZXyeLfsevG/xJI3lqgjCNBV8Yyj9Jc02WMeMR8
 YmXI5co14agydqFkRXDrkzQMyyNwitpn+eqhzJMLCqpoaJy7Ocq8Js6eqzbIK1Whvf
 im10Lw2/rt7pIIouo4k1g9nGxxrksU5UjVQwKktAv3xIF8qoDdL+C0lYNMw6rcXW2C
 O0KQxq7Z+4r0FNFoA+nJHYrbHsyPLTAaUfIy4l/14zsNJvr8S8YRh8RYRJD2dFfWr1
 bFvmdjaEA1CuOHnLqwaTRIGDtTvSzqxioXUEz0AJBk2mWmqS7DVG5FAbTEgB1NqYxL
 Fjwn2M9VU9oKw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Mon, 28 Dec 2026 17:10:39 +0100
Message-ID: <20261228170951.1736498-07-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCpwtLTKSKG21fRk9cFVpuuw8+/3s9tSDItWDQK3S9uw55zSBrDMlJV+Ry1+r+8LQ1lSn1vRqno5wrZdfFGByH3oQt0VVnxNvoWP76OjadkdACowR1FX
 wrmh1C4m+6CBJ1a/95jp5ghlWzdD63CO3Go19vlZ2SShVKM8wkEVGxTPLz8IJZDR5hIG5DzmBy7geSe8/gBofpVxQ6WjesLuhQtoSfzEieOSTuUJZEc4GUih
 BEZ9mat9mhWvMUrljAWQeu7KS/M48vfOrt6ntOR7xqTfFC+zWnYhuD905yFmbOpNm08EITUuth652M8FLYjldQ==
Subject: [Buildroot] [PATCH 2026.08.x] package/util-linux: ignore
 CVE-2026-13595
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CVE-2026-13595, a use-after-free in libblkid nested partition probing,
is fixed in 2.41.5 by commit 132d9c8aa ("libblkid: fix use-after-free
in nested partition probing"), a backport of master commit c0186f14fbdb.
The NVD entry only marks versions before 2.42.2 as affected, so
pkg-stats still reports it for util-linux and util-linux-libs 2.41.5.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/util-linux/util-linux-libs/util-linux-libs.mk | 3 +++
 package/util-linux/util-linux.mk                      | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/package/util-linux/util-linux-libs/util-linux-libs.mk b/package/util-linux/util-linux-libs/util-linux-libs.mk
index d434a8f461..409107f66a 100644
--- a/package/util-linux/util-linux-libs/util-linux-libs.mk
+++ b/package/util-linux/util-linux-libs/util-linux-libs.mk
@@ -13,6 +13,9 @@ UTIL_LINUX_LIBS_DL_SUBDIR = $(UTIL_LINUX_DL_SUBDIR)
 UTIL_LINUX_LIBS_CPE_ID_VENDOR = $(UTIL_LINUX_CPE_ID_VENDOR)
 UTIL_LINUX_LIBS_CPE_ID_PRODUCT = $(UTIL_LINUX_CPE_ID_PRODUCT)
 
+# Fixed in 2.41.5, NVD database entry not up-to-date
+UTIL_LINUX_LIBS_IGNORE_CVES += CVE-2026-13595
+
 # README.licensing claims that some files are GPL-2.0 only, but this is not
 # true. Some files are GPL-3.0+ but only in tests and optionally in hwclock
 # (but we disable that option). rfkill uses an ISC-style license.
diff --git a/package/util-linux/util-linux.mk b/package/util-linux/util-linux.mk
index 2824d27cc5..9cb86f494d 100644
--- a/package/util-linux/util-linux.mk
+++ b/package/util-linux/util-linux.mk
@@ -37,6 +37,9 @@ UTIL_LINUX_LICENSE_FILES = README.licensing \
 
 UTIL_LINUX_CPE_ID_VENDOR = kernel
 
+# Fixed in 2.41.5, NVD database entry not up-to-date
+UTIL_LINUX_IGNORE_CVES += CVE-2026-13595
+
 # 0003-loopdev-use-openat2-RESOLVE_NO_SYMLINKS-for-backing-.patch
 UTIL_LINUX_IGNORE_CVES += CVE-2026-27456
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
