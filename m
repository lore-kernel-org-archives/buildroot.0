Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB13606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PrsvBXCu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BarBLssq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 254716066D;
	Fri, 25 Dec 2026 00:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpRZiLKrfanR; Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 12BC16068A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798158457;
	b=q5bWApOe4tN/nDvpe5/HaniDxkGZsgg6dbQxiNROm7VGbZcY/aQVOm/rcMwgZ8pwRSZs
	 CApIhFc/MfyqQk63AWECjg2clGzl1jtvDtg+1wbL4vJXL1T2zizT26F+ZTYEhVg1iNh/f
	 rVkhrMXzYMWqukVp+ErJAeBpLOdoL0e0ZDv3qzEYGBtiim8g5B7lU6wpxHiA51fHiC4Uq
	 QK5pZnAn4xvhOoc9schprtphwVpK0XAlhevtjz5Bm8ZmsR8696OUMF9g+co4W/IJQ4Wt1
	 tdsibvJoxh74WtbqJxglLIpGeL4ymsGGS6DPcwXltoj9VLbY+HH+wKnFXyg2ozkAA3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798158457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZPjl49zgm3FwiH7vQrojPX7SDLwSkwewcThMNDUuv1M=;
	b=PQBcY8gVSCHn/XoMqcw28XpcfgM/Q3SUFfmxPpv2/uUbkq0D5ybKdMNpyu2mv9lrAvcj
	 yOguidb4a2mXlAakK12l14Knq13WBDz3Fnv2mTH2+SrTH4PUHD1gpQsAWKHLgBQ4/6n3A
	 eTdlzS+vP2NYQKlhd/f4VSv08G5qrjNGhF7Ib4bfym5pJma/YdTGoqYyXIDfEoIIhIJal
	 Ch8eP3kVAwnDaGwmsqn1Hvx8BshDSYvgQJNunHUBsvwr1tE1XYSozE8+E0JXoehNpLW4A
	 0RY8x9LOCd16xEZlf3xPjRLklYr/xd5hA5jkg6YFb8Vh+1WT7tEIHkiu9ju7COye0wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798158457;
	bh=ZPjl49zgm3FwiH7vQrojPX7SDLwSkwewcThMNDUuv1M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=PrsvBXCuKrfgyfZO1KMmgkPYsCKbhNLFas+b7MsE/dp+MBUSlXUTioLeXeMxcCHn5
	 S3vjwpxQg/fMJU6BE/Llcxx2eg9CQUthCb1jl8Q72Lx7AHulM1fc8pbs7r4xaHaAT8
	 DSNWprfdYFfoLWfql+w2Rm7kyPiAxVGIq0yUxZdKEilMZk1ObjjlRm26JRjCo6CD11
	 ua4MBXtHmk7BHZ6Zxpiq5msc241eB19imvM7S5XoLImNhg6rfPsqNojqLiC74730P0
	 3ZfN6t0F6CK4678VawE0mxlyObKlMm41x1GZgvOAlPJmTDDNGKpN8a3Q925ZWr1wZ3
	 cU0LP+vlvyKcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12BC16068A;
	Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B33A3389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A4BFA406CD
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4mkJRdjNKOhG for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5138840674
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=BarBLssq
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5138840674
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:33 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so2054512f8f.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798158452; x=1798763252; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5l/14gO1PDZ7lP5GT91OkeCBchAurxdwLkCmCTLNcTY=;
 b=BarBLssqWpWc1mq7MLp7vakQi9bPAW0ME8beh9XLwUhlSyHNADzGrWwhZjM9TMt1y/
 opIE0m1K1eVmKPhpBZwN2UkC3uCtjtLfLh+aLBJ1IvwDvFzDsI+FI1nUbUeY5XUgYkIK
 M7QqE1DfXErS0I+oSzpcAgOCV+SAE5pi6hT2Vc4J/wOcVpGs039B18N6v3bsHuYzSDa8
 Q2KBGbRdRVbVbzymw5Un0JNI/EckZDCmwSPkDFnkvVpjFanYrTFaZ+8+OgHmtBCyYOh1
 2wRiuTNm3Bw48L6DGMcJxROlHO6OBszwBWoU0z4K1e61hKrEdwi4DdWDAwHwpPWeQXLi
 /P8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798158452; x=1798763252;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5l/14gO1PDZ7lP5GT91OkeCBchAurxdwLkCmCTLNcTY=;
 b=O35A2kdoLN/wNes1S56Zb4xy6qJjZBSqyS3dtXZS6OuJ2CWEcqItd9NoIK3oVzYxam
 P6wMrcLQ3gPhD3asKtlp1AJ3Qc024dxai8lkKVCF3+F+eQGj/jr8jqcXcNQtUctxcktk
 bFgLLO47BJUJ11ttEPDo7f6Xu/nDDjq3MQca2RkDlgielNK/iiLAgAUNuiCbM/FOLQrh
 b2VxO4YXTKNL+467NVCn/6HjPgXqRH0x90rXtTM5Qoks7HuVLmjc9nbGvtP7u9CU2Uph
 ZnlTPAdWTjefx8E0mU2MZ/9QpqrjP+jyP2VEMDPJiFmd+PEiWSDitiKOODG0G1SRvGsm
 EFAg==
X-Gm-Message-State: AB4q+uGnXLfcA81ty4ChF1mlHNCN9emCJ4zUu2RheG3SIRYMNbDPAT74
 XaG/DQ6EexodLOkegxeLl4Qt2JNNuPa1QRbElGo6/+th/WWQJEH/dTfFtiUEjBZNYo4=
