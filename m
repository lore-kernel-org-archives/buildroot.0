Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B8B606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 20:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o1R14Ylj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQM0YlMa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FC43606DE;
	Mon, 21 Dec 2026 20:35:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id daMeXRDHm8n4; Mon, 21 Dec 2026 20:35:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70ED260603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885356;
	b=hXyZFw+S3n2DbrLko0WfktpJJKJVWRyZEKor1EJkBhKV7ajLBGnJbrcFALxmrHGbhz19
	 NPwHL4q5a7la0G7B2KB5g9uIxnCNcaVU15WNkecGT+RPmjg7qC4saRZ3RG2FRB9z5tfdt
	 H9qJXTCVJKtuZ/FRWdNI3BqSzdD++fsSLwjP8VfJnTmFV6AbLZ/PHkBKERFGi6BrD/Y6m
	 /oiUTZExbiSjDtbx7ZEcaSVMW9T5DLc8dcufJqEzA2nQYTT+oOLBci6nIgVf9fg3Jp9gV
	 zJ06fiPdBZxN9pYVPb7bxRCeD+sSyt/F87Y4BmkrlyoOf/Ef+WeOArj9p/7+gXX+Ajg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xrqFoQnKrozWOkuqwbYI63FXt1N0N0SV5hkTn3DVSSs=;
	b=s+kSSk1IKV+zbMHKWZaG8AEub0dCZJszLLhgG27wtizk+hNPmMdbxVCwcsEzlqTy2yhX
	 Nric/YZHMiPe7gW5XxrA3jyNnHUO/rGGA9u7pRgBOB3GLjbkIGV472bHJFOAVj085p11N
	 5d7jErQq+QfV8rc1SV0ScrTiQGDONsBUClpxzG+uyCLnYvDC9RwRsmlljSnG4BsSB1hAg
	 gWO7vrmHeK5eA5fZt4IYvo+dKNQY1wWqegYsoGWcFr/xPZOCKTo2fhzf1Bdlda1/5KqpC
	 c61Lgzaf//Iax/VwCUjNmJ9XcVtHEKcVg/U8v+1Q1D7d6ncHbXpuWMXlB74Jyb52xGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797885356;
	bh=xrqFoQnKrozWOkuqwbYI63FXt1N0N0SV5hkTn3DVSSs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=o1R14YljrD1mHoGeyyNmUTk2VbYJiOhDMCReavRWHhLeizlFVjfbCM68VCzb4Nx2V
	 YotGJh3Z151AhC+XpSiFQAg0G1WI7S0d6weGf5WLm8/jZT3pA3PQM8CvAvl55gJyEx
	 YTLXWemYozP/BW9pGPoDWR5AtEbTOUfivGSePCCMjjnISo9Eff0UtcY+nwlKwN9ouP
	 ZsIdyTC6NEmn/hEswW0pU0G8S1DpDPAo7vtZwnGqEkE18eMoRngkgwF4X+E9Nw+bEl
	 MaAd3dd5w33eqeMCAMeK87NFOc9xjfsVYoIa1YBoyfh0SGoq14ZrG0ZEVEqkjxR3X1
	 oqtEshQXBk2dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70ED260603;
	Mon, 21 Dec 2026 20:35:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9544B25C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:35:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B6304053C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pTkCIC-GjAzv for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 20:35:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B38ED40501
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1130; helo=mail-yw1-x1130.google.com;
 envelope-from=ckhardin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bQM0YlMa
Received: from mail-yw1-x1130.google.com (mail-yw1-x1130.google.com
 [IPv6:2607:f8b0:4864:20::1130])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B38ED40501
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:35:52 +0000 (UTC)
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b5c0d8a835so1127127b3.2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 12:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797885351; x=1798490151; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c3M8tFDzjTf32oYpghqJdbhObJQI4bjs20oUU9u/ycI=;
 b=bQM0YlMas7b322eqeW5ISvckqOKME7WbYua8Its8oNDcn69TX2ZDQ/ra5fzwd19H7z
 FXKCEkezTPBQ4s8G1GN7FZGpn4iuMRKAy3nRRdGyB1706poaDaNA32hsPWgcfhO6vcvU
 uauzkN8AKHpkY60+nyXKYCZVIc1WNFIlUc/KUPw4V1FikjtmufetnXNWT2udDT4j7fi2
 2R0rTfop3mB09glPbobK+0uX9v4GhmoqbhFI5+sAsCM47dZy+ilOU1e9BMaC5Ca8WfSh
 HWVXcMTQBJQMUP91C5kyoITn1b3BMMIcAaCwqfzW/nB4k5SH8qaGmSAS8nz0Gr2kql+X
 TxJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885351; x=1798490151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c3M8tFDzjTf32oYpghqJdbhObJQI4bjs20oUU9u/ycI=;
 b=aMfiarWZze01kLuhDTZWQxrcdz87xEx5MBRWQ78Vh0Wi8Av1ptRBlCgucKjM22qa8v
 OTLvWQagvgbr45GUUfhxuQCeHhGAsfT/+Acg/Tpuq0/Sx5ee87ZL1KZuinmuIWssKh0V
 wQvXV1kh1l+2NzA0+O/LyqhRtQCt3hdLgIGbpcds4s9fQ1awhKHhOAvt0fIets2QFM/d
 u29cKh5GfCh4bGLTQWZ+bAEAs1iIbelbsuX/rR0/S3q8Im1Nb2De+xEImyqlvZzt8gKD
 8pN2yz+xDwuySdn/v1M+2ZhRtxAY+19xgRhmPSrTVUQtcnMrB0q3E9jBfh5ddP71PxqJ
 ZMQg==
