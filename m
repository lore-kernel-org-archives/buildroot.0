Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72625606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 04:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=deQtBxew;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ9+QYic
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4496760600;
	Sat,  2 Jan 2027 04:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SDNpNPo0ZWU; Sat,  2 Jan 2027 04:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3E4346064F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798864518;
	b=jKkewzCx6jeZji2C9auryoGoPWhV39nS16BLK4rBkws262atHE8RL3I4YFotuvYyCKvR
	 rQzwkdEw+ohqMzw3Dr3Xt+RvrJRULzQQMzARL4rMt7hFGqShGt997LaSv3JYK3qwLuYYy
	 mAzQBd2SB1JxizZMRHNAjr20O9j5de5q94A7h1l9OkKLyO9D/bK6aMqla26L0PLkjV+Yy
	 HhX9yyRgc0ukduE/nuGhbrPsGEc1SshMENn445pmWHnuSL6HjJFsxUqNw+6voN7yW6HZ0
	 5ZFKcwLBEFQeLqAr9x4MRXLPm7MWC9PFeBxqla/OPDjIlctEVZ6Za8/rMEzoccALUIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+hgfzJ5/PT1hD365XMoMhp4ssCMqrG2LgLQ1niqMSFw=;
	b=Ygz9Kz0oavKSwj6kNhX78hm48OoEad9EvtwLYLcO+TNDDU2pLfSofNJ13tCyXjA4mrzx
	 f0kqTtU8tvD2gUC6tjKYB+jZ3TV4cvSXdfMWAe73CkSMlMNWKhAAZ2dWgGraBtLbgap54
	 nIlChpmLLvuT2pEpldPoUqOcYho0Tdbl8167DUmuMOYGCvFwIaae6ZzHLpfaubHuNCP5h
	 UG4IbMNlyAIngQn8Ob4JIj4zAhB5ccWXsTylVZ91q1LFFN/RRqVCG7D+YRUVGBoLDLVxo
	 FqYaojZuN7qcpcI5I/T0Waq9u6Z+FRGyg3An3p0MeFCy/lIiad6Rcyd09Z33A5XwX1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798864518;
	bh=+hgfzJ5/PT1hD365XMoMhp4ssCMqrG2LgLQ1niqMSFw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=deQtBxewgTRj9z7/RMkJqzZx6Xg6WKrwtCHUMWO3Gu2z4ao9zWQI2gik5EO0kjpr7
	 W6LCu9FxvFJHRCAU0gdx9zADcZeqwzfcvXDZk6seG+emy51nkW7plqArPXMab8DTDo
	 G7wlTsuOQXVoqBWmPVVsVoNiuluRaNKlyxQVuZYBqbt0Hx8lt4ExybySPLd04NtfTV
	 Pfi+bG1/aV+YN7CS8ml26Z+3Frwgxa/JHOd/hcEAv6SSBrANGTV6qyXl1Tw55NXvp2
	 emlYpJqyBixNoHsAeneUYh53NfpY5XbULBx2Ld55BQnI0aTqlpK/CMrA5MEpThXyW4
	 PuT9dsFFDXgfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E4346064F;
	Sat,  2 Jan 2027 04:35:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A2E5960
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4BF3F400B7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dNBT-hh73ZFg for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 04:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 568FD40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SJ9+QYic
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 568FD40071
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 04:35:14 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3bc45398fbdso3877713a91.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 20:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798864514; x=1799469314; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E9XbPpW+EeTCimeGE8iQxNFH71HrmLg/wD2Ork8TVsw=;
 b=SJ9+QYicR14Cz9jjHKT1IG+6Mt3YpSj1z1AVPi4FitkzZlYTVCxUQlHLe35y4YYoIl
 yWGLZnPNALgAJH4PWf9m1IrfY4lQDzNh9ualBzBS5FI2ZGMhRTYGquuDKbWv2yKbafzR
 STMnljqtEg3Wpl1yAeoZktZnUD2IoX7JU9DTZiDzFaRUH2vz82iLTs08c3LrkotYKPq9
 riH3CytjywYPioxRqHuHGLCT65Y3SqW/TvHvp3NG0frB4G7CRQqSyYBtQvOqSjeD3GPJ
 lRhlxgXXtcKudl9E4zbE+LNn8tQD4/RYHgrKYY5cDEPeg6ooB4wZ0tzBWG9YW8ib2d8q
 mm/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798864514; x=1799469314;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E9XbPpW+EeTCimeGE8iQxNFH71HrmLg/wD2Ork8TVsw=;
 b=PPe8mdIJvZERdiil7chv/9dw8h/+ASJFhU9MWek+VYlcXhoYiTgag6+U3h6mTk8o00
 AHNLWVNMkzxcR6JFPQ5L2X7Whmp1omzTyeInSFbVEKxqDIIVVAUPpymj4+KyHCtXYFJY
 eYu5C/o3H5PNPdCC08wRSC4tpQzPr+j+W+3XfDZ+l4IAUI35SP0F5iqAO4Lplw5RQdDw
 tt8f//uuGDFl94ThSFT7tW6ZATsWRsuxmlDAr18MA6B6midgbKFj0WNt85gL31hGSaKX
 h3R6SAkg+NV4KKWIu1goe/nY6UerzyOlZ1Tv1UzNbZ3MZQrH7DzTaXGu3PLNhk2hjwF9
 2o0w==
