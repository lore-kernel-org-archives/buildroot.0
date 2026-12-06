Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21844606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 08:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rIobZ7Bz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONelPgCl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD6D8406F0;
	Sun,  6 Dec 2026 08:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8E2SvkQVtYQ; Sun,  6 Dec 2026 08:22:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE4EA406E5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796545373;
	b=E2ei15gVXmJlv/ow88p2SEA4M6G1bffb9mrWe0qtjoDArDCvD914nUNXppVYTfxnUICj
	 7TfNB8YvXleHRx1iz630kGPcmFKI+PbNbhrW6fB71PG8vFr2a9mdwIkt8XnfPBCE8DUfp
	 GVnbh7HTayUFtUpY7gBiI8uUVCby6VjqeIl0TJnSK/kxIY5s253bkORoev/qEXA19MyGp
	 bJ1Lcy3Q5HCve26qUxWOAyRkQLOJ1XM0vElCSyKy7dFRBdzrgxOQsvaayyjWFsTmRx/zH
	 hPJiIDlhEVY5Rbo2mxRJzjXeU1gmhjeNEwN4s8XnkkJYRaFJrSsyt+7Eh3/fMS2ZBRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796545373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aeBHu2asIW4DXR1yppBYrtKjS44Z9FJdw5g5kIVz3kw=;
	b=VBS/P20m2U7BaZm32R7EsVxzeBGJpQe3KEbdCzZDsFYXu9elQaJzrwcn8IuMX82ZffoF
	 lH62vE/oP1Rx4PlONIULyFWuaGpOi7OSgfskJwOOu5AU6/qAQqlP8BryCsUpRFqWp/8iR
	 ZFDVnt5T2pfhvXWOEXeU0cvDKr4xHe/VTbKHspNoEVXhHeqO2WbPY7var9fpZ766cEraM
	 Y3hhY49fo0qdyUs1uV7B+p9C5RS7b1MwVqSLZ3wD9rfA6PvqMuWovVhshIUksm+bCgax0
	 jX80CBoSgTNcDyKYkIRARvL726cKe8Z1/j5kKZAHr4454XZHOGEFGkRZvuF4w0xhI+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796545373;
	bh=aeBHu2asIW4DXR1yppBYrtKjS44Z9FJdw5g5kIVz3kw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rIobZ7BzvwDEuZCqdJh1Zv3wgKPiKpL9zEL4KGYiaLSfrf0IqJ0weYK6INtg0HM8n
	 M6Y4VoyYNpHKRZiXCayjptowYZOHan/JhStessKmVYsQnWw/9PWpqOupJU9nmo5NEI
	 WDCz1JXxo0RKsRgrgZxh0D5vyehvF13SOYZffiIfOKdhnQwAQ1zOTtkqefe1f6c9JP
	 kpOy1EDDtqd8BchK9QEcyfxbsPKbOTvwUT8XbtVm8jPxNdFyadmAUfX3cvffAn4g7R
	 ten1s85QgJ08fqLwv5ru8rRJNRmzUYC7ckeM46AfUfev2UzZdO3hjB1cwYUZzjBIOD
	 CtWQWsqiGyz6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE4EA406E5;
	Sun,  6 Dec 2026 08:22:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0675B2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 08:22:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E073A80FB4
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 08:22:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q2yrHK5-TlG7 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 08:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9356C80F7F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ONelPgCl
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9356C80F7F
 for <buildroot@busybox.net>; Sun,  6 Dec 2026 08:22:49 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so17140915e9.0
 for <buildroot@busybox.net>; Sun, 06 Dec 2026 00:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796545367; x=1797150167; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fUj47EUbMGWsg3AzDqOijKkmogE42AcbUQQAY+Vu5nE=;
 b=ONelPgClLon6sdbJ1wBiYx69V5mj3G2T4R+eCU6gbH0DSnuz5St4BK0pIThpybPVW+
 b1bfVDgjlZHY8BLCY3tep+mQed3GSRq6fEymb7gb4c2R9vASHvNH5Sxpq91trrgCL0qm
 oJDT8xqVcl0qTvzCoCfU0X7fetUEb8tHQFAZ6bVvWH0LKByz0zBg21ylCdjO8viArWa8
 dVaiyoMWAFbrk97d67HyV8Fa4KVnMqo4bs/Bb7OBJFjrpUdYfii6zD05TEb71kQv40kR
 t//hvvWQGbZ9PFRx9CuvdAQu3YqzHKXxjPDnAy6kh0/75OrmvtXrfZt6faWjBKTYP60B
 UqZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796545367; x=1797150167;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fUj47EUbMGWsg3AzDqOijKkmogE42AcbUQQAY+Vu5nE=;
 b=UeIWjFOZD5n6H8h4LM3algg4IelavpODc+gwXVitlmlNHSuR9Df/rep+tAptRrOR3O
 059/sfsavJ/cEVeGhv9F2815fj6vlJ0ROGG6mm19PE8y6oO9YWMJYCLZh3Z/gGAF/A/c
 19efrdb+ybIf8wKciexPP7Rcx8cXu78ZSs9nviNOwDoGMDyIUBIA3OhSVkAEsWbVyEWl
 n4WzqXF7eNQvXPlzNT0+LVYEPMkU0uYoFvu56u4ynpZRtRDXiJtgyX32O96u7/8YS/uN
 LZ05DuFpdvTCaNI654Dr/z/Vm9c97Pq4+nDNVCMm3GL8RPQUKlsAi1nAcQQr5/KOlnIy
 LvVA==
