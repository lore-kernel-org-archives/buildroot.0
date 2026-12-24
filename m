Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FE7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n8u3R2BN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dE9Ook7W
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D3A740D46;
	Thu, 24 Dec 2026 09:05:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gGuACZ3cNZkZ; Thu, 24 Dec 2026 09:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A0B8940C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103122;
	b=SzhX4wU/T0sB/UBh9UGAoK1lG5VUSA0DSW5JvXof7E7ty+7vfvDCs7x4CWZ1KzALisW6
	 SXeuv0f7xy9eP6orRXKsDfgA0pMieNDNpdsLxHz80FMXUvYsonpYnYpq1ak3mU3S9m1to
	 weCkGQkBPnQ/Xs5Q+QPabunDLFhRIEEQ9IXIeA/MIMABgVVTMG9DCY1Drsw48kg51IZNp
	 /bcgiWdz+82J7EcZvjXol8OHbssEkC848K7iMGQJPG1qvLER4QTzGGMzIFqZ7VuB8xIW4
	 EQU5SojXolhCiLocZTAWt8FmMAk1WeqXgEBYkEQ+AdQnfmmJ8eKAX+M2NrewrJSP23Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S8xIc9qYosAs3YoqNCUMgWvoL+wgy9aBKV5xrab7RUg=;
	b=FIQdsCOhrgR5SCdAuurwb48Ud3RHnJYmlmUZKdXm5zanHbbmeW35TIJ+WNwwqZGCmSKn
	 PJ4Fvf/O3322fJl8qXE4ykXbxAFomTHi0MvVonQvWJqLA6yRQlnOmxJKG34Qu8Y+TureI
	 6gNRZPA9C7OH9rhCcOiUmBshJDxdkDWsMlPUTLOnr4iqbuGgbeatLgxo8OIAg0IAuqKHS
	 OxCGxjUwJxaupjtjs58feO0IcNqkqrRt2GbxvKAPfnRNi+fwORVxGjlsxdJDx2zLy9rCs
	 tbWVqyai0RWdZu3jEX+/cgpy7QpCJ+WeDBtbvSKuwbVXIJNII5zzGqZe4mPSLbDO04A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798103122;
	bh=S8xIc9qYosAs3YoqNCUMgWvoL+wgy9aBKV5xrab7RUg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n8u3R2BNhYTq6mQeS7x9ze4wRfPjcPWaZGn5PaBC5RNMw62AtwAUIojN8AvM5SxYU
	 SYDZdp6I7i8xvktN8oFsfjO5J9IJ8kAcToO4QJG6gn3/jxh0PV0KFs8vNjT5aV/EiU
	 g5Hf5wT4Vd6a9vb4lnKVCTxvsnjm8m29vuiDM6T5lz4mUw4gwmExrC+GETbIDSRTzp
	 EyXlgrcUDEsBFz0alyA8dS6CSchocOdvNMIYv2Ah89wL7vBSJ/+LcUchH3DMpBTJNQ
	 0IypgY2T8imDTKE5CQq3WXZp4+5/cTHXtOzR1N3lQSyq6vShVNT7IbIjyexNWrclrn
	 xQu4Wqrrnj81w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0B8940C84;
	Thu, 24 Dec 2026 09:05:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B80DD330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:05:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9E2D7400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:05:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N5GYfnZSK9E1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:05:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9CFD14008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=dE9Ook7W
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9CFD14008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:05:19 +0000 (UTC)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b9b78c0fffso1599520a91.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 01:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798103118; x=1798707918; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=buHn2g3Sm7RryjKI+DtDTDVIoVLr9Y5tSxc4/zQ4XMw=;
 b=dE9Ook7Wd1nZR+ZGRPhv8LvTSu+Z2naIHHJ7bMVq3lsdJB+XAv9mqBTWeXm01C7Kqh
 4PIlku02yGW/I0zn2Ehzo+xxWFYhVc6/tUXaMHiVLD75TH8vJNGfadQp56SYiosNVWhf
 lwnYm9UCiPacuHLWgZcMlPOIbZFMnRxbVdD2zDD9xd1e9m0KNPg9KgpSfQADaBULGHUv
 NUgSHZnDo68m428m0GDhQO8FF6CKo4c1j4y5RJhQXOFqzt9Fp/b9lmDeok1IX5kLO4Ls
 zA4c+ZtO0i7oBUSqQVtcv7NDzp6G/J39Oy1nWre1Y/BLPsoQxUuxHWfp/A2DoSjQ01kW
 JqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798103118; x=1798707918;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=buHn2g3Sm7RryjKI+DtDTDVIoVLr9Y5tSxc4/zQ4XMw=;
 b=GBi/awtnzx6jxoG1VnEFBhiNuCqihNic3lNx9sd5Eq2lQ0f0RyogTJT7MQhiCRWile
 Y1bzkgs+R1Btpdujv7hmi8+rhHVxdY7Cxwn6T81ebIv7NPuTO5eMdihH3pTeBhjrcWcu
 RSvfnbfY8y0IhE8Us8+uh6YpAm46Un+Gly06sS61cQbFi4qn4yT6QEUWFyp/nG0doOuq
 zHOSu6qXxoGQSKcRLDTKxMVKjZlpC6ZHj2QcImbaA7geIEAR2UuIB0teaY5t+axRlqwC
 Ss2uHVR/4yYEPqa2Xk7lLFh5xaJV/piU8K+deTR6EkBiJUz+vOO9aQoqvajTbigPTk4/
 Vkpg==
