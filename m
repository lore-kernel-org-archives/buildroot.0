Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8AB606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c09K/2rb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DSAPacUU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5FF56068C;
	Sat,  5 Dec 2026 18:03:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1gn9gFxmjuX3; Sat,  5 Dec 2026 18:03:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8C4F6065C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493782;
	b=N7nkCUBGSw5qI+FJqgSfRTfTPWmuhv5/yLzQ0Ioj85Lp8ks5lNekyuvU02V1rLARwFCj
	 TB5Zi4xZGaR5BZSf7/JzJexu9tT90laDlAWYXOzVqaeGIuiBs92mHTr2s6ZLAOqqY1t82
	 uODU9Gc8pYR8QOeGkZJFqvc5CZK3hrfhZ6vy0bquiOib2Ff0uuRfARcYVQ1qjLl2cLijD
	 FWt4v2sMo5xalV7AC+Gam4hKpNj2SAU+T2y6gqz4pDNEPet5oc6yWJrmKSGSFkjyVbs1w
	 /v/kgpzurb6nPEz1T40aAtnTaL+XAfpCfX/OizYqoNGV0C6OsvVsLcRZzw6HeoP5S1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4uyKIPxK+kkwGqSLn/ReccTrxxYmCwHXU5YSCCQth6c=;
	b=GXu2Lh9zr86Z2PeQ7XzhiSpfqquNoPcjZaGpuFw6R/5ql/041M70RCZHaHnnCKwCwAWj
	 msfbEQ1bRj8yOPdJQNj19vNgSKKmUVbZPU71OSdeWQlD/d7TPN5MGXHuhl3q2BpVRyrnJ
	 dY9CRUjKhu2GrNBIjNFCNOwCBJTpvRuCXrEg1jj4ConVLECJP9FC1QyCMHTAltGihF1eU
	 SFYWGby9fC8NWsKBwX+lj/bsmRePs08Zb4IqIHpqFhAu/cP08CpS7QaKEZK0W1zqT5OEa
	 TxhEofb3kqKJ83WPWPWBIaZJPUrYOqcwI+ukPwZBLnEOzLHkQC/tUzFhGOLwdlv3pUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DSAPacUU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493782;
	bh=4uyKIPxK+kkwGqSLn/ReccTrxxYmCwHXU5YSCCQth6c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c09K/2rb3slM6NTn0dpE5MES4PLYsvViSeuL/7OHzOc2Vtt4OVjvCE+tWsncMavIL
	 g+pBJBltvaSPUBTdsvM0wUU7GyZaB6CB+6aSqk9yqp3puFvQMOQaclABP1/9jvJZ3r
	 eJXJL7x8dYS6utdUPfzUjVFchSqZCVe0S3Fsb+2yYGC1KFUfFExfmtcfl9zgW4myOs
	 MAthdv1vxDk26VfHB2CUYhK7WX6/DNmBbbD0LydXU2/4vc1at+QqsA3D58K3tj0nw8
	 GrtmAcslJGh5OEfxh+qDypIANK45I8wGySDPBOSLFIxIe4hjWAOGkqwjC2IYfZQ1g0
	 Q4hwPxWQahxaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8C4F6065C;
	Sat,  5 Dec 2026 18:03:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9714F1789
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7959460657
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c8Fat6-_YKGM for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E89676064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=DSAPacUU
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E89676064A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:51 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5xxnSO8; Sat, 05 Dec 2026 19:02:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493769; bh=SPYCJwrqxj1yCw2y+R+TiHV2nBfJJoYUYdoS68mrt2w=;
 h=From:To:Subject:Date:MIME-Version;
 b=DSAPacUUoBd9JVq8MOjiR4kXveTXLvU0biH8xILtIl2xuS4/TEz3qsZkCPeLvsgKt
 nmltRzB8Pk32YNSYbm8jw7xVct3vjM3bT5V/MO+Kqtdfxsg3i1Rdxckxzep6N8NgAe
 fn4/h/EHZB0YPlUm9LgiyapBuRCuL8SUmy8/bg2OuVLWJ5qQFpjyH6sfRAfwH34Xcz
 4cmKvwmYX9J9zyom0K79GfbgXOw5DPrG7LnaMh++22QG5vfPNWlgHro3nh1KouRlJg
 MUF5lzlqtr5+at20TWur6txVwFE6UJrQ+Eoj1mXveyGbSpqMwnU4R7eB5KlEVZS18L
 DR0dRlYxK16+w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Date: Sat,  5 Dec 2026 19:02:39 +0100
Message-ID: <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOqPKk5szb2Rs4NP4YBv/jgYcFLgRIpGLl4kupBNMAmoMd4DR676/GIFkUp79QD2jM7d4OM8gVxL+0z2HviWs5TnmT5BNh97Il5yrerJA2SKqLV4V418
 Srjgo//29tXCn1cfmWleExEyCwioXvnBHGiIglQMi435ciBUkV1o9gTKfGuO+FcZck3RekdMdU0DEnjAYxg8giQDdg+2SCFImj76EfvtBQWZ/WMuuhtRqcyd
 DW60rZDiFgypkdTNADyaI+Ic4OUYnpv1UeUQNJMV6lDmHWs5quTncXkIkvfTWcIPpADGiS8wN1zrEsEbijfc0A==
Subject: [Buildroot] [PATCH 4/9] package/firmware-utils: fix build with
 uClibc-ng on aarch64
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

mkzyxelzldfw passes the address of st_mtime to localtime(), but with
uClibc-ng on aarch64 st_mtime is an int and not a time_t, so the build
fails with GCC >= 14:

src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]

Add a local patch copying the value to a time_t variable to fix the
build failure.

Fixes:
https://autobuild.buildroot.org/results/3e0/3e05a0b9acac193479bf3428c27498e8effa613d/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...w-do-not-assume-st_mtime-is-a-time_t.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch

diff --git a/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
new file mode 100644
index 0000000000..28c7ab9070
--- /dev/null
+++ b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
@@ -0,0 +1,37 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 4 Dec 2026 16:00:00 +0100
+Subject: [PATCH] mkzyxelzldfw: do not assume st_mtime is a time_t
+
+On some C libraries the type of the st_mtime member of struct stat is
+not time_t, e.g. it is an int with uClibc-ng on aarch64, so passing its
+address to localtime() fails to build with GCC >= 14:
+
+src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]
+
+Copy the value to a time_t variable first.
+
+Upstream: https://lore.kernel.org/openwrt-devel/20261204192905.840753-1-giulio.benetti@benettiengineering.com/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+--- a/src/mkzyxelzldfw.c
++++ b/src/mkzyxelzldfw.c
+@@ -575,6 +575,7 @@
+ 	struct firmware_file *file;
+ 	struct firmware_file *core_file = NULL;
+ 	struct stat attr;
++	time_t mtime;
+ 	static const char *optstr = "e:v:b:c:m:d:i:o:r:t:x:h";
+ 	const char *capwap_version = "undefined";
+ 	const char *separator = " | ";
+@@ -644,9 +645,10 @@
+ 			if (stat(optarg, &attr))
+ 				error("Stat failed on %s\n", optarg);
+ 
++			mtime = attr.st_mtime;
+ 			strftime(fw.files[fw.files_count].header.date,
+ 				 DATE_SIZE - 1, "%Y-%m-%d %H:%M:%S",
+-				 localtime(&attr.st_mtime));
++				 localtime(&mtime));
+ 
+ 			strncpy(fw.files[fw.files_count].filepath, optarg,
+ 				PATH_MAX - 1);
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
