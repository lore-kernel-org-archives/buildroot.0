Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1058606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=auzpB6mG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVu+b/xP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C47C60678;
	Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wKVoUB7XndIo; Mon, 21 Dec 2026 09:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07CB96067F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844636;
	b=EFYdqB+hkKLj3UCxgD+VTl2egFkYVzDem3d3WUbECYF8CaAEv8fn1kpRfIdxZvXhYaeO
	 v3MBzoSITYGM99cMXBOMqXCZHIj+RKEiTnNgkRc8gCsBWQPyMc/xDIqgHC5F7Gppi3TlP
	 O1UXjqSyeaIMGlwELqiZmSg6uKt+JKYqaFGy2mftR4QLc2AgfdS9/H7EblUmG7ogElKq3
	 qPD5MKbHb3ueIOrYiZNHO4ah0O8x7fNJyobvVjh3b0Ua2cIYBf3VYsDIXe3VX8Miyju/U
	 eBXwESJsFNkpH778uUbufe5jWIYz25tp3u/oeYuazTKKqbKBSDogsa6hlgABQwKg3tQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WCcEMMpB5p9bwPWttePB2rr0i9n2jeaIrT80tbOzze8=;
	b=Wo7Wl3KImMOR9lf9t+j6ZLKR2oZgWMuPLvou/BbhhylnQIGzYSPRTdi8Pe6e0v9TiXoW
	 c9mDKQjmJj8hToeVbhVZru053m1RwQ7RMUbP78d6dzSlTpcebBadD9Ly7J/V5Ee0Kr367
	 yNmiLuboBJrjGdrQXvnGioZPRUQ5ujOE/9wjdpGeXYedzymzuQN3AvuxTJDkwDl/KB6nl
	 8Ze6Pr/jcZHGIi5kZ9kuiB13JKvTceltvJwFt922YC3AHuXA0tHa2JMLtRxth+xZWMp5Y
	 rxVnTV4v4imXLEzqpE28LzjwC2giBzVm0YDXIv2OmNb+TJE+l5rReDV61c9u3nnYVGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844636;
	bh=WCcEMMpB5p9bwPWttePB2rr0i9n2jeaIrT80tbOzze8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=auzpB6mGxHjAsfusJathGS1WtUIE4Gsfd/89b8+TMS/X3BBPsJceWKXPIlMGD6PHg
	 7wEFga79zobkv36ITfLZSFYbNQK8Webik0E+kGSnL0y6R1xzVDTClHuAEkNoKA5S0f
	 Jx7yzBC6y7uLaJIn1mTM25clm8miSlZwAEk9qkavw2o6e0riV47oYxJm7U5yk7Kj2e
	 hwU94ZDAiP42BeIU6i1oymvkQl7JrWzkB3mNzYJ730jhPHoEtGSX/UCVVjeHdcCooV
	 dn3DJdmScmGgAtRKb7VlkFjy4kHuxUbGEDQ3pPgzf+O0yZGSZdw1j4FGN0ZvDbGSBL
	 cXIj+hdG2llZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07CB96067F;
	Mon, 21 Dec 2026 09:17:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EBF2105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 04EEE80CA2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b82y96pvnlS8 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0CC080C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FVu+b/xP
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0CC080C8B
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so27734075e9.0
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844627; x=1798449427; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hrgEG+058hGIG4Zqkt7WmwHi+3eqD6Geldn9iZLzLO4=;
 b=FVu+b/xPmWSKaSuE6519CrRa8ir9Quq0n2Csom8Qx5CLyaqQhuwiWgsOsiZJP0dJ0D
 a+UaCK4k80hds5ACtowRel7TcnvlQVpO7lXnnqHMcU0SV7eRcyiXpCCBg67ZfAIfCHB1
 AKL/uzrt/3rfJKpq8IuyDjAIdguJJdhhe5nV1hJ2SjRyUrAzVKA3u0L81fjHG/dC49Xo
 zoAKRb1F4H7c3cf90sGSQWJypVZrNJbm+Sq5h1d+B0msSWy9FhBcfujGpKBptPZZ0i0S
 obBR5rpyM5gwyLpEgIbu0egS1f463OfKgWY2+iM1wYg1EF3xp8YoI1spPXQUWqNkc5jB
 ZBWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844627; x=1798449427;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hrgEG+058hGIG4Zqkt7WmwHi+3eqD6Geldn9iZLzLO4=;
 b=yA8Vt0VrzwgyDrK6zCk6tcCtj1BCwIbk78tXZ91Thpl6qd0eG/5vQCzJE5NdNvRwOu
 cfzuzfQWWw5B4OcwMvJf/9oO9GbZmK47ak5YEKTuUmbTHmBPy0q5FuwYuQcDS1X85FNn
 /xYzmdPkVO2Ji821R9b2n1UTqg9FV7xH7jTshvcXDH5GcncyxzsLuXtQ1nO6xanTWMlc
 xH2TbV5N58PnHFKmje+JzRt6c31WYk+wVrJDQGwtykqyhR8b6C3ilfAQq1MItsjQlcoS
 EfoOwv/EdVG2KRT/md9FwOhV0QOsrbUrmn8IZyeNr9RayMA4JwYqfmOPXFSCdMofqtVN
 dluA==
