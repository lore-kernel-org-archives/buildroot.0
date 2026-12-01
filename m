Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA37606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TOyhaM/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgllqsPk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E573F80F69;
	Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OkBmuujZ0MYZ; Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04C1780F61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084434;
	b=Pwo2qt9YrhqToxjgJ9sz5tyIUkWtrYqrOmIkbRskiCC20eualGIPjcFiYhoEQlLk3W+J
	 w11rjfD0wwiXGl4quppSitZbmlblU/hyx12G2usLGaQprKmUBUwxkFM6NpgbiWPI+370U
	 uXpNYIytmwGEpewAKvyTizOSv4V1LoAutYsjqHr8jD098RtvzXDN6MZQV51YDzC5qHVxn
	 +rpCc/aYN0Bu5XGQgsCUajiSWgllsuuV2ELlF/2pZnqVIpv/kgnaaF3fWOLSnaZCk4Lix
	 qGYGqd5T0Y2Wv8mCqdSqtK2FUcK/6HwpBONL/SqJAyiBZbfj+W8wEKkSBr993RGRpsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iQQDl4MSMQ5JA6xMCl79MfRoZf4Q636Ep7YjD/hvNqk=;
	b=eNuDyeL4cpfRwYpqGefAi4h3Rp2sjXiuMc3ywDgwx7BxjYseE+KtG7DdFvBQBoB9xbHt
	 Q5pqYiGx+AqlKe+TVJ/1JW5E5se1cHv5Z2Hx+b7E5tRr17u0hRxZY+1GEglcckVUIfOcQ
	 DiVUA56yQx0ThEXeXYoYh4XDifUziJ0kQY4KW3Yg0UHwV+AmSFai1eZzyDFh7Zy1dT3sC
	 kAjD8JtaqyhU7hO6DdGuyRvveCdx1YmVI91Tow/DXhAGm0Tp8pSXuYbXZ9nYzsGqyNEFj
	 VTvInjDO3m56Qqk5vbnnEQgQ8G/Tk17aNzCoW3u99siarI9L7heSAQIlXkQp2B08Lfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084434;
	bh=iQQDl4MSMQ5JA6xMCl79MfRoZf4Q636Ep7YjD/hvNqk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TOyhaM/lEFfHXbdxUheddgqj/V/NcpOj7ORs5NQZoPcMjQ6e9IGVcL+xtSh6OY0TT
	 K1F5xv2xfWRgi9+gfYLSmbsmMMtO0Xf217X75kfpGUjtRfpPmort+rGpFGIDq3oK3H
	 0PPxgonjIwMN3O5Bwu4soEk2lMbppu4X6Pwf4SdgJimFEr8IX/lvSfTc4owJ/ofz6G
	 t33UrncodF8zEAf6Ryrzg1lgogxWEYbQ3f57gbBEi8Pd5ad2REbtgHHItRFk47s0QK
	 2VfqOKAUB0CnLT+TNhCnldITkwAeJvnGfYuszn+TxBl0I8aA9BVUUhuZpk8jOZk3Tl
	 u/7HEldeNMZqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04C1780F61;
	Tue,  1 Dec 2026 00:20:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AB398325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 90216607E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwQlzckAaZDZ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A65BA607BA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BgllqsPk
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A65BA607BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-70b875f6f1fso8888079eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084430; x=1796689230; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fMbnNiY2j5VL0O4yyhqj7L7Pf9aTsFvg4pNSJ/Kr8bU=;
 b=BgllqsPk8Tq94FUC1RTvg4LnKQBjDeegyBMEXzdjjEZ/1U1jGUNa7LLzwatoA7VwUF
 JbixrOf41ffyhpaAX8gO/opuLlCo8D3bLkOS4BY8uasJhUV4RuEKwazUj4k/keZM7SqK
 NX6LgP65rUH1H4MA/H05gHxOP0ErrOL5fSkkQdP+VCx63M3W1yxNq+gfsaoIkHQmIdYc
 58OyRpAjSwCG7GYvkKLODCgPp36La18mV/k+iqQsjpr3HyxO6tTUOoqALEumRhU8k+Jd
 rkp7L9HhM1nU6wnibDhKTJqKJxiH4waOY+ri99ZSoAhOVuWixGEgXdMz2h3NwnzX/JOc
 3TGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084430; x=1796689230;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fMbnNiY2j5VL0O4yyhqj7L7Pf9aTsFvg4pNSJ/Kr8bU=;
 b=inWz6Djz9KWP1cZwr42RfKz+t5b555gclIJuJvhUkDe/aDcLAAA1iU7XO8tU0G5LDi
 I6h8zATmoP8ggNk1Ttd9FxpTgJUn/yf/cEnSHmIfyT/h86QhJa9Z8Z4TQ7WC92QF3CU9
 6Lp55XVJHwchTodesXZODNVFDINFZ7IqsZCYHr78IWYffxk6gZy9FFsRXVJzHVxv9cVn
 2xOu7CVwxS7xBJAGmidmDdk2sSC+nh6RdBhAwTXPJeh0zHiVViXJ+0ZflXJpYTK+SrwX
 sz5QRDToBD9bvZAxp6vOo7WaL4y7yiMCIA9qevXiUEGQNt3EdL55k4o1WWOMBwyLNEXH
 Zdsg==
