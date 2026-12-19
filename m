Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EAD606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dzPEaBYq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=G+mlkz8s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C46A960680;
	Sat, 19 Dec 2026 15:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypcf_S6eZeKA; Sat, 19 Dec 2026 15:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5B206069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694393;
	b=lPOf1Uqt6/Zw4lgUkOUbjqmQvsOEGZx0JjXsjX+/fV12HUWfJGBwY6BZVqVd/WMoBSs6
	 kdQmV9E+MlPFcoFmt8JkaznjnRgPJWuXrWx/Zfs6LvOcLhHyHFYHyRYVp7PLMmUjNH6Aq
	 rw/QYlwSdsRUVlPyXOT6bBmrvFGe1cmxr7W+gkiHVxQR4/m4V+qlbaC8TABGjb0gU8wVL
	 mye8Q70V6sZW9pl/gwuR7EgUu13jwJnRDgyYUKZYsXSfKscb9pwTSClGS5q0mxwPMhTno
	 BDi4RdGOT16ntlJuFRD79D6Idjb6hJlk0uI0g7DmKqk8VgjUqNUZeeVrWFHhRdgVQuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ufip9y1/JGN0TDhs9Pg1oW4ev65/BxRaODV/bT6AnHU=;
	b=JtzS4lftiCgDEr2dLpaLG4xWLsYFpPXrYNzn0ik+VNG02lapPyDXUhdF0a6T+t8ahKV/
	 NyYgh2U7yYnVM8RdX9LNUGHLVUj4+/lTUg2Q7xof5qph/kgWpm0ELkbd63hXu3n+qmuUs
	 BinnYO28uvvHUylRiIpBAyzOuywTMTQvPieMZAQm5bJ7vt1wnsND7dSrSdwoLoG0kzAcy
	 IPvc4ju9KqTjkZXbSrzXyZASYyc/8buE4JIyz5EWiS2yHklfRbS6ZQv1bJOb/nJXtyGpf
	 m8UG6dBNRV8bMUZP77W2BtW20KPSLq5/aiMCGGTewFV3SusifzKGszU/YFMD6NYbGRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694393;
	bh=Ufip9y1/JGN0TDhs9Pg1oW4ev65/BxRaODV/bT6AnHU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dzPEaBYqMZIhPWFVPlbNXTdBOXFGtn44RYW4r5jQ0NR/ZTnER+s+310HERTemJlMl
	 nrrwjFWP+Y307+OZImX9DzArWKgQNaDPhJ+Dx9SCegeGBF5XOAJTDmt9a7bOm/GWo5
	 9xem9vt1O5uqosUS0agpgqcPCdBjbjkDlAGc1Jh1DJAuOEeXqG5f+o4QSt+bk0pnnf
	 /B3Z5MxGQRPyGz8Jjrefr+0QY+CpRyO2xK1KaPGTE6CRFGXUEQNT/F7Hg1Oc9YRk0L
	 jI+WDADWI+ZLQIYnpKDNiMDSyoFkhqOyclReDK6ZbBCZ/4AG0c8YzP9Ck0v9Cl1HD2
	 MrJ63w5UPH6CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5B206069F;
	Sat, 19 Dec 2026 15:33:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A83D1A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 606E140D08
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MQul_v0U4gpF for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C4D640D01
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=G+mlkz8s
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C4D640D01
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQaxOEg8; Sat, 19 Dec 2026 16:32:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694376; bh=wPJqlSBvvztpEx+io+fZdT9qPfpj/cIWy/M4yVgx7s4=;
 h=From:To:Subject:Date:MIME-Version;
 b=G+mlkz8slIcZQu7IPyetFwzAbgaMk16h/JAcs++oLqe7WHllXRfExP6fGzjO0HTDK
 mzPDHkAYzv9mQZcJUIwF18wxCHP1TiqDZKCDAv3Zuvu45FV2yfa5e4ycpxdyggpa+w
 y7H5y1rvErLJULTgJcUwmfMBmSGVUEVgYhPfyPQo2XaFPqjayWUt/6tQzy+XTG0l0G
 gmlwz9k7HoE1ejxyBc6qU0dzY2cWanlGAu4lqLX3UoAS6GBpvt9sueEPpIdOZLp+TZ
 4vpj5KzVm6GwFnpszECIvwY1V/VINpSUnCt/SD7BgB91Yd+KDuHd8DEr7SVQcKmNIK
 9qHum11yF6YzQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:38 +0100
Message-ID: <f0fb9bd40bf0f5c1f979b1dbf904b89fa8ff8d8c.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJhjnaW8801TqgmE9Zq0VEDkRTLqSFWqw5+ELC1i92f3VjaY+bW7bV1ELKSjeqFNa5yjidBLn/DYtONAFgN1URGMsH7gP5j65u5iSNehPBRexx9ZMcWs
 2RDBIrv/PAPR9sGN1JBlr+3HaqDsAUpIa2D012BI7egg4Ld59Bvh8Mh4iSF5oJ+LEYE9apUm0n3f9KAQpEC1DXXY54I3Ptbyiu9cuCYK+VjjiKWp/d3Ua31h
Subject: [Buildroot] [PATCH v3 07/15] package/lldpd: fix build with kernel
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lldpd uses SCHAR_MAX without including limits.h. linux/ethtool.h used to
include it, but it doesn't since Linux commit a8a11e5237ae ("ethtool:
uapi: Use UAPI definition of INT_MAX"), so the build fails when
BR2_PACKAGE_LLDPD_DOT3 is enabled:

interfaces-linux.c:391:51: error: 'SCHAR_MAX' undeclared here (not in a function)

Backport upstream patch to fix this.

Fixes:
https://autobuild.buildroot.org/results/683/683b8f75f09dd68551ae33364335c9248f58a76b/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- replace the package patch with the commit merged upstream, the code is
  the same

 ...lude-limits.h-for-SCHAR_MAX-on-Linux.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/lldpd/0001-daemon-include-limits.h-for-SCHAR_MAX-on-Linux.patch

diff --git a/package/lldpd/0001-daemon-include-limits.h-for-SCHAR_MAX-on-Linux.patch b/package/lldpd/0001-daemon-include-limits.h-for-SCHAR_MAX-on-Linux.patch
new file mode 100644
index 0000000000..e9ee964db3
--- /dev/null
+++ b/package/lldpd/0001-daemon-include-limits.h-for-SCHAR_MAX-on-Linux.patch
@@ -0,0 +1,32 @@
+From 041e09075fa98cc0db1dbbcc8eea0bfd1d5fb301 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] daemon: include limits.h for SCHAR_MAX on Linux
+
+interfaces-linux.c uses SCHAR_MAX without including limits.h. It builds
+only because the bundled copy of linux/ethtool.h includes it. When the
+bundled kernel headers are removed to use the ones of the system, as
+Buildroot does, the build fails with recent ones, because linux/ethtool.h
+no longer includes limits.h there:
+
+  interfaces-linux.c:391:51: error: 'SCHAR_MAX' undeclared here (not in a function)
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+Upstream: https://github.com/lldpd/lldpd/commit/041e09075fa98cc0db1dbbcc8eea0bfd1d5fb301
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/daemon/interfaces-linux.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/daemon/interfaces-linux.c b/src/daemon/interfaces-linux.c
+index 6f744abc..e3f4d38c 100644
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
