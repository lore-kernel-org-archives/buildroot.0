Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9F1606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 08:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=APn08wto;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=W7oBcAcm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77F5F6067A;
	Sat,  5 Dec 2026 08:23:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0gVbgMm-Wacf; Sat,  5 Dec 2026 08:23:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D36A860658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796458987;
	b=bO8Chju5sSO8q9o4IZHbbdkcTBGQbiTq/9yLjBQLAq9CjsCOc7Q6UZaMbfFcJ2jQ3u5t
	 Trb4DJWFd/jPBG8xxMfxl/F6G6iktRmC1ZeQiZb9expUy2ZqGmRJWulJzmebaOHidh4My
	 iuO1sZD+R/nLpif+I4H7cLUiAcGUo4lpxXXu/ySWOceVL7jFvXo0akM2hans1SYX8aQph
	 o2Fnc0IKSaDW/6S+fj56O0tSrTpJ2agIk9k6AINUGf3GMJQ+2f/7ihDXsjQK3WAONyXAx
	 jkkxZnu4phumwMYrJk5PKajyKlYfgj73WIcIuS1TsmVMaYnxfcVR66tBPUn36yFiTUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796458987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=q9AbuXhbGc4mbX0mW5N3AdBxQx/BDy9DXe9o2wClTJk=;
	b=sdKau63fGTnIN4INCKqRhoTYjpgWXYoAn166QRh9r0geUuvpVRx9/KghCou0Xkx0+l4y
	 RVwcu/xUhU/2IQeZhyL0kHVRZrP+Sj/ULZfG3qyvpnJ/p/esbTbkRVJMjH6+87QRkvcBx
	 KVCmd5j0MX5PrU2tYgf3X0iyqUFs4c291ANt5flIf+O6JwrD8x4fuxr3yhz9Af8RuFHkC
	 qgw+uFHzV2g/KAVm66LxyPnRIpA7me8StlJPDU4eO0iOgvd9Kh65QnQS9LU5xue4Egujp
	 uAMhSoWc1hEQ3ygGdNe6WO8FQoBE6xrhqE2GEigBhnvHSltZGHybzAXoNzUcGWqKV9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796458986;
	bh=q9AbuXhbGc4mbX0mW5N3AdBxQx/BDy9DXe9o2wClTJk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=APn08wtoHHfNbA6E9tolJgESDQJyPFaYgJQD0M70eU5ccclC4tIqVfNjLwnpjiR9E
	 mOIqAobk8DQgP5cbWXemg/LD/jdBacxQdb53mHpVIoTs3g8PqRWVDnrtBcHmOSyXZh
	 o9o8306jTSDjf9zXCH/gWyuCLgz6vyBqWzkLf/y+xqqMoqs9UI3vWRfbYiM00UDz5T
	 j2IzA2t5gjNHXMDA5Xcu9GfYqO2Pr2sQGpBu2QQ3xypw6p1sSobnITE3kOkJVDqfVU
	 ducZCBZ1wIDjXMAHfAzPATx7l/qZ8+8q01+mjm0lziRFQ4wUtpGZWMiyQ6icb0Mi7T
	 xjcEAPoW+0ofQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D36A860658;
	Sat,  5 Dec 2026 08:23:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BA57E2BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:23:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E8EB80F70
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNwX_ZTZeNXw for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 08:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29F2180D0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=W7oBcAcm
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 29F2180D0B
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796458978;
 bh=2yl0itdgGvIi5SumVyAuor7cOICPHFRH8Lrx0HApy0Q=;
 h=From:To:Subject:Date:From;
 b=W7oBcAcms29do79fvxWeHz2HI/Dwmyx5sYU8t/TekhGEeAvIUg56AhW/JHVwIaP7v
 X39d7FL6UlUJsQtoH36F+YeOT+izW6y1iHTv2QMwzepMl//SZ2A9Vdn9UqI29n2bGc
 NExk8/qTuVy7LPKUfeXglHhccSdnFIKPiET6xxTAhiw3otmMvT+3U+4TiRNX62UUzC
 Kf4rRAGT2UIUO/9Htb9ORHQYOzQTr/dsLGzQMWhiWQ1MQIphItW4cL7r6KpN9uSTNo
 yYBdJ4HcSTsjc/uG9igiit+ZpcW+9UwnB/72lUhkDMMjdtgIMgaM6E0epE0fc+04iR
 yXUAqUWG6yBEw==
