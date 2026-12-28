Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A73606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iNWzIyRo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMFUmr+D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2996E80664;
	Mon, 28 Dec 2026 09:26:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4bIQe2GUDyD; Mon, 28 Dec 2026 09:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5114080619
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450007;
	b=ihZJrnOqNlOs258N2b6uRY0ZsCY6EFzaG/rvfuFKNRDE6W/P2AuFvoQO8DHufo4SkuTQ
	 b97Ey4xD1lNja34e9kxCM7/QdEs+vezCHvE8pQZe7WhxUolLkivngMkSrmorcMrB3W35o
	 2CmRx2wzs73ngVD2YS9ouCuRX9XIWzqhafj9HXPrmKNzNX+Vdvz0YwqfHQ6JfiAzv4YKp
	 eamf5ti4g3kw5QYH2Yq4DAVdJfpxNhEaudbhv3c4R/+Va+rTE5Ry4WacSynnrqv8UrL0D
	 HmvvxpT8HyOUNgkmdExoD8vHjbBS6ejgBAFBM53oCHClqj3gK74yjDzXvLEFfMbpNBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ysUfWQt4aRy4O5/khT4UdpXEXIMPJjJyvnXycKH+uuY=;
	b=VCGaq6RdXmHG1noRSS9O+dPPyp/m5rZUSpIO34+KPMtgMP84r90x1pzeFljrKzzZKBhv
	 aYwXajSYn80r7vuJiAzKPAdJ/z3jxjNGetpMbJuls+WGGCbl1XGqKf9vQsdy6zXLjngiG
	 QLQccVq59+/d8UJOsx5L0iWe1/wZLoTsQZBQzjj7Th9GUUqKRoccHWCSSkFYUq14knjbe
	 5Ej2LKwEsmqcSy7qE0qzlsLlSMEbzDjFF8Tm+m/yWhdKuGHxdnAaQoUEohruKU6+pOt57
	 kCte3J2H3HEQFDMDnIUrD3WiOl5tv5eWdy507YZMUEPOVph5cKvDu4DSrt0PHTVGyPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMFUmr+D;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450007;
	bh=ysUfWQt4aRy4O5/khT4UdpXEXIMPJjJyvnXycKH+uuY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iNWzIyRoQzqmMbYXKks3wupXNSF4z9fwzR4/c3KvHsU/hmpYKc1rAKTjjPoK+35JQ
	 R//3A7ANCrvaAIf/aTbCxgemknixg0QTdUkz6tuJ6c6yGQl4yvYb37RsQMJUr3ILpo
	 NJU0EHJuPV+GLCry3hoTmb1CAGWLPqMerjV6muDpIwpBM1p5KeG8B0J/oPYrGIk161
	 8wtjDx38lNzugZjPvla/vPVZNsrMqHXUJSELcAUVawIRUqHmJWHdYPIMnazNlytkwh
	 nF1nMAz8c87ecLKuxEegwqqGgTVkvZhnmHhq5R8G3RHT8jk4DeQ6b088QEM4Iv8jO8
	 9DjeQNMLcYusg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5114080619;
	Mon, 28 Dec 2026 09:26:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 089BA43
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:26:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E26F080619
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HmXwyet1RiK3 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:26:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9B40D805F7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gMFUmr+D
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B40D805F7
 for <buildroot@busybox.net>; Mon, 28 Dec 2026 09:26:44 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so2476275f8f.3
 for <buildroot@busybox.net>; Mon, 28 Dec 2026 01:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798450002; x=1799054802; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VIfrVrR47qrqySTrURjEm4lyMxNr+RFSvDkAqOT12xs=;
 b=gMFUmr+DTyRx/rv4xIhS4H8akEApugfu5U0lOU8/gg7NpVQcYM1fpcsARaSwpc2Xq/
 rZbI9vJ/+HjnKKZyWjCiyZ4IelcKnL81dKSoZbrPLcd9lIyHHihr1SSzaUoIUeRk5qOl
 2u2I719JOGlIP+Vwllx/4CTbXyx6SIyO1OlnrsJPQdHSOjW3cL79N3Z1h2jui0TjYS3W
 d/psg31cTM2mBF0lL8depaIN0jfg5lMPemLacIFTBtbyWnmHnAaPxcmhS9ZnA6gqLLfq
 ebwaOn8V8femfggbdRv/49MMfDe1YDocLlVJ8G/L804JC0VSJYyxuJdLINkbKVSE2NnR
 P6Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450002; x=1799054802;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VIfrVrR47qrqySTrURjEm4lyMxNr+RFSvDkAqOT12xs=;
 b=DjV9aOnk7/900DYrbuyTstHUtnTM+C0eRhlA0WaqVM7DebdIRB24FCUc52NEuDiWfY
 xQkHcLKhGC3S1lUzC4wyx8swfMGgCp0K2/nxguDccTsRcV5w/K5zph+RnsNCj2L7+ren
 aZ+l0hcAOIC7u7+AWGNZ8yzLFuJ3TVCI8aC9OWwSsIUD8O6XXrEz/VAUhAB0h9eufFfI
 PdLNoCO7MO+3/JPqvOqWx013usEuMWlXza+fJr4mskiScYTHNTZn5FJQ/sXKmCi9cD5c
 Z5zu2kGBaxK3hi6QSnBuHMUD5WGEkYo6ld/STpYRlwiKUi76/B+YlK32VSx25z+Xxc4l
 I1zQ==
