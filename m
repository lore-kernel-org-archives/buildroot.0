Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D9F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PVlc4sja;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWIyckfr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A84780FA7;
	Tue,  1 Dec 2026 02:37:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o0kUr1uKejPR; Tue,  1 Dec 2026 02:37:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 836BF80F72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092661;
	b=C0gm3O5hE/0kSDwU2PWCOwN+rddtQQYX1VqS5OJE3Os//4h8iI9ol1Dxsae5jVtPtouR
	 jUWE+xSG84PTn8CX9zu3Qvz1Wv19HeSArRFD8SjDTGDuLAcBe4FSNF/w19YKGRkr6lSOm
	 0IuetJV5x6ZoSaF0ml0n5xdI1zvv99ggcLberSv7YQr31o6tWL2SOvraN63dMe4EwSG9u
	 zvmf8zCL7jtVEPHetncqnpq9HefKo/+NOrvK0gCbeesHKmt1nzUuy8kbp4Eo7XojUZA5t
	 9HW/MOHPlIPHI750syQym4bVv8cIB/y1dFsM/b8L5PppRgHnEXfIu0KVjTaihyi3Mjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PwYBbF2cxNZ0UW7nQg/Qa9ASpm1DJNZkCShAu+e6n68=;
	b=EjBOXREBwK3cqmev3Aa5esNxm4CL4gG0grcNDa9nT6fMFosapxg6DkhpjAuXBETDgduZ
	 PRzyB2Ned83eEpRMFzZBRml9l/mL5rp6lfyVhL9RShMog/hk6H6HJb2CoeZYT1dkCRix9
	 ShdJku02w/8RjOZuEiR7JnxN+56sXm+Tza+CxOQ7tFAlOIZhRIF5NIiO2XnADWOifY68W
	 Q3+YyEXS+koFUuS7Cmh52Pg/WKO3SlPcHDGwzFCRA0PQiiaIoLT/xHRg4Fc8181DQDNND
	 Z/p/7A+4CLF02X57XIVdlJBFZ5+/hN8FrxdsKsNXWOmvWo9ZhG3uSme86pFjPmhjhFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092661;
	bh=PwYBbF2cxNZ0UW7nQg/Qa9ASpm1DJNZkCShAu+e6n68=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=PVlc4sjaFfDD32X1WHNEUQkmXNePvXxO14NmGcoWIYcZqbIC89Tvo3L4LD2SgqQBT
	 M2T/ZnsiOezjbqOd6I/DPfNdK5HVFvdaLS2ivMrp1o6bqL6pWebdYp28XYr+IsBgCT
	 DXYei2Hjz+jv/Ernqn87idKcFcH4/iE3uM6aTmEsioV7zM1xzjrX40K8FDUeFMFbiz
	 spe2UuXWvPxrTu2bDhYhcIUODSxhz9QOhgrTd0h6U+ixAx/BiOSmKzUB04D/73E6sY
	 7WF29OoIhs918DKLgYxy3ABf5jKVfXn3ockAFaTN6wzinY2Cq8dp34Fcn7WTFZ/1f8
	 HlXnRVgpPE6qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 836BF80F72;
	Tue,  1 Dec 2026 02:37:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE0DE158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 942C64071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VOmFu8AHtKI9 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:37:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 309DF4070F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mWIyckfr
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 309DF4070F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:37:37 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-6df5e315bd1so8884095eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092657; x=1796697457; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Jiwd2Lfqhflc7MzcfMg9SwXUHDw9jo54ChowO+dlB4=;
 b=mWIyckfrxwb0rIduhu8A8SjexSceA/g9aGPF8LSr/PZ8/PBHBM681IICKDkJxalbyN
 bFKxj4sn8nZTLqo6z5lxedcYjMRJHRRWZIDnTh55UjiAPPjpLfg1gghcDu8PiM9ELVWK
 p76MpgeBxpTFywvy1orP66sTLAOeIusuOK8uW7V101uhTo52PAIjHaJO+zL4rjTyqArG
 ObcIe3snIBWEwKin07rUHu/5PiyFP2+9IddgiRaDhvEr6TE2KgLE+hPJ05uKIdGKhBCj
 j6x2tHcl/MfbzQ2tpze1QH15/0HB4BdtqYZ7VZ/9cmNei6cDTG5jZ7mD5jJPVKFoVt4Y
 tCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092657; x=1796697457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Jiwd2Lfqhflc7MzcfMg9SwXUHDw9jo54ChowO+dlB4=;
 b=ifs+gSqjxRnO+RhyLPFx1fwn/zkRNNbkLIJpSRytYH/y2sar5gvQbyR3qIFBO1/AKb
 ta4Ac49/4EamMSq1bPJWl+Zf1KG1LYWHIwS6KJy0Q2grU7bXpzA/92X+uVGNhVPbWGSS
 tl7Bma4eReTORWmP/TvwmAcj8vhgWO1/qDkUx3ENuRldGF2yAp2CDuBjllDEjbn9Gsqu
 vetqLljQ9NdVDLU4FsKUv+n9XKe/TIMoRK+vL8trrRruY6HvZuZOh7lmz/vVtHT/GYcW
 JCXG1+5yTDE7NSP/oRfxL1Vb7fw4nGJcN8W9IU6cGLgrQkr+edDT+W/ms29x5W+O7g4m
 h26g==
