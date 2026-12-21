Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0C0606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=StyzrK9Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mP7UgvpL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E86CE405ED;
	Mon, 21 Dec 2026 09:17:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4u6u8L0YZ3Ao; Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3744405DA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844631;
	b=Yf9JcMzEdYBd/rfjbgAw7Yu0nzfHLad1MWqA5/dq2BH+ZYB3Aze3/37z3gTlWjNq1fuM
	 GDBthCWb62xS0KO0ce8SNCMYYeSs53YD1jD3AfVdCSBSSDeOMl9bTk2Gh+kDlSuOXGjGZ
	 0MP3qVhcCiMsmT/XCUdiXQuJfDkyBd7W+EWoEMNpzIZQNr1VQdusWZijDSA0Dtdi8maoQ
	 dmdHyc1YGLOeP0h1r5vm7kKGgg7f/xfsz5K4BR48/bLApNoCfUa/6/x9sgk1+PpGQEGg5
	 zv0V8tZk99g67HNqgtIEgAP01OnaZW8pH7OUvQLN2FRE2iCs1rzT+QehYhyzxAEAJOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844631;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vpNvrkPtRNDaTn1CL1xybk6H2k3m1CPqfkRPMR/QAmY=;
	b=a5dXrD0hoNL0hWWoTgvvc0c3tDV/CYo4IGC17MXbXkwxsTNKXqRw62h6izhVj84RAuNu
	 HQx2GT6qxX4/5xnVeOTaUu4FbPn76GqOkH1NjcJX5gS9XxhYGxNL3I6+QIzfSVZjULKf6
	 9OlpvmYzaS/GYuI+8NaRFL3XCXXwtc5xreSdd9jOA7mj/PSPVMJ0JiQ5PBGupX8FMiYrB
	 eVSWq+AAeFV7nLgCA1Oj9VQtyHIjy4W8bzkny7TpEcZdbfyl8M/VkVMcW+o8u4EVtJsWy
	 Ty1RhvMJwc/aPEpzDy2PEbu84Z5ZE69fYkYOLspy88XxE2Xl7rmg1VtGmvCrw0BZwPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844631;
	bh=vpNvrkPtRNDaTn1CL1xybk6H2k3m1CPqfkRPMR/QAmY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=StyzrK9QS++GUsCQ3jSBp3xtN7TnZysW6ufvmap78YP0rN4T01KZuUe3gDNclhHAp
	 3ZMfbBcc5zqyu0Qr8OHiz2s+GEJokbppc6gqlAsBi/7t5t0Y1bY7Ep67TqOJVDg9uI
	 LDtq4fhOxxui2EYvq+efuEuKfApVpoioIvbbUhD76bPC0/nXjSCMMD9DO2NqK5MF9m
	 8VWz0ccq/BAcNsskfYpUDcD/4olBgJr/6+dpxnxFofz3QkSOs1MlbwvpYr+YVIBpBm
	 GKcIEHtTzp8qgk8kbCG2VSVbgBnbNyX8supab26GnN+dX0bJVBK/LKEEk7EA2K+A++
	 VXbDqV1nrocrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3744405DA;
	Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FA781A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51F3880CA2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ChBG_JRD0Ic4 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2827F80C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mP7UgvpL
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2827F80C8B
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:05 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so39234815e9.1
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844624; x=1798449424; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMSGdU4U5qViH5FP4IaFoopJ9CGhCuw/yVzEvF2naAo=;
 b=mP7UgvpLhq5zI+LfPaiHwqdlJ9ScUq0AzLVOY7L2/Tw4vag/XCTJX2f8LNqMm1UMZS
 w3xiKRrLR5LANKBLyNwn2gtyrAeSNbQ1SW4AIODCWnJYtxpAs/RL27j3rX6SMUOrK9ka
 VcWjwc5+/p7W94DmmeN8JvXDwE7AL7gxoc9YbpchjLyAzHVut/N3KVN0Lp8JQ4pJnXoG
 ILH0ICWveNHzRjGmNxBuedk6N2B5sbWYan4fVe25S1Pr/pSPKmV25JjcCh8GOERs1iaJ
 glxsD/TvdgyoxQp4nX6xnjgDBoR6BalBzW2ls9NSUKccG20viayNIKulNRctjAoK4D2P
 6Ovg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844624; x=1798449424;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hMSGdU4U5qViH5FP4IaFoopJ9CGhCuw/yVzEvF2naAo=;
 b=sI0Vbcc53zWw8PC7anjN2ZBR7WODxXNnLAWFeHbS6KCkH0dLo6UzlGhTKxArEDlVV3
 gbhol73wKqAYm9HYMT4Ea2yAG/+ENLq1WuNjkSlY37mim269Pwh5KG8QGFeAnlyOoEK/
 e9vbE8izJS1tdJsP7i89nBOMtrGfW03+ftJJuzzm1JvL+Mcj9NkajegJ89PfEx46pbDV
 IFrknL4DlWFvVSRX3GHN1a6DaqbIdZNhhwTzHVbGFvqRQTAX17RCkhDhtDoto/QWQEvU
 cAa69pN0GTsf0Nvdnn6tLBVLm5SSoQ7b+ZvSgv0QpkGEgTs5FN+kOI33Egz07jJ8eMJM
 d/RQ==
