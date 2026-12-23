Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C5D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c4w4KM5e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lGsUAmGs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47AD660B4A;
	Wed, 23 Dec 2026 21:52:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_G5NFVBiNJs; Wed, 23 Dec 2026 21:51:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5967660AE1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062719;
	b=c5g8L/t/TuM7Inoux/8afOb7EmRnJjrfWrwE3qLx2g2M0bAp05JUvGx+J44jEcfN8dnX
	 jb4g98ptQFv0qX1ts8bUNreCoB/WqaCI5huhBoDfZ3ruIwVfdvAVteNZ4omwMi0SRoi5e
	 Lvq+ctK/oawp2cPW1i4CLRLG/VU2FiKCOkvLxmAPB8oSSZlKkD/cOO7es3bRCFtvZoIc1
	 u0ZZl1J/vliFCXzUYgFgM5cyOkmUf7l+cj04Va7X+pjRytoX9jPuc8WSfRQrcdB/P5Skr
	 bBTsLBQIYXqa/rA1XeffkEKtCSH2v6T/9KuN2FHIVs/qc6WJDWVbSbt/lGhE6i7yb5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hO3Sc+TzjGcz9HhUAC6Q4zq8YR3Wwd4XFrUcOm8tss4=;
	b=XrhzYJKr1PUf6Pf8RZlggFxVS9opr+chipcf0l8ZcWlMBMgReh+ytcWdDShziuq4taUC
	 csml5q+0w5r/iltAGloDllSNscQybTiGVw2Vqcv4gbJrdMfaj8nTfd4oXl5AqxZxNLTel
	 iYVFWgQJjAeLyg5E17vZILmBSQX+AOOxr8P9ry2ovi3xd2uCqmokacONUrDDD/WuFuO9/
	 P2aKdcZp/idLkufz9VR1a8fdmPrRPjvNPACpeIlPh3ruTa3X1b8GzqMyNpejD2pIuh/E3
	 XPsAgn/nxhFqYwoVzcD4zAJOAfff7RtG8nu8JWcTEd6J/yHm36j2xdnszrv1BKbY5RA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062719;
	bh=hO3Sc+TzjGcz9HhUAC6Q4zq8YR3Wwd4XFrUcOm8tss4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c4w4KM5ed/P2pydTND4SrYUrgeWBelu5JUlno8pTekLGDtxg3JvzFKrEm8YVWrq/O
	 sNvppZ2kRpz9SGzbC4pWA+HrxOkLBqhTtgQaOsoZ4xSg/844/ViDDCxblWMoCrKD7q
	 wJ6YlYfXeK5zZYOT9Nbo8yEOeOhT35uYdbwkLyD473xDBOHn9My9LfhLa1ELvH+AQQ
	 EPRRq1iXfrc2ZYbJVgW6f4XUmqCTGnK3hBTgIKf/vBCze5Rv9W1GU8c8OdxX3XAGhN
	 GERgU6Hk2Eao+xUk4/tFoOFDvw+VMtfJpvACjfKCQODkhpLo+lcB60r8qI2a/SxJww
	 R9Q+2s/qwJrtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5967660AE1;
	Wed, 23 Dec 2026 21:51:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DBDC61A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CE331400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vMepE1EvQsLA for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AB79F4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lGsUAmGs
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB79F4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:52 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFTxpew9kTaPgUFUxQkd1; Wed, 23 Dec 2026 22:51:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062712; bh=dsSXZx8gfLXRVJM7+12lzqSfAQfYA8KHtopaSQD/ej4=;
 h=From:To:Subject:Date:MIME-Version;
 b=lGsUAmGsouktI5F9yH0frRK1H1BrrDtfc+uHzOqr9rG4otl5aV5uyAdrNYevm50jN
 /DeYSpdUDFfrK1lntA14dr4CFW81GQk92RV0um60ElnGNEAE+4S7GFNBCfpS/5hW9/
 SyOoJfuxuQeldmcmiUQvJMV356HOMxcQTq1M+1+9FwH1n2QIaN8mB2hwz+PKxmwhnG
 owDutO5IyaFXL2Hum9YcAO9oE5+xprLrxlijux7rbqMwfSfoyX3jBvEgN6v8djWlJA
 xoPitNE/YLawnkm474i/uaiR979Xb3HJFkHvjF/QuodTm0nP7GTjnfytizEqjDJUmj
 RO9P6O4mtnddA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed, 23 Dec 2026 22:51:46 +0100