X-Gm-Message-State: AB4q+uEWOIjGJ+mYgMqdFBZuJ9HNdXChXQbQa5Iw0QmVNoTiuO4a13HN
 AUtz8e1icxhdvx0pspX5kvLCfQzkKZdxTOh7TCyX+abLdQN//Daa7tpnTAKMYQ==
X-Gm-Gg: AZFdTZd9L5f00r4ctjtl1zzu/ViPByWWV2Kl0Q0NDSiKVbBenvi0TPOLKx3y903PZxY
 ff+FBo6Z4i69hM/QyNmUrbJxbwr/UqGx4qRsADKh4dj9In9M9ZgcQDrUGdDEE3XyWPGe0sxlti5
 0W4tPgDSAXd5ax+3+vgpbTOcgrUsgvlEkA60upywIXwj4cgiy9M04a+pBEromZF9QQDlb8kgvwb
 6eeGTsvwf6jZmGPiQY92q/PxkbAOfhAwY+y8Taopwgy7+IX9YOj/z442f8F3w+lswe2K4WLGlNO
 4CmQ8SqXGxbqxjWX+9LdtGKr5yAmDSQiZr+kii46ElwIzPuuME8BRssD48pljAsTibk58H2Wmnh
 mattk7B6w3mJ63Uhmg0fF+qZ1jb313UoJeWsFL3hwCAsQgbIPAH3FIXgmPfOYQaz1yDh3b3AP1C
 dxBmcUPr3vDwmFFn8N6mTKbRCghL/NefLYtSSiuF/WVtHHQNWw4NRumHSmcAjiXuqUODSjg2ZNC
 IEEhLKkoZvPhTC0FtiNTwetu9dkodI5upTs7Yy/aAzjjvVD18hft0HWoFix9nhcMSe2iCunysHs
 JrxNa7UXLYLJ1S8VklziN8UCQ+Jgk9zKqpBKDfskEDMBAVg9Do6E/baTpg2o1iOI2Mxvbd5c9mp
 EWH6a3wr7UOmAfCrJCj/NuG84sq0EEbIY
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bdd4b23460mr295965385e9.23.1798450002402; 
 Mon, 28 Dec 2026 01:26:42 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm688383745e9.11.2026.12.28.01.26.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:26:42 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 28 Dec 2026 10:26:37 +0100
Message-ID: <20261228092638.403230-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/prosody: security bump to version 13.0.9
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

see https://blog.prosody.im/prosody-13.0.9-released/

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/prosody/prosody.hash | 4 ++--
 package/prosody/prosody.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/prosody/prosody.hash b/package/prosody/prosody.hash
index bde166b79..62a2cb136 100644
--- a/package/prosody/prosody.hash
+++ b/package/prosody/prosody.hash
@@ -1,7 +1,7 @@
 # Locally calculated after checking pgp signature
-# https://prosody.im/downloads/source/prosody-13.0.8.tar.gz.asc
+# https://prosody.im/downloads/source/prosody-13.0.9.tar.gz.asc
 # using key 32A9EDDE3609931EB98CEAC315907E8E7BDD6BFE
-sha256  14d8da7369e38d0eef34915ff44099bb842eba4cc5b931cae782e02feb9c6226  prosody-13.0.8.tar.gz
+sha256  3dd7ba6f511caad807ee1467417be835356f5c08359a0b2835f725ccd57864c0  prosody-13.0.9.tar.gz
 
 # Hash for license file:
 sha256  abf5e6a32ab542ccba5861eaaf7aed9a86b8306abfe2c329646d54e43176dc0c  COPYING
diff --git a/package/prosody/prosody.mk b/package/prosody/prosody.mk
index b4ecde524..b328bdf8c 100644
--- a/package/prosody/prosody.mk
+++ b/package/prosody/prosody.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PROSODY_VERSION = 13.0.8
+PROSODY_VERSION = 13.0.9
 PROSODY_SITE = https://prosody.im/downloads/source
 PROSODY_LICENSE = MIT
 PROSODY_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
