Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAC6606A332
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N4j5VQqC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZwxpoMZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A5D5405C2;
	Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Gx8bR4tnRsB; Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C77D5405DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844637;
	b=VxhCmEZbOakGKdjWQBacl/BgeKGu93LyAdZcRLSlJ1Qci9MlZ5j4t/5mw+IeHuWu0CO8
	 7FtfXY++cNn5wvgkOFV0y44b0L+s6ampFTsP9gTHh5B0cUWqsZB5rPXZq+eZ48nIYa1Cq
	 +CBFb2NHrnHqg2VYV/awrswoObQx4tYyWN5HNLWeW+uM0eJngH4SjQ24q1e26h51anrG3
	 80JNrNLHaONmAooI7MWsuiT2cdSApqqhtwFL7reFJg/a2ZLb1NaBrDu7sWwBu7GMYW+ws
	 pPHnt9nXHjTxzoqfQ10gvf1Zp3h0lycqfvGpRG7oaqn9QAziYxCFkMCV6uQgO+V+fqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qRiax8HsePna4BMIxPE+PuCU6fTXSGVoLDKDjVG8fp4=;
	b=GwQyqOFpjIAgf6tvJPvtTo6Edio+G3ipwAo0itQiGdegJpwWBGI1UF/YHKiprHNuBG4t
	 NGmRLvj4ZUGJY9c1IUgzsv3SpbMBlPUoiclGfUzHZwk9DRgCFgMykC56TNhqTLFkRwdsE
	 Iccpdt9mS6sBQpdRULPeQ8tZ/enOuAv3mLu4WCAzvVo9QkOqfqD/CivHwGfYT5ZS50rdh
	 W7yu6ui0MOTgqrr/z7oIaFvNaklfrg937GzXQO6bCRQNLv/jv0UTJkiPCTlnYELdh/EZg
	 I0r7lbCY1yWS68DTOEAw4dCgvzt6ZRhp4vuSKdnJaoJBhUNkY9jt2m5Ljnt16iRznYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844637;
	bh=qRiax8HsePna4BMIxPE+PuCU6fTXSGVoLDKDjVG8fp4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N4j5VQqCUSVvJiHIvEwlydJe72pLoxbKplD0FfnDcFqOhTm7HvGnFVqsSDu3NlkYm
	 OJFlQcB4FNw+2fY7uaMkZlbzuB82vfPX/B1hu6r62neFJOqCjk25vMCOvgAkij0F1H
	 LllI7tevL3a4XjaOC6q4I/Qoy1Yl9jYTtLoKmvMt/AzsOMw0ozuzHcb9tKXI6PThE6
	 ysXEvZWV2UJi2Q8NaOoKRyoP0PYe7u6flWVnmuGoJGpvOh/1zW1bmMhi9O2K1an0zX
	 5VV60RH7fCadI3QV7jgJMEvynY81xx06ZaLo43wL9GLfJnc6ZLmH0le33+Ysiswz5z
	 kr/DhtSx62vlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C77D5405DC;
	Mon, 21 Dec 2026 09:17:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CA381A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 629F880C8B
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Qg7xFZBmMi2 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B5D580C9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WZwxpoMZ
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B5D580C9F
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so28281715e9.3
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844627; x=1798449427; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bA3JIie3jsdnIdxiyzKcEks4wa9NCYBH420B8NR8MIg=;
 b=WZwxpoMZGwOnhP8PFg17ewSPtrIBNjIxwqDqxcs5/pKkUUWcEZiH0BJKXq11e3jdsM
 a/1TLu6MbFQg0r7//nOZoL0CPlvPwOTnah7HPgQYE0nrusTRXPwxnBZiJ5GHesA8tfvH
 ef9kFJeUi7Fk3ByJ1TCzUq4jLZf1rm9YA3JXi9hYbMhsOoTzRy3nj5sLru779qyXLSRZ
 HTjIl9UtF77Zq+hcZbPphIzcUt7CTydyruma7VnXEED5xFLXsLyVZe1NgHeYJKCQ7nqs
 XohIw68ihgnw+39rdo3O+XUVKCWvYWqosHz3H9TVYPE69YKHnkwWxty/ILk7q8VSM/RH
 YkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844627; x=1798449427;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bA3JIie3jsdnIdxiyzKcEks4wa9NCYBH420B8NR8MIg=;
 b=pj+6fj4sNTzK7ijKbc9prFNrc2GTZS3+rqkEXhu11N9IFNP9FGeOqpwLA9PvRsq86J
 STTiwMJGaV3KOPeM9WQVwSfulvTFhf6GuMZ7lZn3kdcw/77Zr6Oejag5I4sxq1EJWl59
 F3vf1XcxNUM3eXBg75djQa3gE4OHRysw/QekjhbCSCowZLmoE523uL7tHMNw6ll0M8Ni
 IoGDuX03ll6vTtTvRFMBKuLXdMRUujsgOC3kqmH8EbEmM4TytVttXUlgMVuTe3iBevw7
 /X1u8pC68YtMBV6TfsCjuiwGs9g5Vg3/Jl9ORujGPKyHcMuwFVwnGNqXf4z+F2Wf6m3Z
 JhOw==