Message-ID: <ef6e250ccb2c71ea2354d32cbbd7737d008d1e8e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHyWFzfg0UC7d5wpher4TbDT553P+HsLZA52AM2YCtk9tyAUlLdNpegExSjHLHtiK6lbVxysRLgQLo7Jmw9I3LmCw2rwJiEGma5GlnzO8WnYYKiRmi3G
 dNOH664Q9YcklO5ranoUMY+Yullazs9zIojIBzkhtOds5Qe1wy+V/TqTV25Lwa1hvRld/tGpV4okzz9VmSzCj+JHv+oOdEzHEonIlBRIuaahmnbM3KBRbtMM
 l4kO4nZQ4UybHTNKxJQTEbp4COhjfgEplAewCU3FaAw=
Subject: [Buildroot] [PATCH 08/10] package/freeipmi: fix build on MicroBlaze
 with uClibc-ng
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

The configure link test finds iopl() in uClibc-ng on MicroBlaze,
but neither sys/io.h nor asm/io.h is available to declare it.
GCC 14 and later reject the implicit declaration.

Use the existing KCS error path when neither header is present.

Fixes:
https://autobuild.buildroot.org/results/2deb96ca25eaf56b44c7020b09ec8b94fccf4a7a

Fixes: 663f39c88c01 ("package/freeipmi: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-kcs-require-IO-header-for-iopl.patch | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 package/freeipmi/0001-kcs-require-IO-header-for-iopl.patch

diff --git a/package/freeipmi/0001-kcs-require-IO-header-for-iopl.patch b/package/freeipmi/0001-kcs-require-IO-header-for-iopl.patch
new file mode 100644
index 0000000000..190ed6a02b
--- /dev/null
+++ b/package/freeipmi/0001-kcs-require-IO-header-for-iopl.patch
@@ -0,0 +1,43 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:20:23 +0100
+Subject: [PATCH] KCS: require an I/O header before calling iopl
+
+On MicroBlaze with uClibc-ng the linker finds iopl, but neither
+sys/io.h nor asm/io.h is available to declare it. Use the existing
+error path when neither header is present.
+
+Upstream: sent to freeipmi-devel@gnu.org on 2026-12-23, Message-Id <20261223214903.1819421-1-giulio.benetti@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libfreeipmi/driver/ipmi-kcs-driver.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/libfreeipmi/driver/ipmi-kcs-driver.c b/libfreeipmi/driver/ipmi-kcs-driver.c
+index a9d4b2e..1959c77 100644
+--- a/libfreeipmi/driver/ipmi-kcs-driver.c
++++ b/libfreeipmi/driver/ipmi-kcs-driver.c
+@@ -509,17 +509,17 @@ ipmi_kcs_ctx_io_init (ipmi_kcs_ctx_t ctx)
+     }
+ #endif /* !USE_IOPERM */
+ #else  /* !__FreeBSD__ */
+-#if HAVE_IOPL
++#if HAVE_IOPL && (defined(HAVE_SYS_IO_H) || defined(HAVE_ASM_IO_H))
+   if (iopl (3) < 0)
+     {
+       KCS_ERRNO_TO_KCS_ERRNUM (ctx, errno);
+       return (-1);
+     }
+-#else /* !HAVE_IOPL */
++#else
+   /* otherwise, we always return a system error */
+   KCS_SET_ERRNUM (ctx, IPMI_KCS_ERR_SYSTEM_ERROR);
+   return (-1);
+-#endif /* !HAVE_IOPL */
++#endif
+ #endif /* !__FreeBSD__ */
+ 
+   ctx->io_init = 1;
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
