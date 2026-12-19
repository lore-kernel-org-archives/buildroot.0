Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CD8606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 09:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UhIHnLeK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwk+SYyI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C30C582154;
	Sat, 19 Dec 2026 09:15:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cp68tPbsGDOO; Sat, 19 Dec 2026 09:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 113DA820D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797671720;
	b=QK73mXRWsqtAV47G7maR0o0rdoYSVppPYorElFuAkBA3fwaLCAASQtRZfg+3E4IVJsK2
	 L5aiStu6w8IAEThH3lDZkMIwFpN2S2szsrHtqQP0rrcNzcf7pvVMNYuPrg5Z4HVTLLqrR
	 aAz707GPFBxDLSe6Wz/V5vhovCXsKU+VDMzzUe0h7IS9z5mJA87y5hJ6+PvVwqtNP3i/b
	 jd31hUr/25lR72ZVz6CHM8dyo+UmW1Y+PT08vSNXdnO62qVAqUYy/zjfAGZ8Cu233PQar
	 8TM6dwInvz6mLNtiQyyquKKUWzblueiDzB/FVwATBvk450aBWWSpRzOfeX/P71EmHZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797671720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WjsPRDvIM8cx7peiI0A9rO8VtQnW63vilMsRYfmBEEw=;
	b=ji7a4z2myasAFOCnF9Fp0Fgu7HX2yWmuLeyKNro44ezgQiA7WvoyRqLS8Q3dzRVTapHZ
	 oOB7uEgKcFdnm1Y0uclpn1Tot+sbxbL6KnBTA2+VEs5DHX39NOOYn0QqyTbOO5+HyGYj5
	 Vfzebbtfc6xggqHpI/CmugV7j2Lbdcs0YdMto7nm0Mrcc8/4VPqUQnLCPikzBhbYFSSnL
	 zovJGd1TxB+9VfGsNi3svUz5U2EGXUAhDretpDFVKMl5mpL6fxxa8YDpphtaGBebxA7jT
	 B/KzrAIjb0NOenS52QA5t7LgqodqFfrSgdWQXAJwKWgm4YWQIe/Edwkk6TIDCisPwBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwk+SYyI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797671720;
	bh=WjsPRDvIM8cx7peiI0A9rO8VtQnW63vilMsRYfmBEEw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UhIHnLeKgvL9ORL3AS2MWRO++zq5Vs2hvn8452hODO7GtUS55+Kos8oZEjLHz5VXV
	 GtL7Lk5WI+Ic0M7jP9oS6a6faGShIobeDmV5lBhcMW9dmxaOaYH5mw11Ksu20ZsrYP
	 vjfNO9Ea2nEPIvpklyO69Twpit+nbCyoHY4+hDymntfIJU2r0YCpgkteMANo2jum1A
	 sfb+9srqGknffUlbeX/yWmAXtcf5zwFesRuhzYDKf75qt9ZhdVusetnLgG18yES2WN
	 jYotCs6l710BKb454NN2kI8bKEH99Cm4Fdej9AF24+9bRD+iadP9XOt8MGxCWkdcFc
	 3tGFJAN+Vy6vQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 113DA820D6;
	Sat, 19 Dec 2026 09:15:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 996F6E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:15:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7461C820D6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 09:15:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IK3LzB_vDku7 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 09:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 827CA80DCC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Fwk+SYyI
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 827CA80DCC
 for <buildroot@busybox.net>; Sat, 19 Dec 2026 09:15:17 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so1900531f8f.0
 for <buildroot@busybox.net>; Sat, 19 Dec 2026 01:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797671715; x=1798276515; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=N9Q0lVYETQsLvQwqDTKWtOWFXEMDCfhSMhJRJi6GHtQ=;
 b=Fwk+SYyIbWJjz63A5XQtawzu/0p90nygVAObrf4SUozj2c/lPLjH2jCWs7fuFE9cAR
 DxbC/4t2raKd7KcLq/XuVvStpO+3tLScaAwntMHBbz48R/qNKNKdwSwQVCdS08/4EzcV
 tSjpmZNMs2mWuKG/AdQZdJO6lRVSSMEmsop+vxnBfIh9O/fV/tCOCPtH8AxkP3URIRr1
 pyjZIeqhPABcwDtVN5H11anIso27q/JZVleTrzpbywL3ssqg1aUr8UBDuhTrZDIeDFGz
 43JdAWUmykrQifNhwI1WTWTWreUQF8qHuS0mM4b258cF7rtKRY7vVfEwiYx93rcMukiS
 /EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797671715; x=1798276515;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N9Q0lVYETQsLvQwqDTKWtOWFXEMDCfhSMhJRJi6GHtQ=;
 b=N5xp/6wvWp/7RObhat+MFAm5ZcOMqquuqlIKusQdCYMmy77cN/yMCs5ai7Im9yF/Nx
 7vsVlxGdNvkKgmrLZUtSmC7U3RB1UyuBZ5VRzUgw86zf5rUf+jMVVQaKZhTlP/BcCeaN
 Hek5PKjAcQc8n/wOdAcC24SCekS+Yc4RcoySUEd83jfi07Hi3qscmQ5cVldqG7rGcxnO
 +FFDV7FCWnvjjpsAYlZTBqfrlysONuQ9S702yVZlZhxxEswAOgY2a0A5IlDIS2cmGk1G
 EoxxM0r3zd16u34csDol8lYS3+I9nde89D4ZR6CaXvvyXFHwA8enbDRa3xtuIpJpeQXS
 Jh+A==
