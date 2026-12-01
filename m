Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCF8606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bc75JA4R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLecIHyb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E98A780FAC;
	Tue,  1 Dec 2026 02:40:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uL2YLwhVStaP; Tue,  1 Dec 2026 02:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0ECA680F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092802;
	b=IcQDhvzyM2fzPL5h87HubPATCgld6dPKEDggHr0+UyEFBrF0Z01/Fy4tgvxllivDNFwR
	 eYRJP5GOkB8ym4juCnEGEg/moX9gYD9X/uZ++YKuxqtYiFBu+1x+uIlj22WBbtlFT2afJ
	 EcBdtmYpkfUFuOG8SokuRtG+L6P5R5RiLkNhm0RJJrjxQ3ZgSVlt6hBMC0rcyDRfiq6db
	 Lbd7g3mnXpOsIaSy/eJ+DyNVpishAHIpTSfb1O9hPVeYvLS0zVm93RWzY+Y7M3Mf7Q6OT
	 idnOYixYrke0gVZVSRjgF4stT766ac9RrUpnDauR86Fh7ZrQucPK2eB1Ib4gmDreY7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092802;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W2t+s0tVohg1KG8NR2WfJM73dhEUiylub3MA5xMLXys=;
	b=YkG+5REcDdKpKxUbxySwLOMLu0kHhqfMddC2TSh+8grzQYCfdavdCTv7mHaeKpRPS7Eg
	 KTplJUbwIiuFDhLItH8q172q85QbI709jsl/QvG5PpsVk3IvJt4KOdBPwIPXNlAe4K/XS
	 KACkMk+/hR8WUUCyyowXNRJD8RO0RVQsGyAt2h9IK5x9pPGw2ZbrOSDB7Pb8SHE655G2Q
	 Cawc9Q/x5GMLTSMJTeCp9SLKZXxJTuTMzGFK2VbifD3+dhg5vGLjmNv3devmU51jSSR44
	 k3mohaWkflSYr1P1tN+U4AG3Zit5f/mendjqf3/fvmio9N4mzRbzVL2gXn1mRtBlT5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092802;
	bh=W2t+s0tVohg1KG8NR2WfJM73dhEUiylub3MA5xMLXys=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Bc75JA4RURW/vZmwM11nfQvZookwnYdr6sCtirQ/JfoxoVvswQikQM/Yn4XeAQJDJ
	 YJ13/0hjdR3sJcd+FpOEbTr5gnQP6J3vzO14OU7sXaCcizzpFDeRgXVVZ+5MmY9L0w
	 3gzU7OfCvn1Pe0+LQlH86WCrhER6+9YI73KUwTYPWRo5Fp5XVb9yX5OdbygjtH6e8f
	 d721bIl92kQd9rcoqmFD3oKlrs20uWHarZLqrHmxnP/2N5VyIQvn4KKEfPaRxp1Wps
	 4B0IqpjUjiLe9UIz8jJGrpai1Eb+EI2bEmMK3TbFuraHC41Ug6WM/KSeW6loopdEul
	 Er5/sCKQXziiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0ECA680F1B;
	Tue,  1 Dec 2026 02:40:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35FAF325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:40:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C5C560794
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:40:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3SaWMxWJb_G9 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:39:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A51260787
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qLecIHyb
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4A51260787
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:58 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-48e2d5a69c4so5601479fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092798; x=1796697598; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2Ut/B0apSMXMnyOap8LvnpiQ+5gm3Wt+8LGL8AC7dNI=;
 b=qLecIHybbEDxSJnRAj8e7PO7eLZGhcPzLRloMtZ4o2EEYLkmlPfa9jQV8ExR3cy4fC
 yp+y3tYPQHA9V4ocuVK2IJug9ePrRM5vs3TnImpXXljQZE/1Vk+NRDBC96f4Xi+LeLdY
 qBBvqIQ7aoS8cw5388pCxWn9PhH4+3hMdcsXn11Dr1ePauDeHKymqo25G//CN0uYX39t
 CZvFBw5VkWNhk+2RFPkpAJzzRXNlphiGRXvGlHK5gJOPRwWWqXGctxgM9QrDvAMvk2uN
 7KMZdaAr0rCB/kBYxA2f+nYZqiG/Wf3/EqxPbKR0u0GsND6BYRM1bJOQ1aX3INbY/qUz
 eBXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092798; x=1796697598;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2Ut/B0apSMXMnyOap8LvnpiQ+5gm3Wt+8LGL8AC7dNI=;
 b=N3YJexQOpxQhgeI12pwevVNd62nTAqW2Ia9G05PxHBeRTQ8zsZFLtNBIl4segE+1pJ
 Hbq/j4ALenkFtg4Jj7muvKrc6WY9uPZQVuku9mjD3n8DToEyvsxhTDUbRrYMGHbK5mhB
 sxQ5uy5zc0s7ldJDmd8bF9t83FJalq6utF30ZR1i7Rf+0PDMNMVS5tpWxCkax8oBJaUF
 Xvst80ZhmsOZM7JiouUhM6uNZ/wmHKOq4qAP9qh/VrtrCVJ5poIKeT6H/1jnsLP6uyg7
 VIw9mkTbHnkdo8CFfHCC9cdUwVvxzHEeAm4M2AABz1vdMjKfcEd69YIKGsG4/ULjj1rl
 o+3A==
