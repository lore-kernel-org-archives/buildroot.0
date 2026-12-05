Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368AB606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 15:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TxsxiFqS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ch3xYyKo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9789811D1;
	Sat,  5 Dec 2026 15:46:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F32slIMnu7Fn; Sat,  5 Dec 2026 15:46:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10A7881153
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796485608;
	b=lrSL7AfaqoNJijYsvr3P/Xb6WeE/fOqv+l24XtF55rv3U4vJ8fxYfig1DGBpSPrpbZX8
	 PbTxIAFDnjZGz9Uv+bbeH0awXNc777AQhJt6t59NhjC3mtXjHRScBHttD8gvt9IN3zHHW
	 8DtUQCC50A3gL00BrPIrrjENkRviM3gIt7wHUmTZS/HwOeO8v6WQpUQq0j5+lc8RYSRBK
	 uL28Fch1nfYRd5DtwpGbIxbWZbSYcTGQ2eXkVM/g4xuJ8mr0R/ex3emQetQH3ACzwRP9G
	 UqNuGgwNhRcHqe1kkAt9+dY+1KpPmmhYdbMfd3EdaaPgEJujO2jQl9kfa96+ugOnddg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796485608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XJ0KujiHeGJKyHfyzEizgpZkT16I/slzwhzHgFVkdQw=;
	b=TY23+446gPD9NC3tPIFvbP2fya9p64Lsq7rBcU1ywh54eZf3fdvtcdm8vHY+SLKxkyB7
	 i6IcVS+ZxtfjxWGrC29G8XfEb2D2s4M13xdOReR8hVgdKy1NABbuYeaBUVAFDMWc65w8V
	 1ybqM1plqLdNExFXAETFju4tBou1d49MQr9g3+XSkSM/4v9pB1Ol9bjdYwY4EuI8qIoKd
	 COcUCLNR52qrRcNei/pXQiXbd8+RiAA/ASWFKNQFkqWdO5l18r5652PSVTsCtyQSf/DLI
	 P8ddXNvRVgInNy/aIbHZQGO20NIv2y6apY6t+GOGbtFhSF7KQK/kATnYWeZYIJjW8Jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ch3xYyKo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796485608;
	bh=XJ0KujiHeGJKyHfyzEizgpZkT16I/slzwhzHgFVkdQw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TxsxiFqST0U0/I/WXqRrpBqtvCiIn0dqiHCooEXjbuyUhI7btJtd5U6Oq+rXbt5Gn
	 VcB/JIU2Vm/OQ8kq9l3N3ckTjL+WFhzQ/K0AGzvkDuTIyw7Rsvbg9aPoxIlYMHUCOW
	 r8kLfHA7I76I8mLR6zlOy25bz/aSrijX1FKLaPhprE6M/t+2e9v61IdsRKrnPwKWkW
	 Cbcc6WqF6X77SPuyOt5marWQZ3hKFVoFoXybo0tso9mABMJBj2JCUaHxnyhXUX0CW+
	 ilW2ux2u/Q3IYwnEFE9gDvEfgAo7rl2Gbyq30M5sYjNHHXkZQrEiCuFc+OYoJE5Po/
	 K0QgsfdgkFgWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10A7881153;
	Sat,  5 Dec 2026 15:46:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3BE12C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 15:46:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D4D3A81153
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 15:46:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5D7OE6Orz3xp for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 15:46:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9B2681121
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ch3xYyKo
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A9B2681121
 for <buildroot@busybox.net>; Sat,  5 Dec 2026 15:46:45 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso1782807f8f.2
 for <buildroot@busybox.net>; Sat, 05 Dec 2026 07:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796485603; x=1797090403; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=chD1LfXjJ9i4USRFB3xi6Fjoth9fXNbze/yOT/ivVyE=;
 b=ch3xYyKo/AsjOwV/Lxgg7opEyH4Dh+dSa0NgYjpZSaC2tvtnfkyYRH9wmRGFuYwLsj
 wGSmDgs5WkD8aRAC428gGtA0O2keAo3sksdzSjpbORn9qvFMYMBVoEecEH+aSBQsQffe
 MdTGOvwdmutb4yZu6AqSc58pHG7w8yK/MNiV4t5Q0ba2otCa3rtNKL+eoieni287AJEq
 QoLFOYK0PYMe2MaXE8/Le0GbNipd9jjS0AeFdXBwTQGyrCnr//+sezZkCInssbjmK1vJ
 7hBYfUATdrHqbi4JlxZcUia4QvuxGgXlPT7XNX75jrd3tsmEjpQQkQ/nQwwA00Gr7VmS
 sc7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796485603; x=1797090403;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=chD1LfXjJ9i4USRFB3xi6Fjoth9fXNbze/yOT/ivVyE=;
 b=Z2cWTHRzXrBbM00v5SZkWMV0jpmh/Ss9ATOQsPQarXw58aquT54khjVo687JwHWQqw
 +jPvjCyPszQFcq+n0UQ1sOwXVQe1+h22rfH2aaeegw/nGrjcr1awjN2cpPNzLqCpFdMB
 L0yzLFokbSz+uUFJecsi5/xMQiHKehDBBNapiSI9Qa/obXee0wp/LqhQaUurFiGXhLUU
 PJdFuSJOi/LmPA1s3WpCXf3YcC/jJawslxaN8qcZTg4/4xXs7cREuFcnWz5fqv0kFbYE
 QEo3CTF0E8l7ROMW7pAFd1vZn5xfp42VmFtpeUmhFsMApOQdzynLttvFPdxf5RNrmJLq
 KHdA==