X-Gm-Message-State: AB4q+uGOyCVEeHRXrsb3Op9/AISBm9zXUFmJrOz7wHolVcQIfb2pX/3B
 Fx2EB1fvqwTllC0UOFJtgwX88LXCCtYiyME4Hv68fVm8vF3Hma0h19gHpDh+5Odt8DNsKA==
X-Gm-Gg: AZFdTZc/8se9n+9ScEbq+eE7D6P0aLiVR+o1Lq57KBI6euVwUK5AJuQLw/IBnXPhUbj
 FdmGN7iVDnf5LV3aYYjUTKnGwAMXJahSqP5Y+eIhMFIxq8O1PCBUj5fl5qsOGMOKiS4Up9Ft7Ew
 ZVUgds9PGTEVpFY2Ffkqxh14PmT9jS2EeI7A0kGpWV5kNhYNSTSr/0MPdYTQhY8iIqOCYpa2bYk
 mDNuhOJZOZ5Nh9ZaDfusHhN8GZPgfdyiTF0/RYp3YpgTVmJ81wV4bJQMbX+JyPbcb+lXl4GWlMD
 o05AE1j6XYaa6R+yrNa8Pe59CPh8T+zA53pyT2kXT/EVTx8FxFE61qv1jNh/PUdY2PjCXXvzyfC
 4WmmyMKhqSJ03ZnjhdCoWBJOtdpawYstlJreRfgWEJPjE3YdW5qHmlcDwMUo3eMb9hG+1eKM6m6
 f/cZCGkSvDI7jrrLuQUBzZq/9qxHjJouJOEESpZeHr9Zq4ViZQFCz9r3IOdWB3BamYwFG9UlvLC
 k7IK2RAuOiQKN1zIjV7TOBirwx/w6g4Am4FQcDP/BHnjyHCO5gT9nhFxShQpn4yV+tJ5Qa0Fuux
 j+zz2YEOWEmgO2Q2GzYYhGKMG6MLF7etDR5eR7moOTnC3JHH0MLoB8Q8lDvVSpn3LjzlQCFCNO+
 SerfLZA7/HA6+2crdjf38lO/UdvAg9inShhfZ1bRaD+dSol1tSGs6r/83LN1vKpLDOrz9q/Plyr
 fhLeGWdS3t1PzJqmsA
X-Received: by 2002:a17:90a:c49:b0:3bb:c019:dcd2 with SMTP id
 98e67ed59e1d1-3bbc019e152mr5364897a91.22.1798103118207; 
 Thu, 24 Dec 2026 01:05:18 -0800 (PST)
Received: from arch.localdomain
 (ec2-54-46-69-13.ap-east-1.compute.amazonaws.com. [54.46.69.13])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm17428824a91.2.2026.12.24.01.05.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:05:17 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 24 Dec 2026 17:05:12 +0800
Message-ID: <20261224090512.202862-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: bump to version 2.73.1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nouveau kernel headers fix that was carried as a local patch is
included upstream since 2.73.0, so drop it.