X-Gm-Message-State: APuU4Z9XbdS5TDaRaFKv2PpY7i+Yfh7pJusVTxo5EmmAvi3iku334Urg
 oFE/PhNXf3YbJ8v4DLHHiRqRwg2WR0Ixsx+kxjSX6farL7acJpwucjsXJjmIjcqNXxI=
X-Gm-Gg: AZFdTZdTV4WYc8fNI8XAPWimYW6ygPNi/dZ2f30lRszNALEL/ffBtriFyqeQPQJMc5R
 Ikif5XjHqZW3WRwjt+fDjyc1R7OFpRFzLiClsMvDu90RoRMgcELfPgicHveHM1cv7JcVrJASqWi
 yoveP4laMUigcV/Vsw16n4waX+cAH7UZWzN2Aa8ioWpje22SiNAVYkqvQg/M28G1jCQ6yhxobSJ
 1BuCA7cuOxehV52mA4RQqNE9dY2oKgJRWV0T5LZNjtfg3Ajz+3l2uBamIKM7ke4uLDlLg/1WtBY
 luJO7HrUpXBRAfLRC0+QK94ajEapfxTeeP3HAjnMQetawWrVjUTbSTZk5deEaHpu6cGjJb1uTnA
 U0NKocDKbrSiEI5HXIh2HJ7EvgMe2FHOwS5RwYYeQbYqf/p53Awd3mUxt19JKGKTv1v/KDYTu4F
 Q7bXf57sr7qiV/Oj3bwgxWjVDq/o3OGuMoApMfHe4QMqqcdIdvj/aZmwIUW2GDedqbFOF7AKOFI
 FlKm6Z+wUyBwNSn4rdwtxuz947kzSpLhxAJASTuyEXz1VU/Tsq7TEwdSyRSmtno6QRhw7ENlqth
 sCuXcq62RPjPKSlIrW9Huo7OzcdxSyGW+9mH+s/JunZcCbDN2F6m/jMyVPMI7OwKf557SHVwB5q
 1GuHycl6ej+qkKWJu3tOvSF975LT6yt3cKgcohvL411h8s+RwJwOOeAA4qa4RIxuEdJwyCWOXIo
 AbWfGD/3weNcC+JdkuVDhmPN7LjJyCqKAJPlyTyz6ZmGiC7uyv/16NF8hmuWE0aUik5DNAI+Xzy
 pX2
X-Received: by 2002:a05:6808:13d3:b0:4af:5d69:1cb4 with SMTP id
 5614622812f47-57a09c0fbf4mr38212091b6e.15.1796092797863; 
 Mon, 30 Nov 2026 18:39:57 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57edd22ba0esm733467b6e.3.2026.11.30.18.39.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:39:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:39:53 -0700
Message-ID: <20261201023954.1875865-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-uv-build: bump to version
 0.13.10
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-uv-build/python-uv-build.hash | 2 +-
 package/python-uv-build/python-uv-build.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-uv-build/python-uv-build.hash b/package/python-uv-build/python-uv-build.hash
index 23c6ecffa1..1ee17a8ff4 100644
--- a/package/python-uv-build/python-uv-build.hash
+++ b/package/python-uv-build/python-uv-build.hash
@@ -1,5 +1,5 @@
 # Locally calculated after vendoring
-sha256  42e458d1fb83431e69481a91878e6782c20619ec9d670b1879521725b393b5c7  python-uv-build-0.13.7-cargo6.tar.gz
+sha256  cf633c283c8035b0dfa7a63fe0fc76f6a5fceb76b8804ebc35b00016c73fcc1e  python-uv-build-0.13.10-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE-APACHE
 sha256  860e3d7a86b84e6a7012c7a635fc64df475cebc6cce34dfeb73a5982ec58176c  LICENSE-MIT
diff --git a/package/python-uv-build/python-uv-build.mk b/package/python-uv-build/python-uv-build.mk
index ddbfdcf982..606323e9b1 100644
--- a/package/python-uv-build/python-uv-build.mk
+++ b/package/python-uv-build/python-uv-build.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_UV_BUILD_VERSION = 0.13.7
+PYTHON_UV_BUILD_VERSION = 0.13.10
 PYTHON_UV_BUILD_SOURCE_PYPI = uv_build-$(PYTHON_UV_BUILD_VERSION).tar.gz
-PYTHON_UV_BUILD_SITE_PYPI = https://files.pythonhosted.org/packages/73/a5/916905235227c4f074ec0b125a3f2a5ba1839892e64c9be20200c48bdb5c
+PYTHON_UV_BUILD_SITE_PYPI = https://files.pythonhosted.org/packages/11/a6/4912aca84a5d778d2c5e24d5416ffab0d7ab51dd6b86b0cd8be7fc417de4
 PYTHON_UV_BUILD_SITE = $(PYTHON_UV_BUILD_SITE_PYPI)/$(PYTHON_UV_BUILD_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_UV_BUILD_SETUP_TYPE = maturin
 PYTHON_UV_BUILD_LICENSE = MIT or Apache-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
