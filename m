Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E871606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HRHZjpue;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cn3c/Cri
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D86F406E1;
	Sat, 26 Dec 2026 11:36:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xTf2rWReCK5O; Sat, 26 Dec 2026 11:36:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BD8F840698
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285009;
	b=H2KhRpuOWpJkMiFELBUPj1VGCtx89P8sJuAONo8H7txUn3UmUnJ5hOhEU4pdZgAuQ4ew
	 mOWCnh4H2BDEcksThatcqTQ6WXAhiI1bLkfnv5d9MCVh5fp+NvQ0aTm6KMwoldHcnjsWV
	 fYlJIiVJdZHcefTdVLHI21rtEvvzP0vfaCvy9a+V6GNi6JjHdAnOqrUo22z5p4tJ9lVLp
	 K8bhS3fJV3v63QbVNwTpu2gpaTmitKsTleBlkk6xpPtaXqKsQC+bGLNIFxnMjK7Ol0/q1
	 oGiYn/amNE3bic1u4Geeund5XmBoMSu/y+1CprUuaGk3tV6dFm6sTRfF69sdoHHK78g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vjFVvg3XhDNWZeHKegZxsMQ+IaZUqahXnUSUrhqkjHE=;
	b=eZeuq3yx/kpyuzQCSOxCJqY4EU0xgfCISEcVr4FJjGPicop9Unf4nym2pFa9ssPS77QT
	 nUQ23WlkmMs8s6BdfG+xmA40/mqvu+nOHTq6p4LGYKrQZd7IoVKZFT6vE84kvwZaAema1
	 Y6hHVwlMMVfkHj2xXj0RG331z8+Tj0ffZHXsKSfeiIbOqmAZiyQZCCdcLYPooUqXMGRMN
	 tTtA73eYWwq4fszW1hh56PpdY0Sy41PQ/x3XkBgoXstF6hKhyCacK0dZ34exjkcMBFW04
	 neSQh4lAPj+8oA9evGCNlxJtsODmBM8zJB7895nHm4vqcbNrdxv/Q95Mfc/qJj+JyeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cn3c/Cri";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285009;
	bh=vjFVvg3XhDNWZeHKegZxsMQ+IaZUqahXnUSUrhqkjHE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HRHZjpueCmdfGOLaRbGCCr8rzWm+v0NCpbRiIo1KY0hVuuWj12+UCHOVllfdDIewX
	 /PeJ/Ymwc6wkto/SGcPgAyCe3j3G8+yKxfq97ll8LBzyoOIjG/JrKfgeYOARsfrRas
	 bhy7oDcxsq2Y/LFU9hqrW7s1X3ssriNqmy5R3k9D7sJ7lhzMbMP6/syDxJ05GmhMwX
	 59JK49UFyRRGfmZTMbUBk7xOR7T2ozT1iOMGuiNs6VbC3LtUxWKm3c5Nsaq/8IzRu7
	 R4IXa1DbzveS2GcH/jSdlU3G/t1EKWrLi62i0XPlkSYzV1SpdchasFzIERIHNKjvmY
	 AeIAiQrTROkLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD8F840698;
	Sat, 26 Dec 2026 11:36:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8324922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 74A744065D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCyQZgp-ZR0j for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:36:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91A21405E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Cn3c/Cri
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91A21405E8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:45 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso28119145e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 03:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798285003; x=1798889803; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iitSlj20g1baQ3MmFtO0RQCLjqIqquP5y/t5vwOun3Q=;
 b=Cn3c/CrihyqHwfhhJ8qNqeRifhZta/GEi+Rf7vu8tWwuzdjBV/5xCA/Syu/vMuHEH4
 DqEtCsI3yf9NMs9KKYPfSDCY9Ks5aSXoWF3gHloQK9sxib27hRktxmPIV7vGY/ena57x
 LpGCodNe3kBm7WQrPlrMDqNFtDU0IqDp8k/Dsg7zy+jXPb8hflL/qidjvgafM6et81ft
 rS146f/sEK9dqI7yEMvf2QcsWutkzt6GYvF45ibpahfpaF4Po9tKAc8uo9qm+OMSJJfq
 hh/wqh/XBrMMAhbDlAjADCVutO5geYx4hSpIpgU9g8XOmYWqpHzhtROxCG9X86dPrFFP
 t/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798285003; x=1798889803;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iitSlj20g1baQ3MmFtO0RQCLjqIqquP5y/t5vwOun3Q=;
 b=dIQmehKCa6dgvAZJUdV1/4j+NxKECjKJkqxnVn1Vu3awyp02lFHc4lSF9r2l4CQGSk
 0RNOFC8IzsiEKTVy/dznOjhoD59qqQs4NeT6Ef2YUgWH+QDBwRJKLZwT/+Wr6QxCHnkm
 71yTDJ+Z9v7ebMEeBFSOyhAZLur2Y0u/NKLg7zbbrTjm0mW6wfHhNcXytXuhENSvOHNa
 /6dmnOQVzEn5hiBUVY1M4fZkgJmikcL5AnR8AYNBbofyh6X/BkAw9ZTNRw/gCFjp7dgI
 OUi3CXeotuHvJ9vnYnZ5eNapZ/s3EMOS5zAwbuQhreM/+QOqJByjVsP0oeG0wDfm2snA
 2XXw==