X-Gm-Message-State: AB4q+uGQvVcLd3kQAxTXbvXTsnKpF2qb9oVECJTx7BYctP9KpWTTptsq
 KMi8jny8C6RTveT2y41dOZ82YNHxhUrn9C5hvqFXdUtGGcH1vWuRzCr8MqbL6A==
X-Gm-Gg: AZFdTZc6Ijwe5u1TaKFQpZSjDGFioSs0YrTPpKM9lfvHEobPysZUFX94/9jbpX4Jna0
 G1Apa2W4wVvjd4REUbUpFTCMWnqgN5NAWSMvef82FgaL28KFgeJgLXaGiwFo0jDBupII4MkmoDS
 YsVGAmPyqlaN+gRIbAOJJkluNRD/XjvUkeySnFKiIFXuVQsOd2lvTTPTXBM5hCgdYxdbhCe3Byd
 cgh5hVqlEEiheiyPtrnNJj/IoBokLsdIQRpsTympW8aoNWFELhJREgFXi7/fmqjXLJ0yG93RmjL
 BQqL2zh+5q6kIPe4Xfhtlub8hOcmmiT3m/FD8IQYnv42J6bd5+TcCOXS2/gdXkgPcAZhy2Kf8dK
 xjt/vYbBLW+9FPCX1orTdgtrcenP3Cc6hefybz2slAjYNFReYwWvkBLdP3kPYDjsyTJdaJWztlZ
 GJzMAFljPnGf3YPUeZ/UfY7svnBlSScJ6733BDROm52crcEW/qO4Ojk0WaqMrBfhInH+ux0Vpht
 KSSXSF36VwFmI5P0tHmNDK6tTZNEJOaE7X7hCfPgFL0guK+D25Fr1WnzzLZrwpEagX2NAqRrnCd
 Mlr90pF2qlBzUktVBtW2ulliC0iZCIhOJoOXXopjkvM6FARdk7vUyEuyW2fSL3fOiS9FhJlglK7
 HeLDVSLIwDJ3i9WpvmYWAfzohwckHuA==
X-Received: by 2002:a05:600d:6512:10b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bdb28c2598mr67914785e9.33.1797844627350; 
 Mon, 21 Dec 2026 01:17:07 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:07 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:53 +0100
Message-ID: <20261221091657.179589-6-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 5/8] package/hare-ev: bump to version 0.26.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/hare-ev/hare-ev.hash | 2 +-
 package/hare-ev/hare-ev.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/hare-ev/hare-ev.hash b/package/hare-ev/hare-ev.hash
index beb0c6f4d..7db645c44 100644
--- a/package/hare-ev/hare-ev.hash
+++ b/package/hare-ev/hare-ev.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  c80dc647f3a227259c05dab3b42b4cdfee44c68acd8e7cf31245807a8fa79188  hare-ev-0.26.0.0-git4.tar.gz
+sha256  e46f90f2430ee65eb1caef818bb53566393966e4e0a14e37a174394502e94296  hare-ev-0.26.3.0-git4.tar.gz
 sha256  be782a711236b742d7231a4a9a15ca781013e61dead0d6908105fbc2cb38a317  COPYING
diff --git a/package/hare-ev/hare-ev.mk b/package/hare-ev/hare-ev.mk
index 0f374f3a3..45a3c1f81 100644
--- a/package/hare-ev/hare-ev.mk
+++ b/package/hare-ev/hare-ev.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HARE_EV_VERSION = 0.26.0.0
+HARE_EV_VERSION = 0.26.3.0
 HARE_EV_SITE_METHOD = git
 HARE_EV_SITE = https://git.sr.ht/~sircmpwn/hare-ev
 HARE_EV_LICENSE = MPL-2.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