X-Gm-Message-State: AB4q+uFxLiNC0M2ukIixRVIHSCV+Mv74Ov/3GGg76HKbHF0+1a4BxwDY
 MOCoRGEv6m7sVlgq6pkFaikUK7J+rHzNRfOJzuKzmUT6E6sIy0k1igXueXxjaA==
X-Gm-Gg: AZFdTZdxiYl7bIVHx5G6IRB9VG2VSEMFtiwv+CDgfkeCbdoLI+BmZ03rAolyaZpcAOT
 zeEgYZweejQHx/d9kgYnhcdfceBg2MkxdxqyQ8j2akyfs0UBU0wYrF70bryM0jo2hkjSZTs1hf1
 FPzzui+KSrIKhNcE0PkAJ51EcCxnkhovP+C+26+y0NJ0GppmCGy90/Ppz1GUjLYkMN+lhY2GU6D
 Bygi0q7TZZ5McTZpAywy+DMjwyJlV35oatGIM/RO8zV1OBIIwooL4U5sD6cjIPL6kZSBqHtfEw2
 Jt9HlNhfh0T8Oxx/P2WKfpoLPo+dhktzClT0x3NHwsh4ujklrV1Mh0PrmSOo8r/0Jou1I0QmMtn
 GnWIep8Wcmas1fUfkgMRQHL1ClSs8rSPcON/GTpiYUt3n+sGv7Er6eyCF/koDSOJBX/bk/hTubo
 6KrtMxDJPWRHL3QOHHntyOA4Qk+zMW6SOFToMzbzSTYK0+b6L8W5BcE+Sz77oIfFKDXv8Kqcqaq
 dsPi8ImbAMJshJwH71kB0wlzrGJ6XSOtVOibjU5ZGowL5PzqjKoW9kpFpjXoaWKdhzwCpPH6bJY
 n1qnuW2pbh5UPibGvrdwwZMiW9GRD8jMTYTr2I2MSUJFuJWO5tlvrX+OKvs5ohO8Z91vvZ8XTWm
 LEVerb/TQG880gRr/BjmV104+gTX6Mg==
X-Received: by 2002:a05:600c:8508:b0:4bd:ad09:abff with SMTP id
 5b1f17b1804b1-4bdb28c258dmr99392665e9.19.1797844623906; 
 Mon, 21 Dec 2026 01:17:03 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:03 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:50 +0100
Message-ID: <20261221091657.179589-3-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/8] package/scdoc: bump to version 1.11.5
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

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/scdoc/scdoc.hash | 2 +-
 package/scdoc/scdoc.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/scdoc/scdoc.hash b/package/scdoc/scdoc.hash
index 8917b4038..5ca598a3c 100644
--- a/package/scdoc/scdoc.hash
+++ b/package/scdoc/scdoc.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  e1a9c2000f855123a1a50c8f897073e0ee95fc41787431efe3864c2f1c2e7092  1.11.4.tar.gz
+sha256  98780bbdf16c1bce89ef3a8c0f537ac6e4ea77087b609e7698857614488a2a62  1.11.5.tar.gz
 sha256  ad227c56bf22c9fa35be3d383789d065698904b61161f6a8339b91bde5a3e48b  COPYING
diff --git a/package/scdoc/scdoc.mk b/package/scdoc/scdoc.mk
index ab6e1b454..0725ac0d1 100644
--- a/package/scdoc/scdoc.mk
+++ b/package/scdoc/scdoc.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SCDOC_VERSION = 1.11.4
+SCDOC_VERSION = 1.11.5
 SCDOC_SITE = https://git.sr.ht/~sircmpwn/scdoc/archive
 SCDOC_SOURCE = $(SCDOC_VERSION).tar.gz
 SCDOC_LICENSE = MIT
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
