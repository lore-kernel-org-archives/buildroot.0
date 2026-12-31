Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA3E606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 07:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CxrcWuoW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=koy6SMUr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1026A60668;
	Thu, 31 Dec 2026 07:22:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WEtdSshq4m_P; Thu, 31 Dec 2026 07:22:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 23EE76069A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798701739;
	b=VsYLiSgmpx+ZNJ67odJQLnQHWqk7HoTvdTu4THu1XDM2Kcoz01iCiGmbrQefM1TWkYca
	 loEkmKbSsu3WB3SWE1QkXop0Lv67DKbrP+p34lmY3tK4+QYAFw7zpEDKVRr0ByX5tcgF3
	 FedTokHEVfiL+2H43HgUEdxZCQnVDXYzAs6NeHP84tu5BMJUo6mxDf1uJ5F7VQY2HqVEM
	 TxXKEtM6CxuMJS31c79yIeieyHyxEa1s5lBD+4srQ14+pDqgBgtJb+7UiJ70Dnl2fRygV
	 No2vle/jyJ7oFABh7bZnBtVvwfro8R+wqge3n1W7gf1Yzu8GEL/vEy4WIBgxPr9gkFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798701739;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tn98WKcM7+VdHikMuEBgTS+OqaJoVOL4vwx2nj5SS+4=;
	b=poLQLZRH9kQYxXGaFtrIgCKWxy1f9hOPcWoHR0WtepAyVfeSeJC171DkXZsXP5wwsRuJ
	 XXnEH1m6XHdHACKnJKz4yAkm7bYzZo9RMSnj0OR64gGNznnPT92DZDNMAOfeW3tC09eKp
	 DaMhxy5yPxlz7Bl5i5KFApfTkXtfuw4eSjNadPRMhL+3rr9gJFbU6B80l0uy4HRTUpo68
	 k1X9NPk9s5p9n64KFhmuDhClp9a2V+gTlN+s0gmxxCNZ/7H/tnjJB4kxw8udCcIb+Nri6
	 VsdQDQoUM0wthbXqLMHJcGyqfW1Sllbfiyxa2fRfJYBu6rRGW5ik81r+b3laKgMj8bQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798701739;
	bh=Tn98WKcM7+VdHikMuEBgTS+OqaJoVOL4vwx2nj5SS+4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CxrcWuoWx0MpOcyWKqnATxrNCZrxqnwyn7/Suqw5VZAQ/qd/6yeVK2pEj3j7riyED
	 gz80W+cBq0gumJSKQ7a4zPmcl05P3FRjjBV2a1OqLkKZqwoee3MvWoqXtP+k04/BSf
	 rXoc2HtLtRoV+4sxrZBW8/Q/uxsW4FH4DkQjPvm1+YjSiwP4K0tm+I28s7mfKVnsjd
	 VukwN4Nrl9NVFDJsHKYRGVxzhrp+nwq18eQPB/B8cHT488I6XLO9mEm3SzsF4UGukh
	 urVRELTth4pWaVt3MPdVC0KZsYFicw0CPLRh4BmdkGYCR5N/d2CeKZGjiP956kFvc5
	 dnb3E+oUW/lOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23EE76069A;
	Thu, 31 Dec 2026 07:22:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30AE3D7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 07:22:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1619780A78
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 07:22:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8mCu120lTTfi for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 07:22:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DE12B80769
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=koy6SMUr
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE12B80769
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 07:22:16 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5a89895a31so190933066b.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 23:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798701734; x=1799306534; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8C0k9ghrnSwu0J4uxjJ4wh6ioYZvj+VxwoeUxcUYRXM=;
 b=koy6SMUrLHf0Qr1YDFM1/T0kWZHn6dN+C38TP7TDEZ2RQUQMPi+UAO9Aph8EYpqmNS
 Lx3TWKEIAHgC9FooWeSOpmm4jEl4YgMvyu0PGCBJAPg1OCtD6yM4qsoHdb0icjJYLMLT
 U0uBTl+nBURp/rNIkuZTZCUg7Wd78PnQtssXOUOOAdrV0/IExixkz5DGWrJg6KT2iWPB
 N+EbzdObwE7v8eIa8sXBIn8iAb7iK5CBIk8pEUvKs4vLnBgtGJt0Bn2oUakoY7CHcKpl
 zP3DBWvHofkewamEGjfLouJ0bsZ17H5tNDGNc3NLefuUvsxk5tASH7yn1L1trEpm8fS9
 XG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798701734; x=1799306534;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8C0k9ghrnSwu0J4uxjJ4wh6ioYZvj+VxwoeUxcUYRXM=;
 b=iNPjHf397Tmlafc1wEvp1/+3E9khgkveWLUJ7Rv3sxk+sCPsKj/XX2E0BpX1bYzjoO
 58UdDLdsw5WcdDY7dHnyZCSybLWBd+wsyki50aA4pGjDhjrUTrOYpprvDVIDVFDHakAV
 zPwDwl/kElWu9z1ECp+nIcx+fTSB7C0CFW5JvFBVNqj5Jn4Wl+BSGRodnIRH3O9kTaN8
 sxfhSC+Yc4M1oOBWTLNO2PUUXy/Ms2W179i1Nx9VVSdYB5IzgG62bsr8g+vGi211R7XJ
 BKwnPgAKCc1lFXqP/8B3Rl05X35gog++UVMbDv1RBs6b/ug1ZzVFtN/AhVtW1nZ+etYm
 HSQQ==
