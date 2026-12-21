Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AD7606A685
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 11:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AF/NROeD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=stQw0Rv1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 038B4405BD;
	Mon, 21 Dec 2026 11:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id msifz6uxVwKy; Mon, 21 Dec 2026 11:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13E57405B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797852918;
	b=e/HFcXMIWPmUro6c1nU6Or7oVINRTye9NSAkUSZjzaGOdWvpcgaq9e+207D52MDVsN0T
	 qUnhDjtL3+suaKAAwIPUVJiC13St1m5NJDTe/sXjpn6NkMh1i1QYhkEuigkrXrJ1TsYQr
	 w8cmXKIpBBWYR+UT2gpbqDiv+9xyifedX0A6+eLmrU4C6/sEAwgdjJpkUlL+AcAuUxZDB
	 MlHWXGXQaY/buXglMyrqeDCMzG4cjXRp4UEuZcojVA96EXv4vW3bMyEP+oh9z/eGEkm+b
	 apNEqJ3JKP5+sfX+mOk2YnWl3hW2HCgpmcjuDAudT5wbzFIQHVbX2BTt6IpyU5gQ3/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797852918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GTUE57l1ZegwsekSbIa8nTOVyF1VeMngP6AYcwI+H3Y=;
	b=imLzTvqxeP6ooul70IgbF3sz91tVFs4ntXTnGayKueYcNU+r642wD1U4LTxP5DO7fb/D
	 bvLjC5fXsT6PhDKAkV3NqXT+lxeENoGYSr7/0upIMrrYd9AeIoff6TOnNN0Pg6bIHsujp
	 fPcFzHJ29x7N3yn50j4IHlcoR8UsL5CmMhff1QsD5tcdINGAbC95dhoKoMn13gRIKULh4
	 zrGnxdU/rOBukkJvm0TaY8IF9jTgm5lvVuAnajZtKbZrzVXmgdG7bKzJMMU3Yu0SFxMBv
	 AUgBEXCCJ3h1QDtF0yfI0A9zO7JElqrkYCSRgK9Qx11NmcSfj+FKVa0CwqIOPkIi7tQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=stQw0Rv1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797852918;
	bh=GTUE57l1ZegwsekSbIa8nTOVyF1VeMngP6AYcwI+H3Y=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=AF/NROeDJeUtb13iRgxnqrPS4I4icl+Gn4H1sO5ByvhukOxXsaTFvBjOAK5KHJDBK
	 d/t52d43DOp5uIQM1FebyUr36rF4wfYfr18ebAKhYUL3YnGb+IwNJCx7BzG7Z3Twlo
	 pbcv2WwLAridIozRz64GMibydgLhTxtqX4XlN0b3OfyfC0oTMQ1Q85ze41n3opdxfz
	 XyH/gXGI04jOlmQ/EkivxTrnRQpm/Y09tZJOXFhAwtr9binwPxHVOOxQ7U8zB6+CUb
	 14a6HAWyEiBTOuoqJNavfVr4RrYaEeourvhyFg6BQUOI1OMOewFlpYjhP+gY18NrH1
	 C5bKHsJ67bYNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13E57405B8;
	Mon, 21 Dec 2026 11:35:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D6FA9105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BCE4C405B8
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UaOEJFVT1a9g for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 11:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAC9F405B1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::533"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=stQw0Rv1
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AAC9F405B1
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:35:15 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6ceed5105cbso1942278a12.1
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797852914; x=1798457714; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NzPhH6/pmhBuOOFarxxyNePNEAa17gD0NnfX5TPd8dE=;
 b=stQw0Rv1p7tbmJ1G3Kd5YAOH4VTcKAltLcbJx+0A6cQn0cWWEGZ62vnSd8VjVx7IM/
 asM1gn+kqXANCVPKXQukWm/7JcYfKWVEPuCk7v5W5rT8a1qF86hVFwJKg3JXJO4gLLFn
 B3Kvx0JWJcWVY9yBdLdgxyZ1bEzpyFihYMMUU7y0jqbaJgQMaZ5tK3g+5SVveY3ECbyu
 bJxxvKyZHQzXd1PptXXuCAbuPA7g7ePLpTIpmER2BhnnW1qWJTcBhueHYmc+h3rcnMgd
 IUpO41GZ2fJoggU0act0DeiGAM79vFGYM8XrMXQ0o/X1N3fuV+8W0MWreKN2pFy8AWDZ
 y/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797852914; x=1798457714;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NzPhH6/pmhBuOOFarxxyNePNEAa17gD0NnfX5TPd8dE=;
 b=0cS5KmGQmbxAsJuC9LgBlUPCueqT2VlX+sN+yFDJl9LpU7UMzTHycJhMIDbB7MRVJz
 HxyL/FxpEWcV+Rtyo/beaQwYIR9zDE6GfkDUvtnsgY47YbQbQPLL5U5WWQCb4RA/ybgF
 kwQ2ou6Oiqn3hAuacSWRHYppurGQcyCS4kPIXZtqluLrmK+l0txZVS2NkvnBet3nm2nG
 Ygp+rUSVDWpzTuptfevJlC9ntdCGOmbtjZJ2IjoI4n4K0AzbBjzX5gXVxr5AVhYzHgu9
 +5YTRLlBqBDYdn34CjgDoaqV0rd1fofMkJArDbE78ClC/qPTFwgUFVf33HxQK/DF9fTb
 rXUg==