X-Gm-Message-State: AB4q+uEtXWXl+7RcnMAqkx37AsKHBBnGu/Xqrbd/GBEDdGyRXv5ZKiBZ
 EM3sP+vv2bVUoSXwkfvAHMeonOxLz9uTs3vaA1KNVIzp3Jra8Nm7kDNAqqrPcQ==
X-Gm-Gg: AZFdTZdVtvLipuNFBHIDNkQJNaq9yA2wPrQzFkyMh5mGXo0lYxLehSvYknYo4OSZ9C6
 1huFYTEKtTcIHQynNle+NWp+B60KIPjIdT/rfHm7IxalYlRkBFVGX1wcCENQ343Q2Nol5iOJf7J
 57QTDnAq36Cs9VgO+InmtenhfEqltiYBnkVHYMpxjV2PIYwRoGp+kbVVqN9tAeG7RrKs7iUNBQd
 RFFX/9UB5A6WFS0FWKzHbbfhAJr5YqkdWhsxczPt8m4SOmOIg0TlarZGkpOhDjYAH114LM4TLOf
 hvLre0vK6tEXAOiyEdpGFytAizPBLImoY8dr5wVybJFCKhAKS+FY/6s/p1j2onvAys0IqmTogZd
 VRoILNQoN5klAQ8yxnDBxTJ5X3ilWhoR0LfBMR/Z07JN50tCJpusuw3PiFF65kVpC2ZvroC+xgB
 B5bPUKG5OQx7tD9TjTP34CTHhrYN+gvJ/Yo5+NoVjzeNYsWkoQ/KnQI04Vph2zkptDHcGmu3+pL
 O3I8yPDdQx8Z8si9DP/52DygHcXPqvyFvIvb2ibP6Gt75J9R4frv0iE5+O8lHFaGQ4fGSjztvA4
 iom15du2tBhZu8BYOSmanjugRqvNcMTBZfvZ/VLoQSrB2qqUfklwXe6cCtKamL5mvLw+PmUnO8t
 nFLCsry0x4I9mNPF9EBXGmA7BRKAXLQ==
X-Received: by 2002:a05:6000:1867:b0:4eb:e388:6498 with SMTP id
 ffacd0b85a97d-4eef68eeceemr1533406f8f.36.1797671715112; 
 Sat, 19 Dec 2026 01:15:15 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedaad6e5asm3294016f8f.0.2026.12.19.01.15.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:15:14 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Sat, 19 Dec 2026 10:14:42 +0100
