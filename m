Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09721606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gp2Ndox3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCTclWRU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB9EB605C7;
	Tue, 29 Dec 2026 16:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNjPOIrecA8X; Tue, 29 Dec 2026 16:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C2666606ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798560191;
	b=qpUavx0ObHFXMinV5AdIUSSYllhnxEiXmECmHcLE5KGjj7ZoICPJ8U31EEG9Wgkg+WQq
	 HZh/7EQVZ/f+zK5/A9LOpG18uwlr5NaCbReo61pPb/k4g/HkTdvxbJhwIIRFyxxVwSHoz
	 zFYYCp/MZ09gUpqa5jbF4LK5yBedwZ7DnQ825fT8QaStYfmldWd1HOsUYLfSdkpPUBX58
	 9nOlG3y9C9drDHsyGhPlfUIRC/jhfKPniA2MBTziVyATYJaQwioQfV9xwPVVj0hlLrcxk
	 S4ejrSrbTIzKw/HjosHplUveOXViwF0P5v0Gc42sHnIxWUCSbJSKl4h2U9nOY3L8rQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798560191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dx34+wRJDnA/uiuQTrmPQVYZfGl+M77C/uLt1Sxls3A=;
	b=sn/FpKtTGOms1gHUxdiYwxpbbsB90VKSMP/sjAoI3eQNpJjgIqOkvxP76BILPM+llgvi
	 RRN3G0bTBqGMG6f77RUcCy6V9zYEvYTsLguBWvUy49BxWo7fbJCL4bSUGmuv2Kd4BgBKK
	 0WgbpjtgRYYg0fd3kMlTgVehP/EydfTW8bT6L75yuczZQWn5FXpEPzRxlgvdAD5eILxZA
	 htdWHTjZMONQ8sHn+YjYOwCdodXiOw40KGrJm+F/phwpkpitHxRd0K2MP6Wzzpq9a2gS7
	 YvqpnSRcfz73jogfu6S/6+pR4VerRqMLhx3caud3NnXpGchoHsmlB8ay9jgnFeZabLg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798560191;
	bh=dx34+wRJDnA/uiuQTrmPQVYZfGl+M77C/uLt1Sxls3A=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gp2Ndox3Ly7SR4qmz5YR0LMVR5Z3bbidQ8e4mB41emDswpXR0kEEBnU3eG6dLkJDa
	 gtosZQBDUm94hJz20acWg+V8r/2Gq6/deipnnxl7iI0kjEyKRfRLByUBx+If7MicYD
	 3vKMOSSQO/zM+HJYAHQS67SelmBMxylcnAQ3IMeCdQjidTC0hkIedQU5VGrSCwVteC
	 ECl2yvtWPmuDVau48jclWgJ5sU8JP4VUCr5Y9jrYZOnkO3o+bT/TaBXTgVKQNyaBPh
	 ZrSIY5sgt8/H08PB6gNJc+OgfsK4uWXJbkCZZKPAAKsxJ936ZYsRDhYv3FYM3HnhAQ
	 t3azPsNXeURog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C2666606ED;
	Tue, 29 Dec 2026 16:03:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 48D7243
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:03:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 46AE040235
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:03:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pWHiKuwIFgPd for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0404940189
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bCTclWRU
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0404940189
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:03:08 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso45199805e9.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 08:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798560187; x=1799164987; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fZkySoBDQkLxZY9OGG1zYH4jZqTRdqapQ3XAN/Qq3rQ=;
 b=bCTclWRUSky1jtSr6G+nvcgBZxcBc/I1DyTbKo/NzvZzMDOSUEllhs+0zzwH2OuDi6
 KU2XVsEhwSwbWkWn2KyWYWpVcqRV1jLOJ2GT2QarIKsiifZYgJl+SvIFI3SsonNjSVLY
 9x3D+SbCs4zshf1/SDisiRGQQ7phY5Tz9ed6BTSljtFs4P+w6WyivvG9WB8yFBxhbcDg
 lGq4lxHPEzlBlcTr1aK3C4KaQeysSYfytFEUi7lmVbMrbm7zW6AuFGfdMZYV4zejPvw8
 yP/RjwiTHy0R+X2U38tTabpCEFAsGyZdxrPDiNydwPywp7q3J76v4x1UXrKE63nRjD0W
 f6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798560187; x=1799164987;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fZkySoBDQkLxZY9OGG1zYH4jZqTRdqapQ3XAN/Qq3rQ=;
 b=g1XKzclrdV+NRkOOnhIVx+U8+72Whx2IM+Q2a1jA31uHdr4CJKdHA/wRupiVmlwJ+S
 lwpjBmojSuFJq3nzMM/fNBTNJL4YujJRQG4GZRvqGRWgesLJXhOrcH2cV4FYU+RtejFL
 CGNbN0kwkb8lSLIJlCgY+42HhWedNdpszmxqrZi01g9xcVREyqXD0f1hE5NJby3yyh4g
 tQ7iOehIbvzQ3OJ4v4v4HOqQKfsgm59YYs2O029bEXnuyZoJ+DD89xKrZJ31Aq98pPDp
 oqsv8QuGuDnvdYTu6LKQrZVKJ9xb50D6gCzV/OmnWvt+87iA/V5ScxpCT7sKYOwi2lqH
 FkOw==
