Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3915B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kaCtxxyp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 162C240BEB;
	Thu, 24 Dec 2026 10:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jrdRvPmFyAqD; Thu, 24 Dec 2026 10:58:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2BC8740BF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109916;
	b=cpomGVhoRb0G4tNVS3J+3Ev9M02D4yxGpgec6r4zV0HpRtMX9CmkfFiai1ELvGcUvFhv
	 eWhZJKB2z/7AOwym4yBWokUMGtQ8d4hlSbuvVGZxeeHjig55oAPBk1jkroocDgEN6RM7w
	 UYBo2IwRmeaXQHHtBQT0mDu0Y2bZ36V1Ye14j7lUHK4MIIasDv3dyZHGgnjN0K2m3eGFg
	 dpYrbHyxM7UziLSMg16sJr8dz5F3vgwp4p85yY0pqljaINf1eXsXRvezuK7nIcB3Wv5ws
	 qXceroMbh8OXiGHj8HindL4CNgcrl2sqdqqgSvt0gcJB+O7GnWAidi1XnDwsqsloG3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aA7ni8ODU29IeIgp3oGGZ3vxipJT5NPpwZaU2N+X824=;
	b=eWMeGhfKSVGomWUj5DBjFLdJVCIJ4kaKX0WirFMwNnkYcrOLQ6HkkRnSV3DSWJn59smM
	 Q046J4MX0jpPkBeagUgnRbObjqVn+VCJP7TwM4YMedPMAOiNJYN6v1yiwHZdTD4yZQELd
	 F0BM/eXVLmMFs4nocLOEmYVhgoXZC91UB/LuWR1PGFHIajVjLssPAZ5nlQ65I31YMCI5o
	 VmHeuWuJ93UlPmU1zwbEtxFClvRudwmd7sRSy8FlWgzdsvIyZF//eQuJK8uFD9yJ+f4Zx
	 D+ciqBAs6IvlGwLF1/jbZleVPQmVHqD1wHm1P4v72u4vLbJD2hVyJkeUL60Nh44y7yQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109916;
	bh=aA7ni8ODU29IeIgp3oGGZ3vxipJT5NPpwZaU2N+X824=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kaCtxxypsFnfGp4lmkcA8UByfMz5cfzF08Luu4wChO+riZN+iM+UfXdnGAnjdv6Fa
	 QzZ7oNe2BxOo7jOXaXu40peSy6e6jcb4beg4kh6EoTwutD3DZC1ay4QifEVlhkJ9Ic
	 +Fcf7tTsTj5Z0L+2TYdfDTFoj9jhV2wzNlhwPGjqg/B1tTk08gcANXJZYgc3T0cXc5
	 4540R0B4jOgqS2btd+8hs1rCVVsJIarxNJt55PX2e98WljU/LTQVNwF0I3UcgDbYFv
	 E3bazzdvNyvItTtlwYuGZAcpw6Lb2M4ioVUXPjnLf8uDuvV/X1lBn/DI/JZ43+gzsB
	 jfQtX2Noj2F/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BC8740BF1;
	Thu, 24 Dec 2026 10:58:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A7DC330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F00D460C12
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqvWmVb3ZFN7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2DB9860BBC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DB9860BBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:31 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso1653318f8f.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109910; x=1798714710;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7jD15L/lXCuA/emgaMxRSqtPlSVrXtLBBMSnu06SyAs=;
 b=zWQImSc2C3f6DJEnQgWE6+Vd1wVhZY/xGJELvxK510whbH0agP+nLxw4l3S4tf1sTz
 I9FgYfsBJOWvvFhXq25/8lBNwKCW/r+6Ux4M8I1ilnDPnAZxhiG5oaY43lrxhCRo0LeP
 U+t6ZjwTb6MgrDdePCwaQUmxICMNcMEUP73/etZc/ZHIwkFhiLAW7xw3fYHLLNNkLv1J
 f7mYCQandu2DNYSMR7VVPrih0KxsLbGnBbHUsb03RZQqfz5F2xKR7V5wn9Am26zSPf/B
 un2h3f2xKHpNUykdfQLL8uSSJpUpE4kejzM06zz25Qu003zvbC890cjMI6Sm7V/5i5pV
 fOEg==