X-Gm-Message-State: AB4q+uH/gyfW74gguuzsqBiVMfXLxyq7pgcCTbxJmooJF7Uw5MWo2OMP
 /UVkb3BrqKjtT8reE0iUNAftWARxWfBLUAKcsk+m8Xq5fq1R2S7ojtXmJEgIRQ==
X-Gm-Gg: AZFdTZedNaE1piutP8HK075+6msWAVpiHETq8bw/cJEvqq6iRqMgDJtvCv3Ag933m0d
 VVHZeKETUDSY1/XqDCY9Ptf8UJpncfg/EN93EJXU/7Ur6MyGq00wyF+NP7E8q5OsaAqum6ZJ6cg
 uKcrDcfrYNx28ipYYnIGwmykWmg34OElFv43x1ZOQqfcNf9DyFjwkrFPhRbvA0JiWLNfuhS239L
 pwVNc0LpLEbO44I972GK5KSYsxQTZX9ZMLtzY4eiy+5tiVc989wwa2441p4aG4hn+Qf04sqZCb3
 VApbJCflz5l/FBL0yW5jlzwGMU3PfyI0j1ON1MuYMSqqJAeeBkJAjPG6N/ulVQFW8kj0T3c/POk
 6MtBHTlNuZ/6rNXJRK+M2qnyQBdeQGSFORmOy/K8DBDE6I/2WrNBXwJqiniYS67UKaL7UXhaGFb
 Csu0li1SdVMBK1ApTOssj0ibDED6mVmfA84sQAAY6B7BK4/NZLHW/ylwVs5d2GTCqGQMVj1kKQL
 pJsGJTRiVpao5j+PjLjqNrLN0jLZwg6jrb1kpw3skLWyCo96K0+uSdARw72rj4fDHoyNJOApQML
 cZdk+FD09wHzr2x+PNKtHXrwqzoa0hXQy79tvgnvqnbMjYI83KsucFw3+xusRdryDnH9e3mhkU+
 Xa8JzHHw72P4BzvtnS+xnox883oRGsQ==
X-Received: by 2002:a05:6402:1ecb:b0:6d0:e305:8582 with SMTP id
 4fb4d7f45d1cf-6d0e314c97fmr1354545a12.12.1797852913396; 
 Mon, 21 Dec 2026 03:35:13 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d15ff4d300sm418768a12.32.2026.12.21.03.35.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:35:12 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 12:35:11 +0100
Message-Id: <20261221113511.3247843-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-canopen: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Attila Wagner <attila.wagner@onyxinsight.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream submitted patch that removes wheel from canopen's
build dependencies, as it is not needed with modern setuptools.

Fixes:
https://autobuild.buildroot.org/results/1db7c85242db43042243c3556f2e32a1451ba919

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 .../0001-build-Do-not-require-wheel.patch     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 package/python-canopen/0001-build-Do-not-require-wheel.patch

diff --git a/package/python-canopen/0001-build-Do-not-require-wheel.patch b/package/python-canopen/0001-build-Do-not-require-wheel.patch
new file mode 100644
index 0000000000..678cbc4af7
--- /dev/null
+++ b/package/python-canopen/0001-build-Do-not-require-wheel.patch
@@ -0,0 +1,31 @@
+From 1c8e32843a4949486a29a16557baaa47e9a6239a Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 21 Dec 2026 05:58:03 +0100
+Subject: [PATCH] build: Do not require wheel
+
+setuptools.build_meta doesn't need wheel listed: setuptools < 70.1
+requests it itself, newer versions build wheels without it. Listing it
+breaks builds without build isolation where wheel isn't installed,
+e.g. in Buildroot.
+
+Upstream: https://github.com/canopen-python/canopen/pull/695
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 98529bc..32a2ace 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=69", "wheel", "setuptools_scm>=8"]
++requires = ["setuptools>=69", "setuptools_scm>=8"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