X-Gm-Message-State: AB4q+uGS8BMmK19n8i164Ldz0AFOUgsNmxbOYt76p2O37M/cxPntGZek
 JG4al0XqFzt8Ib26mt+11JkQm2s+7z+dHb/ixX1X02KYhNRFkHETWVCtjD6leA==
X-Gm-Gg: AZFdTZeWB2akW/gToPci7krw1eQokzA8g3S2sYGFwTIsnrbRwobEohNHIgl8itz0La6
 XX+qa2Dqgb2JR/WAQ1SW0pnRlQmCMeI1sAIkytaCkQtf27Ik3m264d4W/6IM6UCFE1phORdYFvm
 kFroBM9illlZi2ylQEK39p5vz2XbRTqh5nlFbIjnOpbRTYrU9Kwnl6EB2OWBBl06H8PHzPvCS+2
 6Gz39/LaQYmG0dNyWBiTbwIVXvcg/r05iFnL0J74L661EWbvVGwtBkCBTQbX2EM3zR81aQVgDzh
 SDpee8liaRdC+JPoQeujXac3/CP0zUJ/W9/eg3SgoVQte1yU3Mg5Gk12ulvUFbvc5dmhgv+dMpl
 QWezjHsuLPo+2rx9Caqj/o28wh7S+y2hHBRtgy+HDJ8JXXvVpEMW/HFLHWcPYqHgVskKM2SOgPe
 DIhKFaADDLR7z7ei1Qo1Ivq7j/BTUhikTlzB2SpLji4nHtbSPYmkXWcGsYHqnZBij7Jl7uP+FWD
 GRpT9DwRoaKuToaHztkdrikSlaSp5fVGiliCasoppq2DSEzCwRmPcAhr6FCMpDjc8+FaKyKZ/ab
 mQS/gOXWzYN2HpsOu72vcWMuM2F2y9ve2ayRDpCJFJNFE6bxjiClvBE5p9xrFnEsVr/E3OjQ1hK
 N6kCVHA80zgaionrmyCMSev1XSInTzlSvR6WGJULNZyGecHltnGA=
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id
 5b1f17b1804b1-4bdb25331a4mr112848865e9.6.1797844626713; 
 Mon, 21 Dec 2026 01:17:06 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:05 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:52 +0100
Message-ID: <20261221091657.179589-5-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/8] package/hare: bump to version 0.26.3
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

see https://harelang.org/blog/2026-12-01-hare-0.26.3-released/

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/hare/hare.hash | 2 +-
 package/hare/hare.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/hare/hare.hash b/package/hare/hare.hash
index 98aadd890..507ba5fa1 100644
--- a/package/hare/hare.hash
+++ b/package/hare/hare.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  f76704920a2f457be4d2d6290dc10dcfb7319c1d1990f2305491644383466905  0.26.0.1.tar.gz
+sha256  dcf1d7153df834715fd9a18cfc5fabf2eb2076db9c46833668d57f2622f8eb19  0.26.3.tar.gz
 sha256  be782a711236b742d7231a4a9a15ca781013e61dead0d6908105fbc2cb38a317  COPYING
diff --git a/package/hare/hare.mk b/package/hare/hare.mk
index 88662d3c2..9246e6bfe 100644
--- a/package/hare/hare.mk
+++ b/package/hare/hare.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HARE_VERSION = 0.26.0.1
+HARE_VERSION = 0.26.3
 HARE_SITE = https://git.sr.ht/~sircmpwn/hare/archive
 HARE_SOURCE = $(HARE_VERSION).tar.gz
 HARE_LICENSE = MPL-2.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
