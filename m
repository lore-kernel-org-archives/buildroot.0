Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BE5606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FZTVq9pw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nAMshEmI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C787C410FA;
	Sat, 19 Dec 2026 10:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id klrmA2D_tOyZ; Sat, 19 Dec 2026 10:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DFC740D15
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676108;
	b=KMXgjAgZlB9adOY9EMJQ24ezCHOXJIrXW/PxoMphXG3C78rK6iRwzH6a119NYk71Kj6D
	 tz3ATRCKzv/gnn0tbjIk0HAwz25/IxqLuocUiob0nyQWGappHxOJVgzB2HKKnJS9ASn1K
	 Rav3FxX51qsBkJjTmGl3Aw9BsQmvjAw9T7/sXOMIBrWZLwhFMYtS3Z7+Zr45ImMrUdQxH
	 51Flgy4JfpquEjQ0DOmWp/lhFLOjdQXtZ3xal9PR2ehFMhRrHdRod8e9HYcy/9NcI7wBR
	 foZ6014/U9ZrkfWHzXGNOyHU7r61hKEHNniHYFWUiC0IALTh6l3rL53PtuioAM/R0Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yRFPF5tlFFFB5P3JOiBAGv65SEVreJ8uMLZ58NRC04g=;
	b=g/Fv9e+XjL6tQjasCT3PYiyZ9LJYk0cztaf7Pz9NRjTsrSHppCylEcm69YPDNTbzrU7A
	 TSScdFzNdecff67R318dlMS4WBs1asIsxEiEnEQxLo6NKvfRC1bxeHZWv0FY0gLTyw04s
	 bR8BrQtpX8wlYQINglp22HagT75OE/jSkfCEmjqVmPfiHwUZ10YyRh1a7JY6aAEMqpkao
	 ivIQYv/f8LHO6Yviz5w8X7OanWh9TLx/nSlIPVU05duPXGmedyBkWeAJp98tVNcmzkSGX
	 JqhjOqU7r9VHZiXKUQkEr9CZIsD4ZYw6iDJ2LUoYFuEC6nq5GQFdBpQhIY50mRsDAmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676108;
	bh=yRFPF5tlFFFB5P3JOiBAGv65SEVreJ8uMLZ58NRC04g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FZTVq9pwwui6ZomdfukfByQr5aQdpA6/Bj/Yzsi4p+6fKcHutN/rMns+9gy/cd7wD
	 dhE22fUAmrHnwZlBXRBcCFkrTdN3QCHRsKI7b8CnUGMtVqwIdBiIYD8oDrmTLuE/KV
	 +7Mexc9+gN/AK64pFEIhmHT5cJRCO27Aj8AGGnkMcqrZMR+5zNCPPr7NnBy36VGntc
	 TzxqzC9CxGw/eFrguBOFrSTeINkP4PiUgY+17CUtaoSBFyNEJENVgNgnY+81zTz6WC
	 91WljKYAK/ySznOWnWj0e3wiz/146ZiVkv8oRmkPkzyMvWNmOtRTCg7AWrRkySrdPR
	 2TshdrYOF8j8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DFC740D15;
	Sat, 19 Dec 2026 10:28:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B78F3499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 125996065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QMeCdQdzTUlc for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 044C060669
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nAMshEmI
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 044C060669
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfixMsd5; Sat, 19 Dec 2026 11:28:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676094; bh=seSO7D+tpywysQmmIFDEvfopS4BuLUdxfhTln2Pa7oM=;
 h=From:To:Subject:Date:MIME-Version;
 b=nAMshEmILvtZ6TqVLNiCVjZGLnY2spMXtX2e8FEPSoDSVRZX2p5ahC7tTUf6dWg+Y
 /jEvX92tsjd1ygkmbPMX9FjiQDDryxfvzxFtJMsjKgmTGnGmtWRbjHxqhWHvN49BiH
 IyCTH6mxNhl5in1jGNFdL+0Li1NO6V2Gug6cknO8O8F8IX3L062qORmi9IoS0yv0TR
 tdn7oHQWVINygu3U3egYCb4JvrMXWkNEtZTRF3/u+67KMD9UzDQnDdylC/xusS2fCW
 gdNxni7LG4a3hD7zL/hPwzPMm5TrQyMoqJ0YLj+c+MamYDbPebSTADQPveRQBjV5r0
 qLFdUwdZAjQ1Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:27:57 +0100
Message-ID: <baba23cb031f6146875404cc3725a48a33f5fe0d.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAYucL2SaYstdso2NA0LhPcGG7GdZNmBblP1y+xGeKeaL0niWlElCBofWXtB+i+vnKkA5lTcNb9V6mZyZQLVLSuengEBfGpqqYe5q1t1M/iweW14Qe1i
 kudrBmW4GCp4dtteyTm3X6wWAAYdUkhVNMfnJ3EeQcc9m69G+CWLVKRuJvJm7m3iQrG6S7EycP8icrRqjMMMPu6ir3Lduq61EP0kvM1QZziKRDOGZq5edkmV
Subject: [Buildroot] [PATCH 07/15] package/lldpd: fix build with kernel
 headers >= 7.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lldpd uses SCHAR_MAX without including limits.h. linux/ethtool.h used to
include it, but it doesn't since Linux commit a8a11e5237ae ("ethtool:
uapi: Use UAPI definition of INT_MAX"), so the build fails when
BR2_PACKAGE_LLDPD_DOT3 is enabled:

interfaces-linux.c:391:51: error: 'SCHAR_MAX' undeclared here (not in a function)

Add a patch to include limits.h.

Fixes:
https://autobuild.buildroot.org/results/683/683b8f75f09dd68551ae33364335c9248f58a76b/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...lude-limits.h-for-SCHAR_MAX-on-Linux.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/lldpd/0001-interfaces-include-limits.h-for-SCHAR_MAX-on-Linux.patch

diff --git a/package/lldpd/0001-interfaces-include-limits.h-for-SCHAR_MAX-on-Linux.patch b/package/lldpd/0001-interfaces-include-limits.h-for-SCHAR_MAX-on-Linux.patch
new file mode 100644
index 0000000000..1629768467
--- /dev/null
+++ b/package/lldpd/0001-interfaces-include-limits.h-for-SCHAR_MAX-on-Linux.patch
@@ -0,0 +1,32 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] interfaces: include limits.h for SCHAR_MAX on Linux
+
+SCHAR_MAX is used without including limits.h. This worked only because
+linux/ethtool.h included it, which is no longer the case with recent
+kernel headers:
+
+  interfaces-linux.c:391:51: error: 'SCHAR_MAX' undeclared here (not in a function)
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/daemon/interfaces-linux.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/daemon/interfaces-linux.c b/src/daemon/interfaces-linux.c
+index 9b612ee..7bd7d36 100644
+--- a/src/daemon/interfaces-linux.c
++++ b/src/daemon/interfaces-linux.c
+@@ -21,6 +21,7 @@
+ #include <unistd.h>
+ #include <inttypes.h>
+ #include <errno.h>
++#include <limits.h>
+ #include <sys/ioctl.h>
+ #if defined(__clang__)
+ #  pragma clang diagnostic push
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