X-Gm-Message-State: AB4q+uHR7C/FVs3kS+dagHS2/+J5yPcp/dMVt965bhruWSQgZyPYQbUv
 iJEpW26zDmQGNM2iH6rjdfW9zqFkvlODRWa7k0UBaCqVDEehjmItEZahBYv+gQ==
X-Gm-Gg: AZFdTZd93h30qPMz+HGnMlu5Brj4LR7qClwxiHQr6nsj6TPAzV3ZjsP+6k9mE8qUhjF
 ohNe51zbYxpBlYPVXUpTS6wl5WKXOn4FqOjU5mnxbqptW1ejDvR8DQmxkEoiAlEzlTE5jA008Uz
 4Eo8sNEBgdb/j/LfBYMvcgrVz7d5YeQgjNJgbiLvzsKHN+ASez2RZMP4thsz+zqC5G04cIn/DnZ
 gHy8jtEIOZ0I3LGsG06lRyDArC6rOWRbQvYB76Ukr1BU0r9tRVjBGI7MlBonDpBylFzSXEC86mN
 E3JlL7VX6Y1JXZPqtmVssA7gc/6b4+OSXD6Y1a2s1uGleLFaHYOFlaMEjT11yUqr/GV+IKC7O+A
 JDyLBHtleasmzsXzByctOpAeBwFwYfNUY36ZC1ZVht2cFWHiWJEkcmuIqp5SpqXCH/vzaysDgUn
 V/FxndIhvgm/VS0ye/uzzkGqbpmEIXV3zXYBGW2RypzuIHVLiGNeJR3e3qBW1TbBTpkrcReYFQT
 rlCkpm0W2P+LeaD4DDzwKDpJD+rLvbds5U7EpIYtPN2k8ggESIkcqPgDtZz1qzXZohuTBH2M9I8
 1479kj+q+EwZeQvZxluQ6HryLruaZq4X8G0k7HiNnlBchDvLVyGVK2k6OP1ikQs1wmycbqLeuVH
 BcZLAXJMB
X-Received: by 2002:a05:6000:4310:b0:4aa:bcd2:c3ff with SMTP id
 ffacd0b85a97d-4d1ea1d5eaemr10330279f8f.31.1796485603354; 
 Sat, 05 Dec 2026 07:46:43 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c9bsm12018360f8f.3.2026.12.05.07.46.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:46:43 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Sat,  5 Dec 2026 16:46:05 +0100
Message-ID: <20261205154606.177033-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/prosody: bump to version 13.0.7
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
index b7551eddc..15b51ba9f 100644
--- a/package/prosody/prosody.hash
+++ b/package/prosody/prosody.hash
@@ -1,7 +1,7 @@
 # Locally calculated after checking pgp signature
-# https://prosody.im/downloads/source/prosody-0.12.6.tar.gz.asc
+# https://prosody.im/downloads/source/prosody-13.0.7.tar.gz.asc
 # using key 32A9EDDE3609931EB98CEAC315907E8E7BDD6BFE
-sha256  e06db3cfa8811d0b9fa7713a3b430189f62a1f90e6a4940771b1e16ce64e8e44  prosody-0.12.6.tar.gz
+sha256  f671df3c7535c7269afc89579ea26fc13d1006b40ef5df4ccb71a560197f151b  prosody-13.0.7.tar.gz
 
 # Hash for license file:
 sha256  abf5e6a32ab542ccba5861eaaf7aed9a86b8306abfe2c329646d54e43176dc0c  COPYING
diff --git a/package/prosody/prosody.mk b/package/prosody/prosody.mk
index a01e0f997..58f8f9595 100644
--- a/package/prosody/prosody.mk
+++ b/package/prosody/prosody.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PROSODY_VERSION = 0.12.6
+PROSODY_VERSION = 13.0.7
 PROSODY_SITE = https://prosody.im/downloads/source
 PROSODY_LICENSE = MIT
 PROSODY_LICENSE_FILES = COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
