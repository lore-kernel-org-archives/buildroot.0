Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08418606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rWmOxNt/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQg9I0uF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D066B405E9;
	Mon, 21 Dec 2026 09:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a1LiiFtWJT5d; Mon, 21 Dec 2026 09:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D887440603
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844643;
	b=pgyJaOQP7NENVluedtU9MQYPr8L2hOZeuYCYjFdSCsGOANX6oVnRmKL5zx/NidrOx/yR
	 FGxVDvOnekHUdPb5waKhigD1t6owXkKkfdFXaV52sXlfe/ufnx4JXBu+1M2i4KijSJ8MT
	 WTgx8NhZS/dxuV5/fC/WYbS+OHucDNV6YfO0Z6JfxGAtMd5rbvefPUl4eurimQ6ehf/vH
	 UWeA2wRN9Zd/c1eLAWDKt7DUCbkm82Svrmt7oCprKXs8D6Z2RMOfDrN/tXGUnVJtkdgTr
	 uvZ7UVqIx21n9sB4FUBZZyDth6TabR6YGSX4iDRao2UI+pM+ghu9v+RRb379mgVR37g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844643;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CEhnbesrkpUtycT1hETT2PUPVwzcu5ad9ofX1F2OL2E=;
	b=C7d9H/dAXwsEIdz7X1LVtOT9tFPJ/kH0VYvZeNG1k5sYfKJW3nuHS4899Hdo9KM8YkmO
	 GJRSCS7WHBezpy6CGnN6ih1pW9PtVDH5Kq2Iwgqi2iiu2p41T/PaQSlNyXLr2/rqyrBIp
	 FANmdck0Sqgfvr9Ihb25pJQw1Jc3W4JDhZmRY521XJBcygZsoRfN+jAtmQHmC74agozuJ
	 SDT6hTjLR01SRVPor254x/gV9XNc6AK/LZAW6bjnEQnRpU1xk/a0l7IaL13yMwwFC80Z5
	 UAVKeVwC1lCm5H8cp7P6T9+E0siaBBOP0oZrA8qWZFNUBrkCg8t6R6qEdjyJym3ghgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844643;
	bh=CEhnbesrkpUtycT1hETT2PUPVwzcu5ad9ofX1F2OL2E=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rWmOxNt/4s5Cxo+1P57lKFqloP6ZsZET/o2GZdoYop3HUC5zVPGNHVO9sVaKfAqE7
	 z6cd+EqqPcDSp18C4BjFGEgUn8Y+yQtAfkd2zgxNMkPe1AWUN0BgBmvT9QJlgCByZT
	 CHCCfZAagjXS9KrySvsyluH4amGo3IgwmC3VgpADz+SHYwXm2IdCnjjltTJlsQLNJx
	 abTX4pJJFDhCilQ/qJcQ5alyX8u/DWdv0JFSSpoiifVeP/QaTmKdyx59f3Ve3JIWRh
	 no7hAYhjtA/cdMo7XbGr2TT8lO3o+38RfhvZ4Gx2jTBoooG+pufk6j9Hy7/yPeWVUi
	 rMM66FRJffsdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D887440603;
	Mon, 21 Dec 2026 09:17:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C05D61A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B1FD780C8B
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t4UprLL8OIXh for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4A1B80CA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hQg9I0uF
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A4A1B80CA2
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:12 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so30278815e9.0
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844631; x=1798449431; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QQQTiYqhDxPvQuJW1vwdA+lIXc+tU//u69I5Lm7PLhc=;
 b=hQg9I0uFG218TYOJK4BvtBmk/fexEgQG7l+EFmTyozK1xnRPqyB6F2vit2gG5ZSm0G
 II36UdTV76jOm0Nv9QDkzajpvHl0oOhSSTqMfCL0IxTjn2NjFNJgxI1sJryPzynctI0d
 4PiVJFNGa9skpbk8E+g2igbNwLTnfqXyjCustk9WIocd4C/OVXAFxbwiqJ+d9nw568rB
 NjGVuzf/falyfx+ECnruyP9R1t1ZlY1NkVQzsltqT7SZldD/uAqeZgSzsAwJQEZ9zbzJ
 mJ1CE1Vf5UVk7gbpq2evsfVAkfRh040UPAOsmgaLJ/MIXcM3/zcqsI9hNjEUZl+cdGQq
 Dg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844631; x=1798449431;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QQQTiYqhDxPvQuJW1vwdA+lIXc+tU//u69I5Lm7PLhc=;
 b=Cdgu5LweDYNufnzVz+zfeJpsm0dIAOpOigUDhg2EEVD7FO1LwRdNaXv83AwVv6cb3v
 qrrfvFD3J1TpbcLphcXDaaiHfOjsmsGRUhYdQJZIPmTwunz+7DsBiCDHusyEcs069q7A
 Lq4WFS/XrydmF58RKG0uITp2SF4HjDzb7cos58C1a9W1sgkmdWjm7KD2J87Iw0mE7DNm
 /p1luGJLydFJAHGbsPkJis7MZpCMZUY03MB2jl+JqQrFY+T4vrG8bxFxmjKnAoD1CUG1
 A5FK7lWwm728D0o4U+GgERIrPnmiTvCEBPxZKKnePc86BTojPxGa7kq5+p9H8B/4lcwW
 94xQ==
