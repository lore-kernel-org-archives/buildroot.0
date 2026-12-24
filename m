Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A62606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ze8vqyfu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XVc3wOxv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DA27B80E42;
	Thu, 24 Dec 2026 18:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OwqjhreKYUAO; Thu, 24 Dec 2026 18:00:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2A16080BCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135249;
	b=GaZiyz6R/4wcOTG+dGrbBkJTKvYSvpXd2/fdzPGDgjhP5IoRIO+a/wuZmiAWCnOCuOPE
	 FDiOYbnyeg9H2SfB8mT/YgGLlPgllmJRJn2rJFvMhQFCfVTM512R/d6+8ytieBZoYOWCf
	 lxc+B9nktDOk8pNd9CuJ3hGIpFaq3nxPUTu62DDChiaGdlRrnpCzkxX7lEippXXJokBch
	 8pYqem8kaCewN/kTvAfIwLid5qwloIR9pTm55JDEFAB0tn2rtvY4/eJlGOBLWNM9ux/Mj
	 FPH35y4okZcFuwBtNzSgEqH2MENF3i6MdaCml8ieqmxjUR43nRKAKt0g3/VDEhzqjyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135249;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2xrzqmQoMYQjJJ4M3Asis+xyh2OA6GBupvezpW8mcFA=;
	b=DJWnPoQKuMMnxdSpu60wG8TUDQoUTNinZqAqkuuNUYKLCHDKK+/kia09wMvPiauM++X0
	 Mh8/+IQG8MaR+zmwG+dLyX8kiEr4B0VZOTe7IDga4Xxwbnvc2jQ+O4TehIKIwNIdgxzu6
	 bjsOK4iOMd8G7SROCtGtkvsPxAWFJolmUSsLA+OF5Zin3VOFOK2bO4izxrt9Aq4E0Jf16
	 Ig40GKV58Fmb+6pCSX5xOMdALYmF+8kJo0vTvpXvnbB8qrYbIudD9Jxh/nDROpeRe0rlt
	 HSHxIKWvkNDxpt2wI30DGXtWDszjt9E3GXEUO4+rAxPC0cSNVq8Pa2SMw5jVUMog4iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135249;
	bh=2xrzqmQoMYQjJJ4M3Asis+xyh2OA6GBupvezpW8mcFA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ze8vqyfu9XTJr8lM3MFY7lpclmwqXmPXm89DdCETKa0ie6KuCvLKqordzQI6LPwF/
	 65QQUYyxZz0KewljpGzrdb5WwcnwCQpPvHc/8kbGR6nGwLFOp6ewtoQqLsyIbKnQzJ
	 FW7SW2xuBh2ZMA/hGHPCpTkOHFOx+8ULP8f9Sw2NqHGPbBDWab6GOg1L0MfqMj8kEP
	 yAA+fRbvvy5y0t6NhEm1pA5oYTniiaLwP/GEUZuB07Podnph1oS2W0mlLSWaA5MpTV
	 lgjXusnxCrzOrT4JKpgkBQOihKv2jQx6ccdNi88I43TGt9KWFgxTo0ruMTXHHSlJ12
	 KVZ7/Mvqg7UYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A16080BCD;
	Thu, 24 Dec 2026 18:00:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BE4F75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6181D4019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2B3TdrcqVOgF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E18B9405B7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XVc3wOxv
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E18B9405B7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7KxReZaFTWRgn7KxBSLJ; Thu, 24 Dec 2026 19:00:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135242; bh=nrKtc6SwY7WmWqfjEyAYJCU3pnyNrV0+vRZYlLRSSf4=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=XVc3wOxvb46lgsOe5PNq/r6ia4cSrKz6LPhpMNpdeMKSP3Z8MbJgRiZdin9+ziars
 XlIfbIUqFXbFzFLyAnXEHEec1zJnlXPE3QIEMmSsgRuYNsqQ5PCIVXWKL1cAZIjM3F
 TjN26IxmZGAwCJ+5/FP6Of1IaOahAzn8L8U5mP8o+saXUl1Hgd9Hc/OQufdZW5pppx
 gUco/CjCtK8PhpMHXcETHHqMIxSwlFNRawY0SxXJgj0gxLI9AE7VjRQaaEjHyQvT7c
 YLCNUwqHZr9L/QMQJoF4zzbB/WCk5z7I0Rpfw6dCGg8YGlHMe5oKxOwQI77SV+LMKq
 eMRaCeNtV64Kg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 19:00:42 +0100
Message-ID: <179813524208.2708924.4955068506897946064.br-v2-2@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGny6eCO5s1rWqXi+42WNj08LVzrA89x2Opj/pGOIFeAwV37+YPcJTur7aOIF9UURI7mTOQRauk9ySFdO43XKOXRSMdxEzb+SgTJRPfuTmbegS/0zCPX
 hNRGbUtrToc+4M8iozqtR/qP1q8sbrv02i2RYbJCVvgVKyIjHESgd5+POoKtGgf7qgV6hrd/E3r63/8FPfTtlQ88XMrwwJARqhIHpaUqkE7p500QeH3S6eFC
 ZNr9hKUk7h1hGkbY5uK1DuSCfkutMwFlJDkrtIToNcwoNcZnIQ8TcSJVhcW8V6aM
Subject: [Buildroot] [PATCH v2] package/libmemcached: use glibc or
 libexecinfo for backtraces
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libmemcached optionally calls backtrace() and backtrace_symbols().
glibc provides both in libc. On other toolchains, build libexecinfo
first if selected so its execinfo.h and library are available.

Otherwise disable FindBacktrace. It can find GCC's libbacktrace
instead, whose backtrace_* API lacks both functions.

Fixes: https://autobuild.buildroot.org/results/5712bca9275db3e991de389e5355ff7ce0e15a7f
Fixes: 7205df8a4f3c ("package/libmemcached: bump to version 1.1.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Explain why glibc and libexecinfo work and why GCC's libbacktrace
  cannot provide the functions libmemcached calls.

https://patchwork.buildroot.org/project/buildroot/patch/9630d34a20214b8681967eea28013246ff733888.1798062664.git.giulio.benetti@benettiengineering.com/

 package/libmemcached/libmemcached.mk | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/package/libmemcached/libmemcached.mk b/package/libmemcached/libmemcached.mk
index b72f127a1d..82fdfcaa84 100644
--- a/package/libmemcached/libmemcached.mk
+++ b/package/libmemcached/libmemcached.mk
@@ -21,6 +21,15 @@ LIBMEMCACHED_CONF_OPTS += \
 	-DCMAKE_C_FLAGS="$(TARGET_CFLAGS) -std=c99" \
 	-DCMAKE_SKIP_RPATH=ON
 
+# libmemcached needs backtrace() and backtrace_symbols() from glibc
+# or libexecinfo. Otherwise FindBacktrace can pick up libbacktrace,
+# which provides a different API.
+ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
+LIBMEMCACHED_DEPENDENCIES += libexecinfo
+else ifneq ($(BR2_TOOLCHAIN_USES_GLIBC),y)
+LIBMEMCACHED_CONF_OPTS += -DCMAKE_DISABLE_FIND_PACKAGE_Backtrace=ON
+endif
+
 ifeq ($(BR2_PACKAGE_LIBEVENT),y)
 LIBMEMCACHED_DEPENDENCIES += libevent
 LIBMEMCACHED_CONF_OPTS += -DENABLE_MEMASLAP=ON
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