X-Gm-Message-State: AB4q+uGc2vesZyrbMz/t7Rm+DfylRMt2e0oWll3EFGCNDj99xgzwZVhZ
 03NUoE41LT1mEXrFsO29R2r8rxKpMtnlhZhk8svIdrxJF1F4Lj/4flshvhAXig==
X-Gm-Gg: AZFdTZdPHi1F0fS2dHVPC/XmQNhaK5o1/uqxYdMfMzzxmzf6U3zTpb6UZXGeOAx8UO1
 JtbfqxLHBZh0YYU3ZcASWpohHgAOfq7+Xm/ZC+acZbhDTctK2UyqPRejhrysWiZHVJw8QvItJ7f
 bAW+uzZrwdwv1dgKsiET8J7OhmxW07z8RDScYoCpS5j4UYjeX8jMEISyvvIuI0nupsZE3uwEAq7
 +ssSST24zFFkDf5YIoNfZPnbV/udWZDpYLmKjwUseBBZreJYpgY45XwuywFKMAYR/bA1/VzBFSL
 QF7zI19038r4UcOBTAAI5tiaq6+G0p/vrS+eZdamC2F4Pk8LO7CIxamQDOgQFK0Mp995fbRUwz5
 sFmlQCCe72UCGOjNRMzENduSk55YkGk6TAcQJSNN++XQHNupPU13OhuMp230oz7lVDHrMftzkC9
 t3BoLfKenCe/a1r/4E6QrHWFi4F3BEABu6VKNmw8l9wa4ftpra6qgdWykI5Aa5MCQ05ALygXa8G
 NsURX5nt80wv3s4q+/uoyw/5+GLtC2c5Oywkh2BVIvFgSlpJ7q3Haf564fGkFApyr19u6Uzn1c9
 1rlVSGSKdxwZFKjXKq6ltldWFMjOn92gdhhh5Q7R7YODytgU6U6CvBoeR5dma/anSJG/hhFe9A=
 =
X-Received: by 2002:a05:600c:e543:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bdcf85bd3amr276520775e9.2.1798560186350; 
 Tue, 29 Dec 2026 08:03:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm849445935e9.13.2026.12.29.08.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:03:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Tue, 29 Dec 2026 17:03:04 +0100
Message-ID: <20261229160304.1125134-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/httpdate: bump to version 1.1.1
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This version fixes the time sync over HTTPS when the clock is wrong. The
certificates then look invalid, and httpdate could not set the time.
With -t, it now skips the certificate check until the clock is set.

Use -t by default.

Release notes:
https://github.com/twekkel/httpdate/releases/tag/v1.1.1

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/httpdate/S43httpdate      | 2 +-
 package/httpdate/httpdate.hash    | 2 +-
 package/httpdate/httpdate.mk      | 2 +-
 package/httpdate/httpdate.service | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/httpdate/S43httpdate b/package/httpdate/S43httpdate
index 083b93d719..8154687953 100644
--- a/package/httpdate/S43httpdate
+++ b/package/httpdate/S43httpdate
@@ -3,7 +3,7 @@
 DAEMON="httpdate"
 PIDFILE="/var/run/$DAEMON.pid"
 
-HTTPDATE_ARGS="https://www.google.com"
+HTTPDATE_ARGS="-t https://www.google.com"
 
 # shellcheck source=/dev/null
 test -r "/etc/default/$DAEMON" && . "/etc/default/$DAEMON"
diff --git a/package/httpdate/httpdate.hash b/package/httpdate/httpdate.hash
index e60714963a..ae8e4a2be3 100644
--- a/package/httpdate/httpdate.hash
+++ b/package/httpdate/httpdate.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  a36e8bebe5b10ab3409f965b9890a63526c3c777ba029f9ace5e8e995fc4f92c  httpdate-1.1.0.tar.gz
+sha256  c29117de48e5482e7d928661b5d78878bed546e8f71b13352a26dedce19898ee  httpdate-1.1.1.tar.gz
 sha256  cb7177d68741cb08ed1fade01b9f9cc7d1c56c0e96f3f6ab86f5b455cf99e44f  LICENSE
diff --git a/package/httpdate/httpdate.mk b/package/httpdate/httpdate.mk
index a0241f7698..d204666881 100644
--- a/package/httpdate/httpdate.mk
+++ b/package/httpdate/httpdate.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HTTPDATE_VERSION = 1.1.0
+HTTPDATE_VERSION = 1.1.1
 HTTPDATE_SITE = $(call github,twekkel,httpdate,v$(HTTPDATE_VERSION))
 HTTPDATE_LICENSE = GPL-2.0+
 HTTPDATE_LICENSE_FILES = LICENSE
diff --git a/package/httpdate/httpdate.service b/package/httpdate/httpdate.service
index 2d73b8a251..c16ef37dfc 100644
--- a/package/httpdate/httpdate.service
+++ b/package/httpdate/httpdate.service
@@ -4,7 +4,7 @@ After=network.target
 
 [Service]
 Type=simple
-Environment=HTTPDATE_ARGS="https://www.google.com"
+Environment="HTTPDATE_ARGS=-t https://www.google.com"
 EnvironmentFile=-/etc/default/httpdate
 ExecStart=/usr/sbin/httpdate -F $HTTPDATE_ARGS
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