X-Gm-Message-State: APuU4Z9V9CO6L8eaXCGxio1Yk/1IGfkM3/rQHAg5/mNn6jdimK5TVyia
 h7vYjVOEHsquqNy/2D8T65cUHy+XQhMvPbKqo+YIUXFyhnd+RhVjj3EjH+65NA==
X-Gm-Gg: AZFdTZfE+PL6jl2O3WpsCZ1GgCPY0e8MvpR1+vVfFshCpldxRKE9erbRMS+v2BAJjk9
 4T3NVaucRrrq7UAL3r0WqjpbejDxvPk1/5j1JNVcL16hn4bXpeqgHoB+qbZFaCWMtr3gnEAFjdT
 U9DIOHf02kGx1Kx7Q1hH6S709oEmJUhkIOroiYIE0bUw4RguWeVBF3xZXojEahVSWcBEl7WuFn2
 Tv32XT7KEvFK82fZocaLokXokGRQMAj+yyI4Gwo8/bQxMT4bnNzxnOdIyoj51nrjyS48awD/gdc
 f+bH0nWXX0tttT2A2mpwwKs7Dnz/T140gW8ZTd+FDKAYatRrqenCI/RC6qTMJClKbQ24+ocfG9P
 MGJITbn9mXldpymy9MOLLIua3ne7HFt9+QI0PYhHo3fpkxgmtfktCfOmIG/UC6cCT3KSGupZq8c
 1c7JcMeffAJEQI+jLpZSAHNH0XUOHKdDPSDiezjoB9JOGQrCLJZ+ITlXFOg8uA8own7ejjJcme1
 jNequTuR3rOOpetDU2Tp4PrDKzvx8EaRWAB3gjyWTHmKoaEeHmybTAjWkiiJO/NTt5LvEUwIQIH
 rgswSdP/7dVysIhSOPPkKkn+gMtVRp43EYytKH8xxV/jvKTYJEhjqQ/xMyR0mvvEjmTtoIGN0aj
 53/882EAK
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c507 with SMTP id
 5b1f17b1804b1-4bbfb24c68cmr6763175e9.30.1796545367287; 
 Sun, 06 Dec 2026 00:22:47 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea29f8casm196085165e9.9.2026.12.06.00.22.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:22:46 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Sun,  6 Dec 2026 09:22:37 +0100
Message-ID: <20261206082237.272030-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/prosody: bump to version 13.0.8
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

see announcement https://blog.prosody.im/prosody-13.0.8-released/

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/prosody/0001-enable-syslog.patch | 2 +-
 package/prosody/0002-add-pidfile.patch   | 2 +-
 package/prosody/prosody.hash             | 4 ++--
 package/prosody/prosody.mk               | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/prosody/0001-enable-syslog.patch b/package/prosody/0001-enable-syslog.patch
index 2ef969381..c3c8cc7f4 100644
--- a/package/prosody/0001-enable-syslog.patch
+++ b/package/prosody/0001-enable-syslog.patch
@@ -11,7 +11,7 @@ diff --git a/prosody.cfg.lua.dist b/prosody.cfg.lua.dist
 index a0fc6c9e..af3cc0e4 100644
 --- a/prosody.cfg.lua.dist
 +++ b/prosody.cfg.lua.dist
-@@ -185,7 +185,7 @@ archive_expires_after = "1w" -- Remove archived messages after 1 week
+@@ -187,7 +187,7 @@ archive_expires_after = "1w" -- Remove archived messages after 1 week
  log = {
  	info = "prosody.log"; -- Change 'info' to 'debug' for verbose logging
  	error = "prosody.err";
diff --git a/package/prosody/0002-add-pidfile.patch b/package/prosody/0002-add-pidfile.patch
index 691985ad5..f325b57b8 100644
--- a/package/prosody/0002-add-pidfile.patch
+++ b/package/prosody/0002-add-pidfile.patch
@@ -11,7 +11,7 @@ diff --git a/prosody.cfg.lua.dist b/prosody.cfg.lua.dist
 index af3cc0e4..675db12f 100644
 --- a/prosody.cfg.lua.dist
 +++ b/prosody.cfg.lua.dist
-@@ -205,6 +205,9 @@ log = {
+@@ -207,6 +207,9 @@ log = {
  -- Location of directory to find certificates in (relative to main config file):
  certificates = "certs"
  
diff --git a/package/prosody/prosody.hash b/package/prosody/prosody.hash
index b7551eddc..bde166b79 100644
--- a/package/prosody/prosody.hash
+++ b/package/prosody/prosody.hash
@@ -1,7 +1,7 @@
 # Locally calculated after checking pgp signature
-# https://prosody.im/downloads/source/prosody-0.12.6.tar.gz.asc
+# https://prosody.im/downloads/source/prosody-13.0.8.tar.gz.asc
 # using key 32A9EDDE3609931EB98CEAC315907E8E7BDD6BFE
-sha256  e06db3cfa8811d0b9fa7713a3b430189f62a1f90e6a4940771b1e16ce64e8e44  prosody-0.12.6.tar.gz
+sha256  14d8da7369e38d0eef34915ff44099bb842eba4cc5b931cae782e02feb9c6226  prosody-13.0.8.tar.gz
 
 # Hash for license file:
 sha256  abf5e6a32ab542ccba5861eaaf7aed9a86b8306abfe2c329646d54e43176dc0c  COPYING
diff --git a/package/prosody/prosody.mk b/package/prosody/prosody.mk
index a01e0f997..b4ecde524 100644
--- a/package/prosody/prosody.mk
+++ b/package/prosody/prosody.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PROSODY_VERSION = 0.12.6
+PROSODY_VERSION = 13.0.8
 PROSODY_SITE = https://prosody.im/downloads/source
 PROSODY_LICENSE = MIT
 PROSODY_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