X-Gm-Message-State: AB4q+uHjnPojqmtkI1rHgJEQ43LBVk04urjf7sbTpaBHjZCWrPGsI5+7
 lajOPYiFft+atH4S5HZy8Yuc9YbNfw0DUNMSZ4dAaPLSgDHEJcDVJeSyR1Va2w==
X-Gm-Gg: AZFdTZdl0/S3DtvLU6ii68d8SO8SfmdJqqSGV0Vy5pEMvdOrfmVzS4A350vK11fAVx/
 3/lntyey3LcUVSvLu/BS7OgKDcav42mJs5kkUQWPEdPYa8rN+fIkvJHFhTP245BEMZBB+4SJWCU
 tApdx20G/RjZ+inCHo642h+elc6c9V5MgaAQ0hPuo6Te9pKVRJ0P748ZUt7ffSup2BI/miNbyx+
 UEWM7xAJBubdGTJq+6xuyAglP7iqz8WQ7JnCrHF4TWIe+tWlO+WffkqD3Tw1y5v79OBv1h0FJ3J
 CSN/jScy/soxZt559V4U1l/TjGxB1S/h1+godMGWfdBQIsxinh5q5euL18fDkGqZOILfJYRgvcN
 /Fv1rlUVlmRl0vBtH82tbKryA689yu+pe2Vnt4NoqtNuc0rI15wQq/cjtKm2/qtiSJA+cORyGZ7
 hDV5NTdzGnhH8SGxv8IrsO4AiCKkv07oDtjD4hVG3Ykw9QMOWTYGK9ebc+WiwQ2DW3dyXBwJuLT
 U7saCC6rnbHbzigoccB5V1iCGhseganYhzAn4Y823CrPXMRbnjUnCoix6dMKjZDaRIzxmDymJdk
 Uwdi/Kc/30SlCwnUNABgAq3pmcIyUjja9a6R5SWneGJzf64ErGHYM5zuNoUF118wo3JiSz+MNfF
 gwoSsyDduFoLU1h73ZO5Nh35fTH3ZVg==
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c59ea80edadmr1539836466b.27.1798701734076; 
 Wed, 30 Dec 2026 23:22:14 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a637566sm1056098166b.61.2026.12.30.23.22.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 23:22:13 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 08:22:12 +0100
Message-Id: <20261231072212.2690742-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-executing: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream submitted patch that removes the wheel dependency
from executing's build dependencies, as this is not needed on modern
setuptools.

Fixes:
https://autobuild.buildroot.org/results/d7252df3250e28b38f973ee8e31aeee006a7a6ca

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...op-wheel-from-the-build-requirements.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/python-executing/0001-Drop-wheel-from-the-build-requirements.patch

diff --git a/package/python-executing/0001-Drop-wheel-from-the-build-requirements.patch b/package/python-executing/0001-Drop-wheel-from-the-build-requirements.patch
new file mode 100644
index 0000000000..77917dc666
--- /dev/null
+++ b/package/python-executing/0001-Drop-wheel-from-the-build-requirements.patch
@@ -0,0 +1,30 @@
+From ede68523bd328c5525004a2f4c9b923fe5993fa1 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Thu, 31 Dec 2026 07:55:45 +0100
+Subject: [PATCH] Drop wheel from the build requirements
+
+setuptools >= 70.1 builds wheels without the wheel package, and older
+versions request it themselves via get_requires_for_build_wheel(), so
+listing it in build-system.requires is not needed.
+
+Upstream: https://github.com/alexmojaki/executing/pull/126
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 8ddd71c..cf9a550 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=68", "wheel", "setuptools_scm[toml]>=8"]
++requires = ["setuptools>=68", "setuptools_scm[toml]>=8"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
