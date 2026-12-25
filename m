Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2381606A326
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ud6ID4kh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHViJ3Bz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F1A760A8D;
	Fri, 25 Dec 2026 00:27:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lNMJ2u4Gs3H1; Fri, 25 Dec 2026 00:27:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB82660A5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798158464;
	b=CqETWuHaY9L1BCeNoIavCltP1V2ZVdQ0zk7Hw4DTVoH/ijmqbTW8wM2ebk2Q8ZOiefF4
	 ZFfz/v3WY2HxNXNrLl8RUgxKO6X787KOq2kADwy1olzdxAhuYkp6dZrgqHkQObeT6Tczd
	 iPIyjYrknoW7vndIuNnRPf3Ly8Kao64SJ1q8Z7km6oCwLI7DOyMMW/ixGVkaCfyFmzjxB
	 r/IzpX779gcHNWdJ82ORbCqpZKReB0hj7REZATTZs7JRAWHwGO50SNeyOBpXkaSN9SYwr
	 nv4Ribgs6PDsY32Btis4EwgGb+HIwiiAwZyHmAxFObPbPoA2fG3D8V/xoUMpSPUnLLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798158464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/FYYyEfGW1zOt9Gq521V3CO8Il++PizJq6EE54nmujg=;
	b=OGzA9kRSldF9Wx0cXAM/bcsq+yvCAPNrD63onSPbkZTHx6SPgfMFVj7sWNTnF2+hk1YB
	 HIY1gSqUjy6h5Hhd9WeMMSu383484we4loHPOmL8HBv7Utn7MuzEd15di+wYWKQWplKqO
	 UiuRuIxpYpvRvvN5rxUveeCDJmil5OmX5JuqlvGle3iovCWdckm8B2tRYoydJld5V3HzN
	 aM0vN9pdcDtdSswQAgx8cbG9fJQEETyC4BkyvVK/v3Np7mCFSRryjvdUdDZ2z+CGy57sI
	 lyZ/vhQuzREAT4a2A4C/4TiQXUnhF8kegXDa1yZLy/DujUknH0mHC1Me635UP1Oo98w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798158464;
	bh=/FYYyEfGW1zOt9Gq521V3CO8Il++PizJq6EE54nmujg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ud6ID4khm2spLxwqljTi0ssNxKvUoqoaHdYc7s1s9+06cYY3JZJ/wdO8xgGhUqrIG
	 P4AZNh2wB3oXpfc1QK9nnOAQJITcVA7jxSQtr6Tn0QBFSutvb8Lqank11+kqJOWpy4
	 9rFklyanRQXd9pb48jSQILK0bmFnlmhVDXja/KugUl/qTM17b0Q80G9th+t0UWHqIM
	 NcMjhGopMlGEpDjygSCMLBTWTvVLIxMnGucIwRB9+7A2HOvHkKu81zpV0wkMgkJKIU
	 ALLxu76a+IdV/bgUaZt6sCuqQBVer2r3cq5DZRpT6Okuk8ywD0NcZBu8dZgucoR0Eb
	 qDoandWFxiJ2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB82660A5D;
	Fri, 25 Dec 2026 00:27:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 506BD389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 365D44067D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DCg0Z11YiL7F for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:27:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1995E40674
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RHViJ3Bz
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1995E40674
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so29882985e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798158456; x=1798763256; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FDxEl/dPRrBkKTUyMSwu+TGscScGNVn3H1acSkdJpkU=;
 b=RHViJ3BzpCnEg7x3G4FQOirvTo+UYq6ObJwPkHOvZPbo2jBvxVRywPdSdcV/PSkIQS
 YxUCiefKU1dgQ6hOqDAliGp6vOMEr43f3r5fWVnXPmnw3ddsXWu7e3LdR1NY2XHvOdb5
 BvDdx8DmIsI7Re8vkf88Vv6Ly2peQ1uOdymwj+lbbdCP6cpQzuGs6oLIC8ugSlK7m2yW
 QXqKWcjYsKal4gsj10Wk3oDeGUvHdNmuacrXUFg33aZS25PZTEhkFJ7UI9eIKMrn324H
 es8/Ej1MOryhk6a5BdML5K9OrZf7Ep7XEJBNbzcU9d0ZN52DMKU0LxQrHiEBQ+PrJWbO
 iFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798158456; x=1798763256;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FDxEl/dPRrBkKTUyMSwu+TGscScGNVn3H1acSkdJpkU=;
 b=Yg+lfjhH8jb1xWjtFgpavx5DKB+hPDwsL7Z26UInTpKlChB/RFIQv03xnpvn18Bku5
 pZmrfvSQGbpnpeDNOYH/qp3Rk5YFOjYmlcje7IxG9dEPaiq7FrPfZ9nA1En50oZL86HT
 1W4UsjTKCE22HhJveAqSb/7FKblqAMFT/iuqhGJHhJfQJVmTah299TVVMRsUXEXSXuth
 3zEtIGkc7m5eCUiG8godiYljwj4hzDdSdr5SfTZfPVUw9+NAkhWOMPKnEuBMX8G7sUm+
 94c1yPMrGMK8wF6CBnovdcN+aOP2IXj39FUzguU24IKGNWoVCdpsBEVDXbMdxZgXPP1c
 78Zw==
