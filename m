Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FEA606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LbEeoJTD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B17A4608B1;
	Fri,  4 Dec 2026 13:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TJKYSrBPM6G5; Fri,  4 Dec 2026 13:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CFA17616B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389386;
	b=a9a1iaA+lle9Pu0tRmkLx4NtyTy91cs4Sik8mt/cB9irRsEEi/0lfdji6UMCWcbRWmHW
	 Uf7ZiUvYI20FKsLi1Ix0APbdnxLbWI1Tg3TsAkDt4PbvpLcFArageS0+dRLOKX3aSl2nH
	 doS1lvstufgKqaNGIab5oRw0wV02XtuIilZtkb6v/kq+omhiC+FsPt6rTKkP/9hVSyZ8u
	 +DolcxBBGWEmY4ZN9/+HgnqR+LBfnTo6CiuMG1qfA8951kpahGzP9ZmPhFbpjmTecxhZG
	 PCKnPTlCdmHW9mFGmjOs8Wb8itXEPpm4WznT6tGonORaooQLwQ2lp4o3iozafndTsEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AWx3UKTcP9P0t5VNq0jAkSsC231g/vq6hyAEcqgBW1Y=;
	b=YenURLYKwT7BNVmqeVWA/JxiaHFgN3GBY81EcakvXq0Y8XWh4Ck/ltF+5OJQ0YWifmtq
	 aHu/v59/UlsAvV/5XBkzR9nI2khiaEhl2Yyy6FRVQj7VB5dYMn+PH0Uh/r4VHx4jAMRlx
	 3h3oJVPdAdchsGYY/DfCaAaI45aMz7tWp5axnrQ0hq2cZmeKmhBMOkg7YRiKRS4bRQi3m
	 /GADFmfrWifx8sIl4GLxvDLTIwqG3ko5otOdBFeaKMDzvugv7OdBR+2NRHR7pM2nWl1Wo
	 nyiOG9rZidSCHXIy52ttuZcwCPCclnvDxXxZq0bLTk37C/VYfjFPClXWCBEA82x//wA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389386;
	bh=AWx3UKTcP9P0t5VNq0jAkSsC231g/vq6hyAEcqgBW1Y=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LbEeoJTD3jChGdTFqzBZ5H1JpV6SkRopK1DA4sy52fQtHJqlmG/KdrFBtQv78CeUL
	 dW1mty+dfLcxph+HXoQ20wdvbMxr4DQPnNUQdw4gdn/DI59S42waih4j8UWeQ5vNBx
	 2MojHFC7A+vA6PKp2VfchczZ6qPbAPxPtpA4fdUGW0hGupGOkO09PkRV2l748qdjUR
	 Vxd51iqdUU9DghL8iGViI3QgjGk4fIY846oTZPf8SCJKeS4zp6UrE6NIsTsrnLgJDN
	 Bs4Uu4qxO6GdgtYbndzK4RVhJE606/iZWFDZdtx0QRq+2jaT2UXeJ14EeKf4rXHVp0
	 xVjziR6kMts4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFA17616B0;
	Fri,  4 Dec 2026 13:03:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 15CB6E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFDF6616B0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zEHpNvB_K_61 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15E3F608B1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15E3F608B1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:03 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso3895485e9.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389382; x=1796994182;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9w7ABRhEi+7KHGDP1FTGbnSG2bXBx2yUL74mJIp2Q3U=;
 b=Q0ohs2AU3DPrxftJKxFBrHg5M9vZHp7o4oyXcUqvtn3lT597XGhdr3VcuZnmIFy8hB
 COJ0Td7PSb9AX+K3Cs+qgPjHrm34KTO/1tZLhptrxJ+XASbiy+TzLzvLrVob7/KWSDzr
 +YA+skEkibbbW+yTiLvZCYBwZ3utmT6JFNoSIVu8YtamzYyWsa6gRYd+9L7d/7Dqdeap
 /jaSQPsGPpL3rtz9VaoPwjOGNKSP/mmAg8Xc0A/MPpr0M8My4JS6mbs5XUSvB9CjDGjK
 ggolpoeSIPF/8I2DMJ4krysHqQkbyU2QYUTGYmHIUh2SqJL/jSBzqmYuS6/CCtd8cz9L
 zosw==
X-Gm-Message-State: APuU4Z+sHCoyP4Ughf54e7u81xknKidnJIwexR2x4mX6weWv/UnRwc92
 Kc1otGh1hahk8PGuUUN3itmW4u/rhzODPmc3crn/+rWsY/qtjYZ5EZm8zWjm8X2J8IHqCVCfkRB
 TwyOS1vo=