X-Gm-Message-State: AB4q+uEO0VBgmeDtRNSS5HVegx4CZKQKPF5cvTDjzSOpwC1gJPzepaY0
 WvJ4wa2mUOPv71aeLYQv/Fkb4o1vqDkq1HMbHlA1seUwYs/X9IV9OZSjm9uNjaR3rdgsag==
X-Gm-Gg: AZFdTZdJ5YlvOGjyThASX0uyZg766jOzEPiEpsg/VRD/zFNDh1UpN7+IWOHDOs5hZ2n
 F19NDrdgmlsIaoS3lIrvmi3mkBS73ZkfcZ0jXDvbGu26XkUH4YLj462a2Z+kEbWiiNm5x03k1ir
 J//rVTKyFoSLQEmPBvbH2mF33CyynBN+VbTwdwJVgZ8okxDguWr5OXvLWv1fxbsbNAmYmhjd5z5
 jbQSBGyrcoBkn8Z+5Nn+9YuKOB1LRX0ukYixgrVNvgqZSBkYuZg2aLyQQ6FWWbolWtaC2KtnKtL
 ctdMJVU45R/oh/5GmuWYmBkENHcOE6hAzgd/0hpyJ1Ezvur+xM/JC0Q2NfM5aodxlUyxF9m5U9s
 zvyyB+EIq19KC/Yod911nhm0WxLMDBA2hSeXMbLPIr9BCz0nNjDj8mV+sLhwcULeb0EYIOh+R7x
 lUZMcbu8EyGu7AtrWyzWzPy+rf3pcqOTrw7yU+fvJt0V5KQVOnDCpaC+CMFyJAUXImW7+GbOerH
 DNGr/wLE+KGlRxGE6X86X3Y5ngbWjkceIGmCXtwtmAAO46SZk/C1d9orqukCsiF0ZjcnInUKhla
 VswnG2OqCTEiO3eg7RfNpIGsdExth53ijS51BQxTnSjTKKtqN8hei2LBNtU79VGQnc8dFjAUURl
 hUs1Owb3obAN2AUk+bu4EAL+PE90G/ReVU2446uCcnwHUe9M+dRyh4tMaORF5TNFb2ujU6gzouw
 Sn0OigWtJ49dPRh0jT4hlpsw==
X-Received: by 2002:a17:90b:54ce:b0:3bc:4b52:1dc with SMTP id
 98e67ed59e1d1-3bc4b5202d5mr16315723a91.61.1798864514158; 
 Fri, 01 Jan 2027 20:35:14 -0800 (PST)
Received: from arch.localdomain
 (ec2-43-198-91-223.ap-east-1.compute.amazonaws.com. [43.198.91.223])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4a0a102a8sm8496490a12.9.2027.01.01.20.35.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 20:35:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat,  2 Jan 2027 12:35:00 +0800
Message-ID: <20270102043501.253326-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: bump to version 2.74.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the patch fixing the build with kernel headers older than
6.3, which is included in this release.

Release notes:
https://github.com/fastfetch-cli/fastfetch/releases/tag/2.74.0

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 ...g-with-kernel-headers-older-than-6.3.patch | 69 -------------------
 package/fastfetch/fastfetch.hash              |  2 +-
 package/fastfetch/fastfetch.mk                |  2 +-
 3 files changed, 2 insertions(+), 71 deletions(-)
 delete mode 100644 package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch

diff --git a/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch b/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
deleted file mode 100644
index f45fcb8277..0000000000
--- a/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-From 74b38baf3728f5fe00456095506fa1688f497749 Mon Sep 17 00:00:00 2001
-From: Jun Yan <jerrysteve1101@gmail.com>
-Date: Wed, 30 Dec 2026 14:36:38 +0800
-Subject: [PATCH] GPU (Linux): fixes building with kernel headers older than
- 6.3
-
-The #ifdef AMDGPU_FAMILY_GC_11_0_0 guard assumes that devInfo.pcie_gen
-and devInfo.pcie_num_lanes are available whenever
-AMDGPU_FAMILY_GC_11_0_0 is defined. AMDGPU_FAMILY_GC_11_0_0 was added
-in Linux 5.19 (5eca8379c73d), while pcie_gen and pcie_num_lanes were
-only added in Linux 6.3 (e3e84b0a03a3); in between they were named
-_pad and _pad1.
-
-Building against kernel headers older than 6.3 therefore fails with:
-
-  error: 'struct drm_amdgpu_info_device' has no member named 'pcie_gen'
-  error: 'struct drm_amdgpu_info_device' has no member named 'pcie_num_lanes'
-
-Detect the pcie_gen member at configure time with
-CHECK_STRUCT_HAS_MEMBER() and use FF_HAVE_DRM_AMDGPU_PCIE_GEN to select
-the right fields.
-
-Upstream: https://github.com/fastfetch-cli/fastfetch/commit/00510185cd7e938b38bf6a0bbf4337fbfe7ec0c5
-Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
----
- CMakeLists.txt              | 13 +++++++++++++
- src/detection/gpu/gpu_drm.c |  2 +-
- 2 files changed, 14 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f91b77660..8eafda91c 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -2052,6 +2052,19 @@ ff_lib_enable(DRM
-     "libdrm"
-     "Libdrm"
- )
-+
-+include(CheckStructHasMember)
-+if(DRM_FOUND)
-+    set(CMAKE_REQUIRED_INCLUDES ${DRM_INCLUDE_DIRS})
-+    CHECK_STRUCT_HAS_MEMBER("struct drm_amdgpu_info_device" pcie_gen "amdgpu_drm.h" HAVE_DRM_AMDGPU_PCIE_GEN LANGUAGE C)
-+else()
-+    CHECK_STRUCT_HAS_MEMBER("struct drm_amdgpu_info_device" pcie_gen "drm/amdgpu_drm.h" HAVE_DRM_AMDGPU_PCIE_GEN LANGUAGE C)
-+endif()
-+unset(CMAKE_REQUIRED_INCLUDES)
-+if(HAVE_DRM_AMDGPU_PCIE_GEN)
-+    target_compile_definitions(libfastfetch PUBLIC FF_HAVE_DRM_AMDGPU_PCIE_GEN=1)
-+endif()
-+
- ff_lib_enable(VADRM
-     "libva-drm"
-     "Libva-drm"
-diff --git a/src/detection/gpu/gpu_drm.c b/src/detection/gpu/gpu_drm.c
-index cb55b1188..f74862005 100644
---- a/src/detection/gpu/gpu_drm.c
-+++ b/src/detection/gpu/gpu_drm.c
-@@ -115,7 +115,7 @@ const char* ffDrmDetectAmdgpu(const FFGPUOptions* options, FFGPUResult* gpu, con
-         gpu->index = FF_GPU_INDEX_UNSET;
-         gpu->type = devInfo.ids_flags & AMDGPU_IDS_FLAGS_FUSION ? FF_GPU_TYPE_INTEGRATED : FF_GPU_TYPE_DISCRETE;
-         // Was `_pad`. Introduced in commit https://github.com/sailfishos-mirror/drm/commit/22b698a5990292bce0eeb2782754d1eba3fe7a2e
--        #ifdef AMDGPU_FAMILY_GC_11_0_0
-+        #ifdef FF_HAVE_DRM_AMDGPU_PCIE_GEN
-         gpu->psMax.gen = (uint16_t) devInfo.pcie_gen;
-         gpu->psMax.lanes = (uint16_t) devInfo.pcie_num_lanes;
-         #else
--- 
-2.34.1
-
diff --git a/package/fastfetch/fastfetch.hash b/package/fastfetch/fastfetch.hash
index 76e2d79910..6a6c8cf361 100644
--- a/package/fastfetch/fastfetch.hash
+++ b/package/fastfetch/fastfetch.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  56c00419319b5d5ea33c927da7977c08fcbf52e4a330d83cbd146d653482d71e  fastfetch-2.73.1.tar.gz
+sha256  a76d0c15d394115c313d00bc42a3ff4bb30dd3a8752230e348fd8b276c4263a0  fastfetch-2.74.0.tar.gz
 sha256  f30fab2451411172d78522346e91eae63ef1ea11c3487bc9acd0a68acd8c9571  LICENSE
diff --git a/package/fastfetch/fastfetch.mk b/package/fastfetch/fastfetch.mk
index 754a01ca1d..9c4875ca40 100644
--- a/package/fastfetch/fastfetch.mk
+++ b/package/fastfetch/fastfetch.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FASTFETCH_VERSION = 2.73.1
+FASTFETCH_VERSION = 2.74.0
 FASTFETCH_SITE = $(call github,fastfetch-cli,fastfetch,$(FASTFETCH_VERSION))
 FASTFETCH_LICENSE = MIT
 FASTFETCH_LICENSE_FILES = LICENSE
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