X-Gm-Message-State: AB4q+uFjVQkvYUAVFdjtVpJvhaQBfK1+055CrFN59kdB/khTK4OS2WNC
 2+xvzjrHpuMgRPfX7I6bL8uxGS6Kko0rFiUaiY1I1WdcnfTd9o9ftJbQSOXLCg==
X-Gm-Gg: AZFdTZdig3NqITMD0a8mBEpMtXkJJ41AOFNZKnonpEWmzGTPmrrBVOO7gDUcTn4q5sx
 5Ax+V8j9T7vsNjmmgVeqOsKcW7tRUQsNZLaGzpk5g5BznlpoLWUfniIgkKityIVD+7qD/w7Axx7
 5R5l4pPlNuKMeJbsGuNlIKMf7+s/ucqZvmcoR8/Ehng7Jz0aoqBQXDhAFTE4ujuNQrANzfWEefM
 idzny4j/vpgcyo9Pd1DcakCRjkUJQviFisjeoAmSB2U85pMO2T+3XXj7fDyUZzeFEU1pVy7Fq/U
 rgXmlM4Bs5NyxSg9bRlUuQzvQp+rUjq4l+f3oErf8DANS/Jq54mgc706jl55693kS0GMQ5xITjH
 eQaj/qnqGFBlOqSA/Zq9y3jmRQj389VV4ckN+UeoKZh20mKDBtWF8WTDGMmpgvXhgJi4zNQFv3W
 YXZRx8P0KvYm+MQn+D1m3m4PYdjqX9UWGRUk5XGgJLmirWzocEfwmyTs3g9/mENwy3e4TXDfObo
 8Ijhh8fWdcgfBaM0wM/Un/fcXJ0FWkAtA/BY8Fm/mnRtNCS0KbzUipD4vJgBN+7NbOmf4rNgEl9
 V5QM9tOw9/6ImYM2Doua4qig7tLkoN3zyfOJR4KbQkDRt9m6OlsB+UHwJb5kK/Cz9C6RGNCRwxJ
 qriD+H6aNoJhlTaTvmRHKWBSLXUlmJw==
X-Received: by 2002:a05:600c:6291:b0:4bd:83a7:2ff4 with SMTP id
 5b1f17b1804b1-4bdb28a977amr104292115e9.11.1797844630416; 
 Mon, 21 Dec 2026 01:17:10 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:09 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:56 +0100
Message-ID: <20261221091657.179589-9-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 8/8] package/hare: fix build with per-package
 directories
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

the generated config refers toolchain into per-package/host-hare/host/bin,
packages using the hare infrastructure, call this toolchain.
so, add it as dependency.

see failure on https://autobuild.buildroot.org/results/e69/e693a6d01e1f473d4b0462d2bb99e498f2d66cc2/build-end.log

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/hare/hare.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/hare/hare.mk b/package/hare/hare.mk
index 9246e6bfe..686acc4fe 100644
--- a/package/hare/hare.mk
+++ b/package/hare/hare.mk
@@ -10,7 +10,7 @@ HARE_SOURCE = $(HARE_VERSION).tar.gz
 HARE_LICENSE = MPL-2.0
 HARE_LICENSE_FILES = COPYING
 
-HOST_HARE_DEPENDENCIES = host-harec host-qbe host-scdoc
+HOST_HARE_DEPENDENCIES = host-harec host-qbe host-scdoc toolchain
 
 ifeq ($(BR2_aarch64),y)
 HOST_HARE_TARGET_ARCH = AARCH64
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
