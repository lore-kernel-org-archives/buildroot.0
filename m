Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA5606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EP84P5Km;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eHosq0as
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C540E80AD1;
	Wed, 23 Dec 2026 21:51:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id peBWylWTqbmU; Wed, 23 Dec 2026 21:51:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DF958808C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062701;
	b=qPO3x6TN3ldcbnHFlqVf5ryLcA4ul6/0iFXHyyH733y6hGzPz2G8GFx+V+8i4YSJvoLe
	 jNoIT+weejUq3XVXF2mMInzrVYU4KKu1JbfYpAmxCwuOpDcj1bJxWwTSg4IBzog7yZQt0
	 2o4JVNSULNM2QZESEh665rndz2TWAXAvDkrlzI6eNGxnogbWZAhnMNAG2aEY1dpfNRwpw
	 o3u3tSfFNRIh34qwsvEiYJDrD+YCFQ0lrr89GpPigMuj97TtULKzHqvaH2wmCRhkfgpSn
	 iAdvZG/yxUK/v1HzGw49cyzjCifi/kwfQbyl+EY8HMft9GmGTcp6GO1fXNEaqFAFwzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IdNxnXSssP4guC+9tMRLV2vJ+0R1SaktYcK1d8MkclI=;
	b=fRN0QSk/pCLSowXu4auszuAWcvhSgmrCYWH/UJK70d6OCxmuRdZEdOUAPDVGrKpg9u7B
	 kmXSXogFrFEMX797nZFhb3En5p7FIORhjqD7fBp3/gRCIht1aiVMm9A6GKk+lxsaTaBPl
	 mx0DqmhBgT1uBpnB/U0lR8WjGzDS/QVC+HkgsOiNkUOKaVEzGaMs/iSw3p/aNO7K2X8Dw
	 ZN+ONXI0quamvRZCCq73HL25/TTS8FAbfRwJUEzaIwcQZWBnY+33dFEfET5YzCgun5kCc
	 Xalky1jUX+STVFJivOlvVpHQei5zQJe+4usEn5le7pvPQ/2l/vTbI/z38G9Hk1P10RA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eHosq0as;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062701;
	bh=IdNxnXSssP4guC+9tMRLV2vJ+0R1SaktYcK1d8MkclI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EP84P5KmB+QuAWeW2/0YCHU2orMEpAJVHf2MDFxD1hXG+xt5kByAXF4DSWnaOkW7l
	 4yasWS6kRKZdwy2HT/SzesZlgCGzSQKb5GMZrH/IB+o4e3Jn8W6JRpLv+dtw/fcBUK
	 G8nYF5vQmBEvPHUd/LtxfUWVPtxY5GzHi3hiw9ftVDXNwCPM6rhuLedw31dSdO4DkW
	 yRWHIK0feGvLZo8P73nL7xSyW9DSqwTtv9fXidwOb4BvZwZyM5ClvXHr2JgHSAz696
	 kWGOUs5+zuVwSz1UJCQmlKXAG7kHvFuG4Mdbqs+EfImPvVcv4TZ9/If09QUHsaNxgj
	 STvkMZ3HAKgaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF958808C4;
	Wed, 23 Dec 2026 21:51:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E0402F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7025B808C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gAL9sDh1gB68 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5650A80847
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eHosq0as
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5650A80847
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:37 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFDxpesRkTaPgUFFxQkcA; Wed, 23 Dec 2026 22:51:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062697; bh=mu8GMKrlBP7nBZ+FqHFAG8O8pAWNSpa3dKDFirm4RYs=;
 h=From:To:Subject:Date:MIME-Version;
 b=eHosq0asx86jiSyL5vlGycPlYdpsQrVOBK6Nmvs1feRPLcRrZ7Aq0IEJEa/oD+ik1
 8EFL+j8scsgdB8lMzIxGwjAGhpp+ES0nGFMZ55GQTsCl6s0gPQ11hnau8KE8BSfQ9W
 SLwWlCRtbc0mTzH7OFBdEou0TsxGi3sh60fgrLBZhF5VOT40BqWaiM73tGqgUhVQN6
 FJOYEucAaIo6OzoFYfuq+0W+YyR38gl32+4THvaRx+HfagDOakah/8iY2NSf4fBIsJ
 p/mBaLIfSj9tKk7FfmZvWP8k6m7sWba55LZb0r0kN+PJyCSG2JL5ZjcU3zdLUvPbQe
 jxLMWtex4h1QQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 22:51:27 +0100
Message-ID: <ef06ef8db5c00d8e3e6a4d846b4c57739e51a9d9.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKcRegNAKTmWyKgK2MQFAS/P7gai6Db4q48HA7JZjgjwzogZ28qRfQzOL0vLNbSN9IJqnnLyWtjW3PnNhXa+bRQguL+7k92FidkajQgkcXKY/4a3kxkF
 lce+7XGAqeJJ/qbR6CS4EIbduzEabtcOijdTanSfQyzIiD1GaZf9qsBR7/K+4BoEWUQryNVaZzHsRTWSVJFLBWYK4AGJil9b5ZZkeKUj8OrWIkYUcNoKOLqb
Subject: [Buildroot] [PATCH 03/10] package/ipmiutil: fix build with musl and
 GCC >= 14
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

ihpm.c includes stdlib.h only on Windows. The build without OpenSSL
fails on musl because free(), malloc() and atoi() are implicitly
declared. Include stdlib.h unconditionally.

Fixes:
https://autobuild.buildroot.org/results/358caf6999a7e0f356746abd4d971394dba54485

Fixes: 749100e45998 ("ipmiutil: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...pm-include-stdlib.h-on-all-platforms.patch | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 package/ipmiutil/0001-ihpm-include-stdlib.h-on-all-platforms.patch

diff --git a/package/ipmiutil/0001-ihpm-include-stdlib.h-on-all-platforms.patch b/package/ipmiutil/0001-ihpm-include-stdlib.h-on-all-platforms.patch
new file mode 100644
index 0000000000..04fd239e64
--- /dev/null
+++ b/package/ipmiutil/0001-ihpm-include-stdlib.h-on-all-platforms.patch
@@ -0,0 +1,38 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:10:15 +0100
+Subject: [PATCH] ihpm: include stdlib.h on all platforms
+
+The declarations for malloc, free and atoi are also needed on Unix.
+Move the include out of the Windows-specific block to fix the build
+with musl and GCC 14 or newer.
+
+Upstream: https://github.com/arcress0/ipmiutil/pull/27
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ util/ihpm.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/util/ihpm.c b/util/ihpm.c
+index 740ab74..f476b28 100644
+--- a/util/ihpm.c
++++ b/util/ihpm.c
+@@ -45,7 +45,6 @@
+ #ifdef WIN32
+ #include <windows.h>
+ #include <winsock.h>
+-#include <stdlib.h>
+ #define uint8_t   unsigned char
+ #define uint16_t  unsigned short
+ #define uint32_t  unsigned int
+@@ -67,6 +66,7 @@ typedef uint32_t    socklen_t;
+ #endif
+ #endif
+ #include <stdio.h>
++#include <stdlib.h>
+ #include <stdarg.h>
+ #include <string.h>
+ #include <time.h>
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