X-Gm-Message-State: AB4q+uGWAcGa9BD3MtTvRqVPOWw3qfxLkI8YmWB38LNQmtrPZQeGlz77
 I/Cibs+CZql34HuwJ1IKb0rlOINa2EJcxC0TJZNLQ/8MY+Yy4vHaFnWx5mXkqQ==
X-Gm-Gg: AZFdTZd/R2InhqVSh7gs1wWnXGbH7VGstG3vEtJFK+8WGT2dPVDqPojlxjVrMd8MUEk
 GCxXIGKpMJJwl/F7tJpwAKRCQ4xMiJgUQeJCaAiETPPB3BnhybyOiTeNjD5UPhdZTG7Rgf6rUzj
 MVl71ZIN+sj9xM3teqMLc3Zc1knCgDJRmFIkYJna410MYw9MIL4iNpTxlzuIxElxcTYO1W6/SZj
 Qkd2XB8S+NjYs7p7ua8Cjwfxln5tF+MAvKSZiB2MXSACVKYXBUgZqsv+nLCXTNaN33i3KDfzuRt
 pMQEeZuTrCeH3wOEhCl0uFYDjAvIbMDkyoUtf2IKv9NbGmqlEJHXMyrvHyndPN5c54jU9rgCrjm
 3Y8fWq+mzeJ0++a0udc5pV8IQygiMLaA9NJcsijfMuuOMZQ5nccGoxrhkXip98PW8v4rt3YPYlw
 QPhzQI2dbYMlgN8BR4t0van72Bqb10vyuROxHPkoVwFuzN9sFOl2gCHI67fKv5OX2fBCjZV2Y6F
 nXLZkLGBeYKtaQ6Nc+Am2OorH5rwGZlYZqtZct9n2Ot3ybuB7iTZDopCzSc7pZhLZntWDoiMF0q
 6xqML94m1NnGfZr4E355thoH1KAGu7mYhjvjpaQZh4+fzi07TCU2HOvQ1farQyjx+EQMbkgkprf
 ofE6l7S9NUSDVDxIIkQfakjtSFQRLPXZ4ti9xf86hy7M=
X-Received: by 2002:a05:690c:7107:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b8e33ed5abmr31584077b3.44.1797885351484; 
 Mon, 21 Dec 2026 12:35:51 -0800 (PST)
Received: from abyss.attlocal.net
 (108-193-1-150.lightspeed.sntcca.sbcglobal.net. [108.193.1.150])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ef411csm38307147b3.35.2026.12.21.12.35.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 12:35:50 -0800 (PST)
From: Charles Hardin <ckhardin@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 12:35:34 -0800
Message-ID: <20261221203534.2480-1-ckhardin@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221202855.2427-1-ckhardin@gmail.com>
References: <20261221202855.2427-1-ckhardin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/1] package/python3: use libedit if it is
 available instead of adding readline
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Charles Hardin <ckhardin@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Similar to other packages, use libedit if it is already selected for the
configuration instead of adding in the readline package. Because python3
already allow libedit to be used for the python3-readline module this is
just a simple configuration and build rule update.

There should be no external functional change expected.

Signed-off-by: Charles Hardin <ckhardin@gmail.com>
---
Changes v1 -> v2
 - fixed a typo on copying the Config.in

 package/python3/Config.in  | 2 +-
 package/python3/python3.mk | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/package/python3/Config.in b/package/python3/Config.in
index c362c52ab3..6ba09350e2 100644
--- a/package/python3/Config.in
+++ b/package/python3/Config.in
@@ -73,7 +73,7 @@ config BR2_PACKAGE_PYTHON3_DECIMAL
 
 config BR2_PACKAGE_PYTHON3_READLINE
 	bool "readline"
-	select BR2_PACKAGE_READLINE
+	select BR2_PACKAGE_READLINE if !BR2_PACKAGE_LIBEDIT
 	help
 	  readline module for Python3 (required for command-line
 	  editing in the Python shell).
diff --git a/package/python3/python3.mk b/package/python3/python3.mk
index 350db65289..e6cbe5a741 100644
--- a/package/python3/python3.mk
+++ b/package/python3/python3.mk
@@ -83,8 +83,13 @@ PYTHON3_CONF_ENV += py_cv_module__dbm=n/a
 endif
 
 ifeq ($(BR2_PACKAGE_PYTHON3_READLINE),y)
+ifeq ($(BR2_PACKAGE_LIBEDIT),y)
+PYTHON3_CONF_OPTS += --with-readline=editline
+PYTHON3_DEPENDENCIES += libedit
+else
 PYTHON3_CONF_OPTS += --with-readline
 PYTHON3_DEPENDENCIES += readline
+endif
 else
 PYTHON3_CONF_OPTS += --without-readline
 endif
-- 
2.54.0 (Apple Git-157)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