X-Gm-Message-State: AB4q+uGR7EE6RirQJl2Rc1DiPLD1tXZSHCyKbuNK014otMA7N/LX4Wqt
 lfFJIWaXIncLiPfncHLDJk2rRO0nUVjVV2G2aaTqABxb5Ujosgvlh/RWVHjkqbBepKqUO+dS9Oj
 vGVuPefc=
X-Gm-Gg: AZFdTZf8fcXjbKLMtw3TZwDB8jly8ClYnPipyXeDRJDHnIA237l/jvyizQtSnA7tktW
 oGswCrd37I8ff2m5Rn9goxlrG1HMC5nLwKIMc8qMrzoDeTJnFE14DO/NhoTRKQZvpyLx/QXvC19
 JG9ofKgYMQHjac91JWmJBIPTTirNr7vWgoMi5SidulU8x1YQyNRLv7qK4FK6kDrJEcuItIxhQqp
 3rtsEDkMTBjThleV8R+C4B/Cf9NeEsU8zbgDutAvjUIKBW2uPBMD+oPK/cNxttWFV7/7p5I+ZNy
 c/mBJMTsG9i5MSaGlfWaCAkDM8TnNSRUPfYF+oHJQonakHKixKW/Z8TJ3uLBtF49K2hYHFPpetT
 5HwHH2MpJsuf+dM79l5kYfKFZWci+w1ZqoIJh+O68SlM7pV9OMIgnbobJHA0ubfa/zMUIFkGUmX
 vgj2i7g0GGRtQ9sb7ZueuPRxwO9xRHqMPsOPp4aILA+H1AElqu0j+Zu9Yyy/AyjMc4zY0CC3v2M
 UIATU4xASHFlYi0mi4vWojSUMVQyvp9Zx7hx0Efa9VjFQm1AkGP8aZ1TzCMh4NGP/DLXxr0V94k
 SyzHCGhhkcDInffy0BOVij0QOwq8r6Z2i738KgdnBjmJdCuCbF9C
X-Received: by 2002:a05:6000:2903:b0:4ef:f233:bfaf with SMTP id
 ffacd0b85a97d-4effe7bda26mr14192719f8f.30.1798109910228; 
 Thu, 24 Dec 2026 02:58:30 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efae474099sm30136405f8f.1.2026.12.24.02.58.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:29 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:27 +0100
Message-ID: <20261224105829.688195-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214170801.860050-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/mtools: security bump to version
 4.0.50
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes the following security issue:
> 
> CVE-2026-118384: GNU mtools before 4.0.50 has an out-of-bounds write in
> parse_vses in vfat.c.
> https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00002.html
> 
> For more details, see the announcement:
> https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00001.html
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/mtools/mtools.hash | 2 +-
>  package/mtools/mtools.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/mtools/mtools.hash b/package/mtools/mtools.hash
> index 13f34ce044..5c608b11f9 100644
> --- a/package/mtools/mtools.hash
> +++ b/package/mtools/mtools.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated after checking pgp signature
> -sha256  76dfea98d923dfc9806ce34bd1786aa9b5a39d70f56f26c0670a348c664f1d2a  mtools-4.0.49.tar.lz
> +sha256  6adccaf371081efb6cf2fe687c88746c0978bafeb9deed5c2b03992704a1a6ab  mtools-4.0.50.tar.lz
>  
>  # Locally calculated
>  sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
> diff --git a/package/mtools/mtools.mk b/package/mtools/mtools.mk
> index d4923a46e5..a9c1852076 100644
> --- a/package/mtools/mtools.mk
> +++ b/package/mtools/mtools.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -MTOOLS_VERSION = 4.0.49
> +MTOOLS_VERSION = 4.0.50
>  MTOOLS_SOURCE = mtools-$(MTOOLS_VERSION).tar.lz
>  MTOOLS_SITE = $(BR2_GNU_MIRROR)/mtools
>  MTOOLS_LICENSE = GPL-3.0+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
