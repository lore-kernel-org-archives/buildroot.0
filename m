Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D9E606A325
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IloHdNmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4uKxhEr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03C574051C;
	Fri, 11 Dec 2026 12:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aABvfmIR3HKU; Fri, 11 Dec 2026 12:38:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BE8D4023C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992688;
	b=XjFfmwj0eQybSOeWdql6mHX8atUD+b40XXdZjc8vOwXGaThgHaCU7vjwOD/cMdC+0fUQ
	 T2xwN4Ik0AbTQbX0tG31OA0tj0Bul1GWXOfO3r8zl3W4IHBLCo8Yv/Ryiuow+a5K5gslW
	 cYG3hIUNm4iIz4r2vX1wEsvh3ZMQhHLLZw8kESunVHYRBoK/Ia2NJ7hH4chBiEnfxkpHM
	 lWJz4ja3KhtTs+WdakybaAD/uA5LBKy1+DjSvime/W12nDeoiJnPvmjggxRTulAWFVpqr
	 +p+JkLB8KraWjtJfDVZwuyRxpMSMBXXAkvkVTiSX29zxlg3GKHVhKrO92IrFpq1lKww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PxoLqwBoOzkguVgCwSLMwmu7bb4VX2W1JT6NORPVBco=;
	b=RnBoZClFqLSBK16r5qlqjbRoLgS+iKAS/VtQepq14nmGL35uSKJoP+iT+ALEDHqCHs84
	 jezKmWLw+Vg1ouJQJHIi1A0rJhkRj1ZiJg3WMtbbgacIKklpiCUZCOnVYpBrAmY2f4BLi
	 a9IzAPK3rmUwsoOyPIpY5fPtcENcF/qPOONcpniclEswavXXunMUP/dZSRao3+G52TfrO
	 UY7+alrgMQ1ZmWaNYZhB3OfnvgkLGMC7PsDylSiwXJyhxPN9b5DtC3Tw+XIrp066Uv2g5
	 bC8Gpxum/4fHfhVu2lHviAQI+5EUKDUVDsJ9xKFdqJuAnT8ByQB5VxIoT1k0WyeFENQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796992688;
	bh=PxoLqwBoOzkguVgCwSLMwmu7bb4VX2W1JT6NORPVBco=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IloHdNmgiUnmoFOZOEgfgeLO1QWVhlvpI6KSHzGZMZN8YgEEfj565cna6NA/PB0f9
	 QcMKfMauZnkEhaby902gVGct3OhfaB8HF33dumBbfBwY2sGmJ7Rq0eWoIiEhOq5g0Y
	 jJomL+Tqqqf2r6CfXd9EYPqjxqYj4s1Mf732Mbu9Z1oyVMMVF7RXPHykO1YfV04Zda
	 HXY+7/B3HU8qCrfdch3ctwwDE/+aFlwY09h4l0CrizNbtiRq+ULo1DABJw2Z3bYbKJ
	 AVnO1DmVExpX7NA402CHCIqHxo5d1mXf8WTy73ySLgtZ1xMXVd1x7JF6y2awp2/jAJ
	 /p55hz3pzlfDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BE8D4023C;
	Fri, 11 Dec 2026 12:38:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC603111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BEF0A80FFE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UnsKhKdINQQu for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB74280C75
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=y4uKxhEr
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BB74280C75
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 12:38:04 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so453599f8f.2
 for <buildroot@busybox.net>; Fri, 11 Dec 2026 04:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796992683; x=1797597483; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uWgyFqCOrlYEkkrObqgUztQyEsjkSajHhsLYTiK+gWU=;
 b=y4uKxhErYp1bVPNJ1JyAaWnqQsv929r/fjPa5UNZSXfVwy4GxmmO8Vhxsj+HbDM/di
 BLxHQdpAFWsDYeym8u5hcWZkSbwDfzQoZ1byHjZnomySx199YqowLymKMT2ui8HAo6tI
 g3QOkPiOj+0cenbbiot5M8ku4cV3NOyM/cqCQEGx1wedf0l2K5A6clPFm/N0j1/r22Ip
 2arZgJR39Um/LPaT6eTSpem5eoaU9LzJnpiQFWICchu2YeFrSwpaPojMCyizrLYSK7cr
 Yv2utW6okEjGvBzC/OAt6ksI/5jljItKRDG/OhEER/QEYHYwOjk/9goGMT7tonhDzoxE
 8kLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796992683; x=1797597483;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uWgyFqCOrlYEkkrObqgUztQyEsjkSajHhsLYTiK+gWU=;
 b=cBdA0KM+l59ai+0F3DViykCJ3XZgKfXH3GTGT6y21T5aZm6aGkFszN+gpP8QIBzvz9
 QXbtrV/RU45+Cdl4m0ljt25keouwERbvbGmmoF+oY/hEFNTiOHQ9mE18BevxYYn2bzHE
 Q6NZgDNxMcuYZfopjo9+11E89OvwztCYkKjTpChcBfxItVfk/d6IQouNQfDDrTSC+iXZ
 RBbYCq9Pu7EYQZcL8LyFOWArtVWK0A0LqrBA+ODHQxRgpYGfVsQ2aQuH7e6w+G6pyAvL
 cAZG/e02G5GaCEGYE9xK83T9IxE25n40gPQp7gXy5KdZRDKS3o9RvBF39MxxvsvCQn8c
 Hn1A==