X-Gm-Message-State: AB4q+uFwMJ43DQjiVhIYsygsS8HLajRjA0nit3sAwHpl4VQg7HMwqllh
 wbb52/ui+10d+IkQrhIWUXY0QmFPz3u3xgRy0vZIs26WgngUk5Uyvf2TRg66jOf7
X-Gm-Gg: AZFdTZfQH30D+ZLRwoektyJDlwyt/POAPw/bzee2nJA1DKun4CjnPv+W4FxWYrB2E76
 4C1nNKX6BMMOvcfYycOYkU8Ehnj8mtfW6237+ONG8M7HPT/wFXnd4tWs/E2L+o24xvSvopzGGFC
 44KLYVHXck3aYiwDL5OJ3iYYr1FYW9jI1121g2Yq4gmb4I2mzZ4YrpSHvoEyGM00d3NgXEm8Is9
 +Fk3MhbJ8im8GmNen8N2/bqxVBKxmW0yoB8CSueXI6Bw13Zc5B6aTAiZ/RC6wTTi7rqI8MrLhbD
 8J01GF2LnLIb9k7YFlHiVaYn41AMGMsXfIWkwtjJY0YRQCk8TRIj+tcxgPt/53n9cHrRfebquOa
 BlOfPIoRI5XbyZqiKJKB8/2fJN1rwtwDQOZZC4XOYA6AAbFej2wntYFUpfzwtp11BpD6755bt/5
 HBvwgwo8/upRpf6SJ+MBcQiZxLPGd3+6Hpe+wLAQS3hLJf3ygOeJgQHsMiuqs0N+C/RJ+X+s5YX
 nRAAENsQUjGbyAvHRRfnfrp1WgSqqwF8n7wCiQXmYmtpf1SUk4F4RjA/nI3COhf437JK+cj9n/y
 mlXD9pp7Ueh3ljO/SvD65SyNaEpO1pB0dgkNaF1mpC1CeELPEInygtwUxzNJGDHo2f+2a2ouUOo
 V2BZHNh8dMEIJM98q3w==
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id
 5b1f17b1804b1-4bdcf8a25f9mr211201355e9.15.1798285003555; 
 Sat, 26 Dec 2026 03:36:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm443073005e9.7.2026.12.26.03.36.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:36:43 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 12:36:41 +0100
Message-ID: <20261226113641.2904871-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/wpa_supplicant: do not join open
 networks
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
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

The default configuration file has a network without a name and without
security, so wpa_supplicant connects to any open network it finds.

Remove it: the user has to choose the network.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/wpa_supplicant/wpa_supplicant.conf | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/package/wpa_supplicant/wpa_supplicant.conf b/package/wpa_supplicant/wpa_supplicant.conf
index 20e9f7f842..2272f04749 100644
--- a/package/wpa_supplicant/wpa_supplicant.conf
+++ b/package/wpa_supplicant/wpa_supplicant.conf
@@ -1,6 +1,2 @@
 #ctrl_interface=/var/run/wpa_supplicant
 ap_scan=1
-
-network={
-  key_mgmt=NONE
-}
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
