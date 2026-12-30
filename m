Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6742606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 06:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mgbu+gFE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JegklMt1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 964E3807DC;
	Wed, 30 Dec 2026 06:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJBW-ffCOiix; Wed, 30 Dec 2026 06:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 979F68082C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798613933;
	b=qqF1UIR3gDYXEGIxNMhISKolzTOT1e+vW8C3KFa905Tix4WVgFdZGsYnJvvkS4ZZt4AJ
	 3L/X+J6C3QQL7S7cVpuMyVENn8FAOFxzK7T9XSjxYjBDZDv4PSDmsjpmfJAWHaJtv1zyX
	 1HZ6TyXDAxtQ8/aXaLA1dmvtwmQleGAPenr3IT0N3JU2Ye9RaL54SAgOGivxkKERGFqAi
	 AHcB3ezoD4VsKAyqSrWTAaas0Jlx/Faqq7iCoHd/eaboClsLEwLWr4jKIgsF17IVr3xkv
	 YinXrw4yVqBkzCwtvrQO9Sb7DK3w8iigGzGYyFa8dpdGb8jYCIhSQNaeRkI8ee536Cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798613933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZlNtq6+TI3P6mjA+6rN+0YGiF9oIOfdPBEK8/vSMqCE=;
	b=aIm1I35a/67OC9bLYfaFo3SotLs6RLwWldj7gAvOdG/m8zy6vFE4ihcQfD4vA/EsCC+1
	 +xZn0QxOpUy6kkx6Zmj0KEIDBBFzHe9aedrTA+xAuHcrxmfak96+f+rBh6Waq3K9YbKLq
	 fJgnyUQin8Irs0xRyg7z/4DtrVsv181VutsEBTqPePQVUZDlmCmCGtZfXq7rkqJZb0Ui1
	 oi799/KC19JHxlP9Bb+RcpYNOhOJUWtJ8Q1CH6sR/KYfCs4L9Rk0M6YAC9bZOs6rueOE/
	 HN+DjAX/Jg+QQT5FNW+Q1QdX9MeqMLk6G/llWKUTSRAC4K2w4CVvcxJsICrTYC2V69g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JegklMt1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798613933;
	bh=ZlNtq6+TI3P6mjA+6rN+0YGiF9oIOfdPBEK8/vSMqCE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Mgbu+gFEG1qaSXTQwyq/0JnxWAOfoGxgD9hJQuqguZ8+hj76t0wqecnRGoS8/tMbt
	 9GWLKl0C0ya4EybqC5GhOyP+U/LYRFPnPn6zmoBrXhgn7CBapNaArrUbJfSA0tdIW4
	 rbs0W+y0bIdSuSvpJH4sUKw6OCz+/SoV4vcKe4gRzqUYhJmFCNSCqLBZEd1gNLQN/8
	 1nLjpRwWbWNyP1fp+LThSIwRORvRhYJriNKdO6cNjIIwhWmXm0Npvk2rogCbrwiCcm
	 P1NQAbk8j1/0V1XrXffFG+U6nVCRomMiPR9lktRUIunBcaFwqSMtL7A20LMceBSOLL
	 VjFkfvqVI843g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 979F68082C;
	Wed, 30 Dec 2026 06:58:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 610D7D32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 06:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 528078082C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 06:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzgQwqDKPcGz for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 06:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 66710807DC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JegklMt1
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [IPv6:2607:f8b0:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 66710807DC
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 06:58:50 +0000 (UTC)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so2991969b3a.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613930; x=1799218730; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+hAEcvipEooaB9arTyx7L5lm1gfTaBlKfbDDChbCMIU=;
 b=JegklMt1SpxYZolhqV7GoVUECge2oTOzBwn2XBv4MNzCJ0NARofYYzrvmeoHdEMNe0
 ECVt4hhj2dZjwRAZ4AnrUhHCB6gNtLBsSplxknMJJoeDXsve2eWm87gwNRaAIpbcolR4
 4OnnBgOEmpF9tdwpA9/XDJb76Wk417IxtI5IsSrKbBDNVwVflkMapULMCEv3bq5dXTE8
 RkGVGlZlWbDVMACU6aZ8RIq/8DvkgQ88/R7wFXzUBZ08Y3YwauOKJILtuIBNpJXFHMza
 uL86XVXMlgcBncks0gtrrCqbmGehM8MeXNA3aThFIqa9ZSqJWju6RseEZZmIxZkAuv0T
 z4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613930; x=1799218730;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+hAEcvipEooaB9arTyx7L5lm1gfTaBlKfbDDChbCMIU=;
 b=dKu3dkPPzzNwgBYubiT+pW2nQFzX5qyOzBj15TSKNUKJ2uyxHWhdwyvpkIllyMa6oi
 2C4RMri1CB6sF3b8eJQ/P2YSf4slG3EFc2HNO4/DTfItWsrCS3OmXj3LsAEKDyrb8yxS
 R0S2XjqWv9nMJsxvmzBnroMD3ESpA2c8vbhKp/WCsyCZs2BsT/cXdSS+PwpiL0o2+6k3
 PvmRXfinr900hmY2CuMlJhs3s1IRUWcbxxGAXGThdvME3OJ3iUYYQPFoVWjpZzV9M9LA
 aoH7eUnmIi8fQlSyQH7pQijsH3j0lASK7phkmiqBhmNMgbny1dd95KA3MbAGWlgfPAyC
 Nyjg==
X-Gm-Message-State: AB4q+uGZARDrg+/8wedJW6OlR828JIgEl0ExRMO5OVseGWSnbSW/I4xG
 yrFKPzi5cT9HF/YWqL8tZoDIymtqge4A/8+sG8cLkvvLiM2KCfm5dyAFOKwmISYxgL9cKg==
X-Gm-Gg: AZFdTZe9kMHb1QIq5HAyyX0II7vxL3oXl47JUlnyzthggljzlJsHtXTNbaD8/ayR1qX
 BMlKjcz1BzHARIdrCG3/d6bJkovbn2GhmuG8AEuIzqkOnFG/rbbEuePUOeQtNnrvTu6WfZzXFxD
 hq7du9NnXTz6O6BB10IdYxTsyZOzSxz2dejnZtCa8mFkDsgqoeOquBV+//MC3CK6Z/Qwe+lGYm2
 zPNwmSigiKVKoCB/A/yTjnODoVeoME7vaHszsfWvfAF7FbeqnctfY732XJFvkZEwW9LlP+Ba3Bc
 Ll9r7O1KjRiVE3zwTv6FXlatlb2Mur5U+8X2UutrVf91GF+b/2cApWXP3UzxGQBhaKlJS3vmb1U
 HeReDVU4pG62N6icboYSuniLIbniWZ/9IBMx8swsVxKAOIi+aoQmS3+EoasNdmTs84KLD03iqM5
 FAneE4ItPavddxuZVA9NzMu0lBJnrgraXu6PCX6vUr2mLWNWd8H8IBhOFSgx4wlOsi9GOWYG8zE
 WWTxbBLGAJWQOLLZYbpZUMGdbozjGpgMSohhfLZjvfICvxCbQ9pTmwpbcseAs/27kD1iTzYVzNs
 MuN8Ab/ENCb7gTAF1gpaJaj3eftg9Ce3j1YQWGJ4JyDRtt0BLfFxt8Hg9IRR2RjNt8qcFrIk7QJ
 QfS7IBxDSy+vDeYgp5IINUw==
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id
 98e67ed59e1d1-3bbbb8dabd3mr21073754a91.48.1798613929938; 
 Tue, 29 Dec 2026 22:58:49 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcad1da1bfsm5023567a91.3.2026.12.29.22.58.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:58:49 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 30 Dec 2026 14:58:32 +0800
Message-ID: <20261230065836.1651198-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: fix build with kernel
 headers older than 6.3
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

fastfetch uses the pcie_gen and pcie_num_lanes members of struct
drm_amdgpu_info_device whenever AMDGPU_FAMILY_GC_11_0_0 is defined,
but those members only exist since Linux 6.3 while the family macro
exists since Linux 5.19. This causes a build failure with e.g. the 6.1
kernel headers:

  src/detection/gpu/gpu_drm.c:119:44: error: 'struct drm_amdgpu_info_device' has no member named 'pcie_gen'
  src/detection/gpu/gpu_drm.c:120:46: error: 'struct drm_amdgpu_info_device' has no member named 'pcie_num_lanes'

Add a patch detecting the fields at configure time.

Fixes: https://autobuild.buildroot.org/results/c31cc81e44ef7ef4b90d07e763f9646a46665125/

Fixes: 2c25aaddc4 ("package/fastfetch: new package")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 ...g-with-kernel-headers-older-than-6.3.patch | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch

diff --git a/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch b/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
new file mode 100644
index 0000000000..a603ae8a0c
--- /dev/null
+++ b/package/fastfetch/0002-GPU-Linux-fixes-building-with-kernel-headers-older-than-6.3.patch
@@ -0,0 +1,69 @@
+From 74b38baf3728f5fe00456095506fa1688f497749 Mon Sep 17 00:00:00 2001
+From: Jun Yan <jerrysteve1101@gmail.com>
+Date: Wed, 30 Dec 2026 14:36:38 +0800
+Subject: [PATCH] GPU (Linux): fixes building with kernel headers older than
+ 6.3
+
+The #ifdef AMDGPU_FAMILY_GC_11_0_0 guard assumes that devInfo.pcie_gen
+and devInfo.pcie_num_lanes are available whenever
+AMDGPU_FAMILY_GC_11_0_0 is defined. AMDGPU_FAMILY_GC_11_0_0 was added
+in Linux 5.19 (5eca8379c73d), while pcie_gen and pcie_num_lanes were
+only added in Linux 6.3 (e3e84b0a03a3); in between they were named
+_pad and _pad1.
+
+Building against kernel headers older than 6.3 therefore fails with:
+
+  error: 'struct drm_amdgpu_info_device' has no member named 'pcie_gen'
+  error: 'struct drm_amdgpu_info_device' has no member named 'pcie_num_lanes'
+
+Detect the pcie_gen member at configure time with
+CHECK_STRUCT_HAS_MEMBER() and use FF_HAVE_DRM_AMDGPU_PCIE_GEN to select
+the right fields.
+
+Upstream: https://github.com/fastfetch-cli/fastfetch/pull/2938
+Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
+---
+ CMakeLists.txt              | 13 +++++++++++++
+ src/detection/gpu/gpu_drm.c |  2 +-
+ 2 files changed, 14 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f91b77660..8eafda91c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2052,6 +2052,19 @@ ff_lib_enable(DRM
+     "libdrm"
+     "Libdrm"
+ )
++
++include(CheckStructHasMember)
++if(DRM_FOUND)
++    set(CMAKE_REQUIRED_INCLUDES ${DRM_INCLUDE_DIRS})
++    CHECK_STRUCT_HAS_MEMBER("struct drm_amdgpu_info_device" pcie_gen "amdgpu_drm.h" HAVE_DRM_AMDGPU_PCIE_GEN LANGUAGE C)
++else()
++    CHECK_STRUCT_HAS_MEMBER("struct drm_amdgpu_info_device" pcie_gen "drm/amdgpu_drm.h" HAVE_DRM_AMDGPU_PCIE_GEN LANGUAGE C)
++endif()
++unset(CMAKE_REQUIRED_INCLUDES)
++if(HAVE_DRM_AMDGPU_PCIE_GEN)
++    target_compile_definitions(libfastfetch PUBLIC FF_HAVE_DRM_AMDGPU_PCIE_GEN=1)
++endif()
++
+ ff_lib_enable(VADRM
+     "libva-drm"
+     "Libva-drm"
+diff --git a/src/detection/gpu/gpu_drm.c b/src/detection/gpu/gpu_drm.c
+index cb55b1188..f74862005 100644
+--- a/src/detection/gpu/gpu_drm.c
++++ b/src/detection/gpu/gpu_drm.c
+@@ -115,7 +115,7 @@ const char* ffDrmDetectAmdgpu(const FFGPUOptions* options, FFGPUResult* gpu, con
+         gpu->index = FF_GPU_INDEX_UNSET;
+         gpu->type = devInfo.ids_flags & AMDGPU_IDS_FLAGS_FUSION ? FF_GPU_TYPE_INTEGRATED : FF_GPU_TYPE_DISCRETE;
+         // Was `_pad`. Introduced in commit https://github.com/sailfishos-mirror/drm/commit/22b698a5990292bce0eeb2782754d1eba3fe7a2e
+-        #ifdef AMDGPU_FAMILY_GC_11_0_0
++        #ifdef FF_HAVE_DRM_AMDGPU_PCIE_GEN
+         gpu->psMax.gen = (uint16_t) devInfo.pcie_gen;
+         gpu->psMax.lanes = (uint16_t) devInfo.pcie_num_lanes;
+         #else
+-- 
+2.34.1
+
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