X-Gm-Gg: AZFdTZcIqM8T3wdRlZ0MjTSHfx5wgwoqL4geIhJWUjUqHnTqRXznJKtaSbrrD+hSjbQ
 0rCh0IXur1jamIm+Q5X2h08NJC/yif/Q1BzbA4P3UG+Jhh3cON2oqDhBDypNq7usJSnukq7LTbw
 olyLv32cr54j/FgpR4S/IVYUvpqNZVpxviw7ZVN2x5L5DHak6XpZ5tebhVZT+dmICKRN7I851vC
 6ve+vCPQH8CL5os6nKqxB1GZl+9igH3eqQlJobIdP2uD7C6YjtydQf0cRMtA3u9Ook/g3mDqTIA
 fqwaSD26iKc4z95eD3YFd3KOMLcC+fF1pY4geAgm9cEuy8x6RhUlNEmz0HtUF4KGg7bb8YLpdzB
 wWzON+wCGFa0kwUwmmk35Fp3MNMS0KPLG4L6BF53r4o3cb7hVYcXNw7gxV3Ao7T70nXmvarWgEs
 lUxvzFo8NBpj/oSjrQLqHjI7CFAt7KS72WgK0k4NBX0KkDoL2QeLUg6yZvZ4sZ7vFkoAtj9RSIK
 6h3RobYEcJjrCW1PQjMZf60CVujGvWpdNWnyl9yIS++NX6B93dO35CAfzcrpXFwLV1FtSIdrYc7
 W1HmknVLdOZv2pqRCSLEzVb1CXZEuV+TLE75/4XK8MdDiEl2YkJH9/hnDPKAHweZpIzO12xPjzb
 iZlbmtygSCouXSDXwPyzCYzdkrnQYOnhb+jYK6uxT01UehUwT+63OptkkQYFgNxg68jsBAPuqN7
 lfBU8Br0hIX7FJGoqwk/072o7HjcZbtJ06F87a5mpcRkO7edYhW/lLFsTikLm0zpPSS0mDCRbRm
 zln
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id
 5b1f17b1804b1-4bdcf8cc7famr186538085e9.18.1798158451843; 
 Thu, 24 Dec 2026 16:27:31 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc9667de5sm194877285e9.3.2026.12.24.16.27.31
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:27:31 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 01:27:30 +0100
Message-ID: <20261225002730.34852-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/uhttpd: security bump version to git
 93b05e0b65
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:

- CVE-2026-55612, CVE-2026-55613, CVE-2026-55614, CVE-2026-158325:
  HTTP request smuggling
- CVE-2026-102338, CVE-2026-158309: memory exhaustion
- CVE-2026-158308: out-of-bounds write in POST /ubus/call
- CVE-2026-158925: connections are never freed after /ubus/subscribe
- GHSA-788h-w5m4-j5xv: heap corruption in the ubus list method, which
  allows remote code execution
- GHSA-3xm4-mpqv-q3wr: crash in the parser of chunked requests
- GHSA-p2hf-3hpj-hfpc: unfinished requests block all scripts
- GHSA-8m22-f4hp-hpp4: out-of-bounds read in the ubus list method

It also fixes a crash on aarch64 that came with the libubox bump in
commit 815bf082f0. uhttpd died as soon as more script requests came at
once than it runs in parallel, which is three by default.

HTTP Basic Auth now also covers the Lua and ubus URL prefixes.

The hash of uhttpd.h changed because of the code in it, the license
text is the same.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with utils/test-pkg on four toolchains and by hand on x86-64 and
aarch64: static files, CGI, Lua, ubus, Basic Auth and HTTPS.

The patch applies to 2026.11.x as well. It builds there and works with
the older libubox.

 package/uhttpd/uhttpd.hash | 4 ++--
 package/uhttpd/uhttpd.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/uhttpd/uhttpd.hash b/package/uhttpd/uhttpd.hash
index 015a04af5a..6397042a62 100644
--- a/package/uhttpd/uhttpd.hash
+++ b/package/uhttpd/uhttpd.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  5835ced5fd67358b95c07d41a3e2a5991719048f99b5d43bf191287524d8fabe  uhttpd-506e24987b97fbc866005bfb71316bd63601a1ef-git4.tar.gz
-sha256  b98de120bce554de7d205fbc5734c2b72973e55ce36ef6403510c4583cbe2e14  uhttpd.h
+sha256  7c4073a41e3ebb0474719fcbe77bc622eb7ad22ea5646f2a96a1d0f9e38543bf  uhttpd-93b05e0b65d91c23c5aa8fdde378df1f174ec71d-git4.tar.gz
+sha256  cbd046b4bd4607dc283444556cfd4409ff885c1e5b76a2b7f5d8212be97e11ed  uhttpd.h
diff --git a/package/uhttpd/uhttpd.mk b/package/uhttpd/uhttpd.mk
index 2adf409487..02f5015c81 100644
--- a/package/uhttpd/uhttpd.mk
+++ b/package/uhttpd/uhttpd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UHTTPD_VERSION = 506e24987b97fbc866005bfb71316bd63601a1ef
+UHTTPD_VERSION = 93b05e0b65d91c23c5aa8fdde378df1f174ec71d
 UHTTPD_SITE = https://git.openwrt.org/project/uhttpd.git
 UHTTPD_SITE_METHOD = git
 UHTTPD_LICENSE = ISC
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