X-Gm-Message-State: APuU4Z/8I6p8S1HPOApOZdijfqG0cNomLfnaFvKygZ0WcWO86scCbINs
 Arcg8rsw6SF6WvjL528IZ/stCLPH1e/vODil1fLj+yslhNH0GF2c3g0rLVbsg5vEKfs=
X-Gm-Gg: AZFdTZdpFoBHUvc4YZnYHE02gD/UZ92w3aUaAUrPNWoxWjZ4PSC5T/KaTOfQ7U7xPKF
 RrOQiKT+rzJ/332mW5CdFTW5q/MLn7ii4okphN1fcB3jRcO6Rj00fotQQ9M1lLalorIMCYAmnQ3
 Sery3hiqSkycX0FaXuuvvio75MRGSSs8l+SWXYg4mIachAhaofaU3/xKmOJdGp47hwa6rLnnowH
 nhVNZfnlqJUExxw/xVZ2S8CG+mU5f7n5HdsWbP03r7HcNfbw+YBCY0SgMU4gAqIEuZUAuWHZAN0
 sdBOkbd3IABxmCEXu2RsrHMAmTNYjNLIh6lPfz+wVZw12x54LxuKbj5mIiue2Vkig0q3VoK3kqi
 59+fT3AUhTVI1SGzV1zpKEQnzW8WB2VNMbKORZQcML2vmDm/owlb2+llckwz5wgbcHO3Dviibga
 BEx8NxbwHi3BS8GmpxARVPxaURlrqzMyNuNN6xnyG57CPH7Kbf2XPKTkCP9FjluOr/8utIqH5GA
 o4acJ1EwBjoAV/L3hzzX3HiTZda6xd1zghkN/I74mS7fn/LwMQPz0ZFqDvntDiUkrMs/oaozKp0
 MahGMu9VF2jgJJdTBpKHJ4JCBsON+M7Hnn9MBt+h8ShrFZ1h4cRAbW2vTLJJj5QDT0SsqwGLPeU
 COp5jmt4CNEhxqIOX8cAM15YOOJZXXl98dKzAsMt3o6rRc9yVRwpNfQLxDp49CqJYIjWXbPR/Bj
 QPkwSf5QLbsAhquGyl/9pFqNWUU5Dl2GbXeSIzPNuaVeRrBigvwMceSfe8HYKDojABvqoKWh65B
 Sqg
X-Received: by 2002:a05:6820:c305:b0:71a:f583:67e2 with SMTP id
 006d021491bc7-71b394d8552mr25364127eaf.18.1796092656982; 
 Mon, 30 Nov 2026 18:37:36 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b6b680b66sm17252242eaf.9.2026.11.30.18.37.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:37:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:37:32 -0700
Message-ID: <20261201023733.1875599-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-httpcore2: bump to version
 2.17.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-httpcore2/python-httpcore2.hash | 4 ++--
 package/python-httpcore2/python-httpcore2.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-httpcore2/python-httpcore2.hash b/package/python-httpcore2/python-httpcore2.hash
index 1c202dc6c5..813bd154b3 100644
--- a/package/python-httpcore2/python-httpcore2.hash
+++ b/package/python-httpcore2/python-httpcore2.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/httpcore2/json
-md5  118785ac17d5a4d0b9122f998ee2f705  httpcore2-2.16.0.tar.gz
-sha256  c72cd0413563b17e1cd8354677dff887466f8ec2551679759e93126534428643  httpcore2-2.16.0.tar.gz
+md5  4cedad71cb7e7bbf197ca56941d15d66  httpcore2-2.17.0.tar.gz
+sha256  cf652b1f8e892ada4ab189b395c444ca3afbea4cb9a05f9a8359431228c0d040  httpcore2-2.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  c4df125c807b0613501e943a5c92496dd11d2c16604ce396097a8dde396304d9  LICENSE.md
diff --git a/package/python-httpcore2/python-httpcore2.mk b/package/python-httpcore2/python-httpcore2.mk
index 1f292424c0..f1565a5930 100644
--- a/package/python-httpcore2/python-httpcore2.mk
+++ b/package/python-httpcore2/python-httpcore2.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_HTTPCORE2_VERSION = 2.16.0
+PYTHON_HTTPCORE2_VERSION = 2.17.0
 PYTHON_HTTPCORE2_SOURCE = httpcore2-$(PYTHON_HTTPCORE2_VERSION).tar.gz
-PYTHON_HTTPCORE2_SITE = https://files.pythonhosted.org/packages/c0/61/afa9d6b7452f9eca73f73d45324eb0bb52f098fd5e6049bf6b8263be9b4e
+PYTHON_HTTPCORE2_SITE = https://files.pythonhosted.org/packages/ae/c2/5ceabefc58023fb8d40d16f35e389d6ce1f0641e07852e20b10a17723ada
 PYTHON_HTTPCORE2_SETUP_TYPE = hatch
 PYTHON_HTTPCORE2_LICENSE = BSD-3-Clause
 PYTHON_HTTPCORE2_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