Release notes:
https://github.com/fastfetch-cli/fastfetch/releases/tag/2.73.0
https://github.com/fastfetch-cli/fastfetch/releases/tag/2.73.1

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../0001-gpu-drm-guard-nouveau-code.patch     | 50 -------------------
 package/fastfetch/fastfetch.hash              |  2 +-
 package/fastfetch/fastfetch.mk                |  2 +-
 3 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch

diff --git a/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch b/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch
deleted file mode 100644
index f60904fe19..0000000000
--- a/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 2f14d371d9a6ec267da3bb0fdebb092c6713be65 Mon Sep 17 00:00:00 2001
-From: yjun <1917302220@qq.com>
-Date: Sat, 12 Dec 2026 22:03:38 +0800
-Subject: [PATCH] GPU: guards nouveau code with #ifdef NOUVEAU_GETPARAM_FB_SIZE
-
-struct drm_nouveau_getparam and the NOUVEAU_GETPARAM_* enum values were
-only added to the uapi <drm/nouveau_drm.h> in Linux 6.6, with commit
-7a5d5f9c0587 ("drm/nouveau: fixup the uapi header file.").
-
-Building against older kernel headers therefore fails with:
-
-  src/detection/gpu/gpu_drm.c:348:12: error: variable 'getparam' has initializer but incomplete type
-  src/detection/gpu/gpu_drm.c:350:22: error: 'NOUVEAU_GETPARAM_FB_SIZE' undeclared (first use in this function)
-
-gpu_drm.c only checks __has_include(<drm/drm.h>), which is true for
-these older headers as well, so guard the nouveau specific code with
-`#ifdef NOUVEAU_GETPARAM_FB_SIZE`.
-
-Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
-Co-authored-by: Claude Code <noreply@anthropic.com>
-Upstream: https://github.com/fastfetch-cli/fastfetch/commit/2f14d371d9a6ec267da3bb0fdebb092c6713be65
----
- src/detection/gpu/gpu_drm.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/src/detection/gpu/gpu_drm.c b/src/detection/gpu/gpu_drm.c
-index 15d31a3..94e819b 100644
---- a/src/detection/gpu/gpu_drm.c
-+++ b/src/detection/gpu/gpu_drm.c
-@@ -345,6 +345,7 @@ const char* ffDrmDetectAsahi(FFGPUResult* gpu, int fd) {
-     #endif
- 
- const char* ffDrmDetectNouveau(FFGPUResult* gpu, int fd) {
-+    #ifdef NOUVEAU_GETPARAM_FB_SIZE
-     struct drm_nouveau_getparam getparam = {};
- 
-     getparam.param = NOUVEAU_GETPARAM_FB_SIZE;
-@@ -363,6 +364,10 @@ const char* ffDrmDetectNouveau(FFGPUResult* gpu, int fd) {
-     }
- 
-     return nullptr;
-+    #else
-+    FF_UNUSED(gpu, fd)
-+    return "nouveau detection requires Linux 6.6 or newer kernel headers";
-+    #endif
- }
- 
- #endif // FF_HAVE_DRM
--- 
-2.43.0
diff --git a/package/fastfetch/fastfetch.hash b/package/fastfetch/fastfetch.hash
index 900c8d271d..76e2d79910 100644
--- a/package/fastfetch/fastfetch.hash
+++ b/package/fastfetch/fastfetch.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  7d5964e7e91a2bc04725cf8fb7f4b0481d528e797dbf2ef60a095cc1b82123e7  fastfetch-2.72.0.tar.gz
+sha256  56c00419319b5d5ea33c927da7977c08fcbf52e4a330d83cbd146d653482d71e  fastfetch-2.73.1.tar.gz
 sha256  f30fab2451411172d78522346e91eae63ef1ea11c3487bc9acd0a68acd8c9571  LICENSE
diff --git a/package/fastfetch/fastfetch.mk b/package/fastfetch/fastfetch.mk
index ce1f8d5e36..754a01ca1d 100644
--- a/package/fastfetch/fastfetch.mk
+++ b/package/fastfetch/fastfetch.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FASTFETCH_VERSION = 2.72.0
+FASTFETCH_VERSION = 2.73.1
 FASTFETCH_SITE = $(call github,fastfetch-cli,fastfetch,$(FASTFETCH_VERSION))
 FASTFETCH_LICENSE = MIT
 FASTFETCH_LICENSE_FILES = LICENSE
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