X-Gm-Message-State: AB4q+uHzUkdHR75Wr7cjVYgOur0yB8tlYawXWEwqEdJUsDK2JA67K6Nw
 1nvIOK0/4nf3kPJsDA4RGAF4aahsvDYWjxiC5lIoK4XFqnYgI+vNK74rnoZsJUHPCrM=
X-Gm-Gg: AZFdTZe4VKNqNZTh/Gz+D6PpvQc+gJfeFiOPgvADIDSR1TGtA/jM4Xp+nWqlWgwO2zx
 z7vV/9xq37M8XyRJI6KBgLM+qg75PvLH6DlieOlqJdkTZ5ikfc5xl1cVqMYogWC2+O84KpOrfAl
 3KL/kG4W8Q2X2ieNg65ro8TbgkkKmufwxmy0GsVlF2SOakY6htMdEQpsfBUHCfXwja2cmVixSbI
 NmC80ZQENllXNOWDytH8ggojQXsf4cLp1cKnl5kzNd8gs1cAfh8xXbkkwjt8eLfF6tGZAIt1zJq
 U9OGuBTg6MIVaubHDsxa9TBenUH0//P0OXR/bCQUrlm4qyd3NLA4NCTlb8XJdqIMzUTSiW+pRmy
 tyMEMBgWuh3TKpxbDq6FDUJEOXwXIBN5MyA2r1asfUwzDb7247DvTTwAPKcw2BhIUBinIA5xH3S
 bSzIcAAjstV4eMYhu6s2iYsLAL4lYT019vGMk/yFJ1mKIN3N5zEf+ywdp6unQuvJyNufpJQiQ/J
 Os6X7oV2xU5PVVzHG76TBoDxZKRiD3TeiMm6mQJGpy6AMA+Wo22ZqWCZOG+tiguQimYumaX6gs5
 x2BfYWqoe23miOTO658phC+kfNkHwti6009RD74Y4CYKGJuOlh3Nm7Wy69Y7LORabZdfa9LcKoe
 D21admQ5J+w+/sklk1hC3p+AL6K1ANx9CfGLQZ1wvM+o61MuYftVLzcVjfo3UmmwXnilRjfCQdk
 12r8Tum3fe/ZEwMZKgAQ9Dt14h3T2KCgzjN7pKP7efRLXuV3dVYFtgp7rYmBTUzJws25W+XeT9K
 FU=
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id
 5b1f17b1804b1-4bdcf891506mr170760745e9.6.1798158455560; 
 Thu, 24 Dec 2026 16:27:35 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm281679285e9.13.2026.12.24.16.27.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:27:35 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 25 Dec 2026 01:27:34 +0100
Message-ID: <20261225002734.34944-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/msmtp: security bump to version 1.8.34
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://marlam.de/msmtp/news/msmtp-1-8-34/
https://marlam.de/msmtp/news/msmtp-1-8-33/

Version 1.8.33 fixes these bugs in msmtpd. Any client can trigger them
and they have no CVE numbers:

- Heap buffer overflow when the recipients of one mail need more than
  4 KiB:
  https://github.com/marlam/msmtp/commit/56a5aa37b233ee7a7099297b76f1e84d32cfac6c
- Endless loop when the client disconnects in the middle of a mail:
  https://github.com/marlam/msmtp/commit/fc89cffa1b179011a26d583734e8772f77998776
- Out-of-bounds read when the client disconnects instead of sending a
  command:
  https://github.com/marlam/msmtp/commit/836240a3bf38a0bf6677baa2980ff131f5e7268b

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with utils/test-pkg on five toolchains, one of them also with
static libraries, and by hand with SMTP, AUTH PLAIN, STARTTLS and
msmtpd. msmtpd 1.8.32 calls the pipe command with broken arguments from
about 90 recipients on, 1.8.34 is fine.

 package/msmtp/msmtp.hash | 4 ++--
 package/msmtp/msmtp.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/msmtp/msmtp.hash b/package/msmtp/msmtp.hash
index 30e1d19059..98d20647e3 100644
--- a/package/msmtp/msmtp.hash
+++ b/package/msmtp/msmtp.hash
@@ -1,7 +1,7 @@
 # Locally calculated after checking signature
-# https://marlam.de/msmtp/releases/msmtp-1.8.32.tar.xz.sig
+# https://marlam.de/msmtp/releases/msmtp-1.8.34.tar.xz.sig
 # with key 2F61B4828BBA779AECB3F32703A2A4AB1E32FD34
-sha256  20cd58b58dd007acf7b937fa1a1e21f3afb3e9ef5bbcfb8b4f5650deadc64db4  msmtp-1.8.32.tar.xz
+sha256  84e8fe2a5a80a1ee7802013b3fbdb846a3f27a4163cf37a1c6d7c7f888873ead  msmtp-1.8.34.tar.xz
 
 # Hash for license file:
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/msmtp/msmtp.mk b/package/msmtp/msmtp.mk
index 485d2a1c1d..1feba48813 100644
--- a/package/msmtp/msmtp.mk
+++ b/package/msmtp/msmtp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MSMTP_VERSION = 1.8.32
+MSMTP_VERSION = 1.8.34
 MSMTP_SITE = https://marlam.de/msmtp/releases
 MSMTP_SOURCE = msmtp-$(MSMTP_VERSION).tar.xz
 MSMTP_DEPENDENCIES = host-pkgconf
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