X-KAS-Sym: v3:f51bdf72230551df:MIriC5u5Yn3R/958Yc9XZ0/tW+Z4WXGLsjBX10nAXLoib
 xqVsRPl3Aqri+wlutQk0p0hptixYO5lF4F0ZmYkUX0WUBfBwhW69p6ion7sksK2GS2xJ6bFYjKg
 4Tbv18yn7e4ZqMRLxZnDEuFTe+ZMWJSEM8hOga+KoZwH/esSrbmC8OUQAzhslvYpdN6N+CwsTlO
 6wpEOB+mjFrro8Oq5RSfQsBX8YXPVC21FLDvvPREqmr70fivuW3OVI9fjrMNEkcPigdvHESkw6L
 PmuYyUGxLoFdkbqqcRzzJY4pTQQpXbEm7rBYYp8B8bhqowucp1ff6wV0WqLg+AtQNpzyYiQA==:
 mwxd8mILEC84nnYaTSksdTSmEfOGuLfbuEZ1M/W8N27mhB/NWbI0bqLBpwA9bLIDsrsCjUPfdgN
 fzl2pE26Z5ahxr38foWbaiPYwvhAQoOHEB/R4egg3tX/a8AOihFgCk3zV1A3n83IwT30UCOOkh4
 kuu9hW2ToSQDlveFQf/j09vMWtqsG5hXPjiEOws148I3hkbU7kin9N/KXta8okKYtEr3IDWJmAW
 hcECf61qsK8VvRpRB6/aU61jfAMuewWpYLWS96JvI/S9PvdUzVbFB/dgHep3kHiq94b5Ypw4x6J
 ilqRRJKjl/K5YXMHNcRkNmZKTdzX2Gxp3qk3olV/XUdA2IihMJFsel8e2f443B/3lhPnXUh20IL
 GEUQ3GDoU60Z3qE1tVnw8aRSBNMJl4icSIwcR1x7dr7xe3EbgOHvPsD/O+E/pKTq4tOSLnbwkEw
 sx79x6jAFhgHEsPBWA+Blm7rRaz2+KavlDdJ2AuDMqSZGaPWOBrCJNl3JKsSmjJQzoqLf3kvPS0
 D/q1vuEKiLPlYa7mKuTRfsEFBzXziieMBIKJgnrf0d6D0VL/OVq77IcxhrLulHbOI9IbQ==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id ED028A4C5838
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:22:57 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:38154)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZl2n-000000002p6-0wvM
 for buildroot@buildroot.org; Sat, 05 Dec 2026 08:22:57 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 09:22:57 +0100
Message-ID: <20261205082257.6748-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/kodi-pvr-zattoo: bump version to
 22.2.4-Piers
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

https://github.com/rbuehlma/pvr.zattoo/releases/tag/22.2.4-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-zattoo/kodi-pvr-zattoo.hash | 2 +-
 package/kodi-pvr-zattoo/kodi-pvr-zattoo.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-zattoo/kodi-pvr-zattoo.hash b/package/kodi-pvr-zattoo/kodi-pvr-zattoo.hash
index 57e847e230..3d410e1284 100644
--- a/package/kodi-pvr-zattoo/kodi-pvr-zattoo.hash
+++ b/package/kodi-pvr-zattoo/kodi-pvr-zattoo.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  0fb9f133124efa1e19b38fb7748e371295ed2d74c38b1b0ba907321a927a0a60  kodi-pvr-zattoo-22.2.3-Piers.tar.gz
+sha256  2e1b76d7c052db5036b1cc22628c9858a99adf89df2610ece8378ce0ad2b7cf9  kodi-pvr-zattoo-22.2.4-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-zattoo/kodi-pvr-zattoo.mk b/package/kodi-pvr-zattoo/kodi-pvr-zattoo.mk
index 413b783d3a..751023885d 100644
--- a/package/kodi-pvr-zattoo/kodi-pvr-zattoo.mk
+++ b/package/kodi-pvr-zattoo/kodi-pvr-zattoo.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_ZATTOO_VERSION = 22.2.3-Piers
+KODI_PVR_ZATTOO_VERSION = 22.2.4-Piers
 KODI_PVR_ZATTOO_SITE = $(call github,rbuehlma,pvr.zattoo,$(KODI_PVR_ZATTOO_VERSION))
 KODI_PVR_ZATTOO_LICENSE = GPL-2.0+
 KODI_PVR_ZATTOO_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