Message-ID: <20261219091443.168473-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/ficl: bump to version 3.071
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
 package/ficl/0001-makefile.linux-pass-LDFLAGS.patch | 8 +++++---
 package/ficl/ficl.hash                              | 2 +-
 package/ficl/ficl.mk                                | 4 ++--
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/package/ficl/0001-makefile.linux-pass-LDFLAGS.patch b/package/ficl/0001-makefile.linux-pass-LDFLAGS.patch
index 1ac86466d..0a2b7dd99 100644
--- a/package/ficl/0001-makefile.linux-pass-LDFLAGS.patch
+++ b/package/ficl/0001-makefile.linux-pass-LDFLAGS.patch
@@ -19,6 +19,8 @@ Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
 Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
 [francois: upgrade to 3.065]
 Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
+[francois: upgrade to 3.071]
+Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
 ---
  makefile.linux | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)
@@ -27,15 +29,15 @@ diff --git a/makefile.linux b/makefile.linux
 index 1e467ea..fad7059 100755
 --- a/makefile.linux
 +++ b/makefile.linux
-@@ -26,7 +26,7 @@ libficl.a: $(OBJECTS)
+@@ -38,7 +38,7 @@ libficl.a: $(OBJECTS)
  
  # === Console Test executable ===
  ficl: $(FICL_TEST_OBJ) ficl.h sysdep.h libficl.a
 -	$(CC) $(FICL_TEST_OBJ) -o ficl -L. -lficl -lm
 +	$(CC) $(LDFLAGS) $(FICL_TEST_OBJ) -o ficl -L. -lficl -lm
  
- # === Compile rules ===
- .SUFFIXES: .cxx .cc .c .o
+ ficl32test: $(F32TEST) libficl32test.a
+ 	$(CC) $(F32TEST) -o ficl32test -L. -lficl32test -lm
 -- 
 2.35.1
 
diff --git a/package/ficl/ficl.hash b/package/ficl/ficl.hash
index 6023708ff..c8ff72da6 100644
--- a/package/ficl/ficl.hash
+++ b/package/ficl/ficl.hash
@@ -1,3 +1,3 @@
 # Locally computed:
-sha256  09a4649a68a075999c2bc26129cf233c4d672335a9c68b98ffcbf1bc8962e5e1  ficl3065.tar.gz
+sha256  d66000edc9613612207baa75b3b860f5367d9b18ffcd69b15cadda9aa5fd0680  ficl3071.tar.gz
 sha256  b7a894f23d7d7302852405b3d1b6fd88e76b4c116a68f046d4547c073c75d3ea  LICENSE
diff --git a/package/ficl/ficl.mk b/package/ficl/ficl.mk
index 1ab1bb6a3..2179a7d92 100644
--- a/package/ficl/ficl.mk
+++ b/package/ficl/ficl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FICL_VERSION = 3.065
+FICL_VERSION = 3.071
 FICL_TAG = ficl$(subst .,,$(FICL_VERSION))
 FICL_SOURCE = $(FICL_TAG).tar.gz
 FICL_SITE = $(call github,jwsadler58,ficl,$(FICL_TAG))
@@ -17,7 +17,7 @@ FICL_DEPENDENCIES = host-python3
 define FICL_BUILD_CMDS
 	# workaround for static_assert on uclibc-ng < 1.0.42
 	$(MAKE) -C $(@D) -f makefile.linux $(TARGET_CONFIGURE_OPTS) \
-		CFLAGS="$(TARGET_CFLAGS) -std=c11 -Dlinux -D_POSIX_C_SOURCE=200809L -Dstatic_assert=_Static_assert -I. " CPPFLAGS="" ficl
+		CFLAGS="$(TARGET_CFLAGS) -std=c11 -D_POSIX_C_SOURCE=200809L -Dstatic_assert=_Static_assert -I. " CPPFLAGS="" ficl
 endef
 
 define FICL_INSTALL_STAGING_CMDS
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