X-Gm-Message-State: APuU4Z+ZDA2IjmnLU/9PwATS3lRTsigw9UdK8+oC4dP5LgMesalX82lD
 E0/vvh+CKYOlB9bPznoD3rcTXbYwaFVyaeQDACHCximQeTn83aSpPOW5AuW0syuJ
X-Gm-Gg: AZFdTZdRcOlNsJoyR98Tg/jQeIZWa9D6zlW358dYsKRD9afExt7xa9JCm6JrfmWrHma
 vPvsBcznwa5Mk8HqeprCMcs5SVnj6Hj5DxLz3XJmKhShXOP5B8o8XHOVTJwgvAKjYtpJMB2nUcN
 DNgCCy+Ajut2pviwg6Pb93X16Ox+ZEcKUvb1Wc/nj2L1TDtsfezLkiGlsNqn4cEkFM7uwQRZV63
 3yBuaVyDygvVhFZJV9/w7fn8TLcRNyBPzXRVDNiyP4/spJh5+MEMi8DOTZKvd707zRlPp9gXhsg
 lyhVKPtMyrTRhBlAM52YsWBw7GIeK8We8QRaS+ac4txJtJ73JTUvECQQ49fR7NI5d1zkyU++WYI
 5z3SVDP3crm6cXrJx81dwap5UeHxmpkQZ0ZA+UsfbHeoPSpkeIH5xgNT44v+gHKFy3+DRK2iSUC
 ePFiDdWOigVQSgwifi2/EgxmrSiU+LjA0XwSL24HtMaFbXrONQ8402YYWXkzeiEk/o2ybTG8irB
 Kh6C+TF906GOy+92AkJa9sJcNn/gE+6iYDLQZJ8iXanc3k7s6Gd1CAhHO0t1VelvIF0uXSrRGj6
 Fo7SDU0ilUhO0XKY90G5y8MsVhc6PqXDC6FP+5lyOtmmGmqdAExaXhFvULjIWaanGnIsvd5XSdG
 f/IPF4POwivT89oNeD3SM1bceXKoBdzbyt962yN9jFQZFZ17goKvR5/TOWvXfxpvmYHxQWHwQFb
 43LaavZc7HXNTCFZ+fL6JWunylXQX05hvszxPJjxPcbD9kC5oPPqLLf2o5vHkLsDTQMW8QDZlbY
 PnI
X-Received: by 2002:a05:6820:612:b0:71a:fec1:da41 with SMTP id
 006d021491bc7-71b3945ba43mr30533891eaf.37.1796084430467; 
 Mon, 30 Nov 2026 16:20:30 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:19:59 -0700
Message-ID: <20261201002025.1461003-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bottle: security bump to version
 0.13.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Arnout Vandecappelle <arnout@rnout.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Restrict the character encodings used when decoding untrusted input.

https://github.com/bottlepy/bottle/releases/tag/0.13.5

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bottle/python-bottle.hash | 4 ++--
 package/python-bottle/python-bottle.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-bottle/python-bottle.hash b/package/python-bottle/python-bottle.hash
index 722eccba94..86ee5d6df3 100644
--- a/package/python-bottle/python-bottle.hash
+++ b/package/python-bottle/python-bottle.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/bottle/json
-md5  a8dd2700b477b86a38510a2a31d07c78  bottle-0.13.4.tar.gz
-sha256  787e78327e12b227938de02248333d788cfe45987edca735f8f88e03472c3f47  bottle-0.13.4.tar.gz
+md5  8d49bb90e6c2bd5de38061cc09f0ae64  bottle-0.13.5.tar.gz
+sha256  1c19bde4f7a8ec51d797cc01686c2f410d7d9cba694b000a1e99d1facf9d548f  bottle-0.13.5.tar.gz
 # Locally computed sha256 checksums
 sha256  af150257b1f7cce92b6207854f2e8f90ea9ae52d7cac758d13a47bd12e2a2443  LICENSE
diff --git a/package/python-bottle/python-bottle.mk b/package/python-bottle/python-bottle.mk
index 01a73514ad..1031fefdcf 100644
--- a/package/python-bottle/python-bottle.mk
+++ b/package/python-bottle/python-bottle.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BOTTLE_VERSION = 0.13.4
+PYTHON_BOTTLE_VERSION = 0.13.5
 PYTHON_BOTTLE_SOURCE = bottle-$(PYTHON_BOTTLE_VERSION).tar.gz
-PYTHON_BOTTLE_SITE = https://files.pythonhosted.org/packages/7a/71/cca6167c06d00c81375fd668719df245864076d284f7cb46a694cbeb5454
+PYTHON_BOTTLE_SITE = https://files.pythonhosted.org/packages/cb/b3/cf9aa592b30d1cea2de9da692a527666df4ede5d6839cbc8b9ccd395bb76
 PYTHON_BOTTLE_LICENSE = MIT
 PYTHON_BOTTLE_LICENSE_FILES = LICENSE
 PYTHON_BOTTLE_CPE_ID_VENDOR = bottlepy
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