X-Gm-Gg: AZFdTZf/7MyUpUJ/+YvImGo2jfI036mHV+Aqc2sMLynXDQjOFQ0uYEQ0qwhK2hY5PpK
 L8r7OVQhtm4GX1OvSdeiR40/WHkum4Uur6tRQqHyULqVX5Qc6Xh+hu+MXdC7uCEQKvUQDdjn+0N
 MMAuGLiQlEILRGSwLIBPBL92L1JOO9KREpl4zyfvxZAWjwB97xMB6UQDhD89k7uvjlPh1Q8ysqM
 xsWRs2RmmvLvlBHVQt5Vmct/RMjgIJloc8nIhH9UVwNr6d3Onk7icBy/39Dostz4aC+ZcQyaylg
 Uyzggt2NOJFiC8Fql1FM+BQIgjgz8p0TVUbMjLtbzU+DctKtcIKxXmC6p8SHVtI2o1+8ZkRtwbW
 40Wi0/LpOl6p/gc8Tc0LTtAzq9+RxUq4WzWRy2GZr1b6agexJP9muKiGvU5GKs1UGqofvud/au7
 N7l2cbIeCtoRk9Qq/aESk4YzlmqfjpeBeK1N3JmfO9Sy/uBv5sWTLPHaWYxrmI5s3EC8QaEoYkn
 Mhw1s7+bESlcWXC9DI1wO73+3+A8JWwbiHvd8ohtQnAxAZqQlWZXeOtGeKmd8u0kU0BthEy9k8/
 NKhkRI4YdHmtMBpgFvMxaOB3FGbJW5Q=
X-Received: by 2002:a05:600c:8907:b0:4bb:6de4:2f7c with SMTP id
 5b1f17b1804b1-4bbeb8d50d3mr27844315e9.20.1796389381827; 
 Fri, 04 Dec 2026 05:03:01 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea29f9fesm50016485e9.10.2026.12.04.05.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:01 -0800 (PST)
To: buildroot@buildroot.org, Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:58 +0100
Message-ID: <20261204130300.1526120-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124120443.1909297-1-adam.duskett@amarulasolutions.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/9] package/flutter-engine: never build the
 GLFW shell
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> When BR2_PACKAGE_LIBGLFW is enabled, --build-glfw-shell is passed to
> flutter/tools/gn. On Linux, the GLFW shell adds the
> //flutter/shell/platform/linux/config:x11 config, which is removed by
> 0002-remove-explicit-x11-dependency.patch. When the desktop embeddings
> are also enabled (i.e. with libgtk3), gn then fails:
> 
>   ERROR Unresolved dependencies.
>   //flutter/shell/platform/glfw:flutter_glfw(//build/toolchain/custom:custom)
>     needs //flutter/shell/platform/linux/config:x11(//build/toolchain/custom:custom)
> 
> The GLFW shell is just an example desktop embedder which isn't installed
> by the flutter package.
> 
> Always pass --no-build-glfw-shell and drop the optional libglfw dependency.
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/flutter-engine/flutter-engine.mk | 8 +-------
>  1 file changed, 1 insertion(+), 7 deletions(-)
> 
> diff --git a/package/flutter-engine/flutter-engine.mk b/package/flutter-engine/flutter-engine.mk
> index e1c56ee62b..8c0bdad667 100644
> --- a/package/flutter-engine/flutter-engine.mk
> +++ b/package/flutter-engine/flutter-engine.mk
> @@ -75,6 +75,7 @@ FLUTTER_ENGINE_CONF_OPTS = \
>  	--embedder-for-target \
>  	--linux-cpu $(FLUTTER_ENGINE_TARGET_ARCH) \
>  	--no-build-embedder-examples \
> +	--no-build-glfw-shell \
>  	--no-clang-static-analyzer \
>  	--no-enable-unittests \
>  	--no-goma \
> @@ -130,13 +131,6 @@ FLUTTER_ENGINE_DEPENDENCIES += libgles
>  FLUTTER_ENGINE_CONF_OPTS += --enable-impeller-3d
>  endif
>  
> -ifeq ($(BR2_PACKAGE_LIBGLFW),y)
> -FLUTTER_ENGINE_DEPENDENCIES += libglfw
> -FLUTTER_ENGINE_CONF_OPTS += --build-glfw-shell
> -else
> -FLUTTER_ENGINE_CONF_OPTS += --no-build-glfw-shell
> -endif
> -
>  ifeq ($(BR2_PACKAGE_LIBGTK3),y)
>  FLUTTER_ENGINE_DEPENDENCIES += libgtk3
>  FLUTTER_ENGINE_INSTALL_FILES += libflutter_linux_gtk.so
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