X-Gm-Message-State: AB4q+uHYpIeBAQnmmOZBhcn//TXpqO4CCbeBwTNuWqMROZ1Z3bDRl1Kj
 h2Cw7xuqealjsGubgrw1ioSuavirXu8adNE84h9s1Oa/FP33SIq6GIPbutVf5w==
X-Gm-Gg: AZFdTZfyeNsKKBjq7EB15hsZ+jtqx9gMP4cxeS+DEazvFp1UO9lux7TrkF8ZR6+dvof
 JUsidHWQbfDnxHCD5x5FsWqMHFZfnxV6dilSsm1LdnZJhrHUiF2RWCTlHKWYWH3MmOQhp/z5Q0H
 L+zQkP0EK5+O/ELrDGbAitDmnZdyo4QLmLT4V4LzlJaOPeapm/Ll44Cb0ZQzwvR13SCl1xKGK/d
 naX5E7PTzhfaQY/FwikZELxaOAz+oaBCuwXbQ/xNJcUjxX2Ii2mRRZXj/b7ZG7NajXh2zHmkSer
 sms7vUkEasEMxSxNb1v31KSu2hRxXbBWRnzS//cmh1Y8FcKklZycUxL4SracTQca7MeumKKDCjQ
 WhOIpkjzniTZEnKaLOFODmm+CIUp2fTyAm3iwX8792TlAima0p8fkarS32CVu87ooclIYmzVtX6
 bwN54GGsXuPuJ5324TaiGg5qWOQH7Cgm718FYWYd3y13Ql14sgOFZJ4qO8caCDWdiixWvFf6/sd
 RaNB6OuZH9Pvkhk9WMfDN7dUDIBA/lfNdtUtWUOYPALwuPG/zmt7aewFzmKv7gpZdXyX1iGZ0vu
 1v/bB3f3OqWo7/6eyeXbG8opv1hgR+mhmsSxqv4I/+BjnmIchwXs0twAkph3VQjFcXAGJNHgzkv
 w/tB7rvet
X-Received: by 2002:a5d:5958:0:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4e33a13d6f9mr3150597f8f.1.1796992683030; 
 Fri, 11 Dec 2026 04:38:03 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3450sm5708863f8f.12.2026.12.11.04.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:38:02 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 11 Dec 2026 13:37:54 +0100
Message-ID: <20261211123759.15815-2-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211123759.15815-1-francois.perrad.86@gmail.com>
References: <20261211123759.15815-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/6] package/luarocks: bump to version 3.13.0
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

this version includes the support for Lua 5.5

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/luarocks/buildroot.lua | 2 +-
 package/luarocks/luarocks.hash | 2 +-
 package/luarocks/luarocks.mk   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/luarocks/buildroot.lua b/package/luarocks/buildroot.lua
index 2b5235866..3b95745cb 100644
--- a/package/luarocks/buildroot.lua
+++ b/package/luarocks/buildroot.lua
@@ -97,7 +97,7 @@ end
 local function get_external_dependencies (rockspec)
    local t = {}
    for k in pairs(rockspec.external_dependencies or {}) do
-      k = k:lower()
+      local k = k:lower()
       if fs.is_dir('package/' .. k) then
          t[#t+1] = k
       else
diff --git a/package/luarocks/luarocks.hash b/package/luarocks/luarocks.hash
index 9c69e31dd..e934a3a9e 100644
--- a/package/luarocks/luarocks.hash
+++ b/package/luarocks/luarocks.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  b0e0c85205841ddd7be485f53d6125766d18a81d226588d2366931e9a1484492  luarocks-3.12.2.tar.gz
+sha256  245bf6ec560c042cb8948e3d661189292587c5949104677f1eecddc54dbe7e37  luarocks-3.13.0.tar.gz
 sha256  660773f53ed17cd0d8be7d67168c25e8cc664a506788c7b5971192bdd2994a9d  COPYING
diff --git a/package/luarocks/luarocks.mk b/package/luarocks/luarocks.mk
index 43d099726..69ce6191d 100644
--- a/package/luarocks/luarocks.mk
+++ b/package/luarocks/luarocks.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LUAROCKS_VERSION = 3.12.2
+LUAROCKS_VERSION = 3.13.0
 LUAROCKS_SITE = https://luarocks.org/releases
 LUAROCKS_LICENSE = MIT
 LUAROCKS_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
