Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77217606A32D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 11:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=heTrDMBY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQYFDonb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5059340550;
	Wed,  9 Dec 2026 11:08:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 29eYuPkWUZZn; Wed,  9 Dec 2026 11:08:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 42E8640543
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814507;
	b=C2CqXVg30mgNcGBBslK73obxWtrZdQzJUsj1JRdyjWzCrY5o7B74q195lr8upmXrGych
	 PVCMsOdmTIJwi4AwCHR8zEaEPPoCzEKowqrFlm6d5HpyOb4RlUxFgXH64A/cvBKfvXVUv
	 iV9e5ppjpN00V7BZNKfgFR3+k4ScWZbIqJv4OZ8LyfHSdzTG3fPG7jd+kVfZcaIseomij
	 VEQX1TVS6A4gk9tW1iE4/cJ357mItfLKpD/SxmW79XQc4GMTJvqWcfT6ZrpUlG69Ci8L/
	 lj4EWKjIbPJOolhqnB/w+MDKqfs84u9OpzYsfuuIleWIwQI1Q3gr5t2s4augx+x6FEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pGAMRiQMLtdLZJBm9leSiWNJxMdm2i0pXBQGBLmmhE0=;
	b=sEht2aX0vPRaJd8J1oNlq/4anRknQSUJdRLI5Rn+9IHE0ckmCuH9Uirp8p4LIkwJ0Twm
	 YeolM+v1cXId0exBgQzlQLCkrirX4CZMb3IdGyAZuW/2/UXEwK8SlOtwoc8kfMFxQ7Rej
	 2KESzZc7FCDtZe45yB8Q4DVneMVdfYCj5qEnuAaHiL761ofe6PJ6USXDdqOMp67WjXcI3
	 AnDGoUVLu/NKcIUcgVnGw7JUP0w7gh73LcI6wDX50ABwoxTeEzqHih8cnjMEeGZPzK1W/
	 Zazn39Wg9HtlbBRdxI8lGTPmB0ZT0sQBOdjNq0xOZ+fkQ4JFFihWBAZqauW3WQs7QLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796814507;
	bh=pGAMRiQMLtdLZJBm9leSiWNJxMdm2i0pXBQGBLmmhE0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=heTrDMBYd9bJpdKP8nLNxnQwdIB+jXkV/EwpTGCbr4TLHH9/TiuVBZnEu522T5FpQ
	 d7uKYh4jSyy4NF4a8oI2tv2G+TIqk6JZ6iSUw2SV91iuvqmEwGTqqnOjMsNFIQgXkk
	 6E4XAx1GH9tSdFNYQ+rh+ThmUewlNlXyWcYugM3FdA1P/vPwOvhjkmr0GSL1GZUeIJ
	 lc6sdlq23gt3jS3X/G7MDWjQaIes/mApz5Ewt86Q8yfcmqkbjHT8otSn/Y2htpZA+V
	 hiVw2KKi7AO4TWwOJm8aPuymUsppMXwdfrVrBcmrrJ2fsBuRSxzO6RhRSiE07e2Baq
	 UscfpEXBaMALw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42E8640543;
	Wed,  9 Dec 2026 11:08:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AEA93325
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 11:08:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A0417808C9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 11:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Po51W1lrJjB for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 11:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CAE6808BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LQYFDonb
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8CAE6808BB
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 11:08:24 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso5836095e9.1
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 03:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796814502; x=1797419302; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bWKitFfJ/1b3O5p7ZZKf5cTOGYjDrtf4l85e3KCwRig=;
 b=LQYFDonbOg9+jhFCmDtHEQvIpJsLBIC+EnV5nXcYfIRJ0SFIqY9Y0iSK2+OM/HJiL5
 h6Vc/5cID21dwD4tmW4l3bMUgIm2JsIGYbc9EKHw/YkG47s+83BTAxsJF5gf4Or+yVBw
 HOZEwbGe+UeTj37bmp5B3L47q6h18HXMVLWt5NXDwY4kHgnVF2Gxj2Fs+0VBFneNjnS7
 7OOYMP624e9VBHNklMcqHjFLm5FrLJyYdukyDI60WHrjsblWN5C6xnbYgsmDmb7sZ5AR
 QEJvRTIK5eqmm59DASHPd++vz/4mmdpnJfb+uXqDy6uezQAuixxVF7jCZ6yF4WKNs6oV
 55cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814502; x=1797419302;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bWKitFfJ/1b3O5p7ZZKf5cTOGYjDrtf4l85e3KCwRig=;
 b=Z7o8eW3Yx53LawHvTtctdRvXURwSq3TsKrsy+jaFM59wm3YTd7LTO2+EPH9Rljbofq
 oL5JDWJnnGwnvtxxr8i4T10onicpZ7RYO5br2KLwvbWR5IHilimLQqamQv9eJXz+8K3c
 gSL4oWtMslVkD+pSMHn3f1bkbmqEKWUGYt+jlzqqD15kypraIcOwfUmLMkxNW56xq6LL
 B4WcbuEGviOzp9Pg0HHNnUdBSd64KbbIouyE0gG6R/Xr8x6yxUU2FmAvdYqlbLGRnvtn
 Mmb7BE4vB8bmkUfPFs3ELGcrSMS7z5xtT6dXcowkqyeBGvgjnL7FhrhN4gsoxlz7GKL/
 Z/WQ==
X-Gm-Message-State: APuU4Z8Pbn2DD1hsrOLEwyH8sZ/9mIU9XZJ9VwAd2WB7YMNmLvfwMRug
 1jrkH0NXT+EpmVlMuTdra+iSsyQFIYehMLcGYOHgFTiKKfL+xIt7SkuOPYRB38SGtEU=
X-Gm-Gg: AZFdTZfU7v+Ol/BxcJYfgPhb7078WiKRJKtneAXeFoGcDaIg2e4+uQo1qPDj33pLNRz
 GSV3rHxbT/g7Gh50lLulu+UebAqwOgIUIAXqFoUBB5UhTKZXTRHGI/vpZE4LN45pmhctC9SI6gL
 YIj12dm0T1tHiUlXj2rPmpKywM5puoPdrmAHFE4yhs8OeOZ/pSP8KuAYidSh5NkY15pAwUkB2AE
 bDg3E98Dgsc+OgZ+15cAxdlgWCSbONGSI+SRvYjU1iIhHVg4yoVOerrAoRepU93Q1i2Xpl5uCnO
 Fh5xdKQA9pJnbihwfL9NX3MvkcxfOEkmfE7cL9jGog5koHQVIu0mNywZViwDBgHr5bEwFPMyM0r
 WrAGzYDhRNxH3HmakYxzoevxyacibXNxHF4r+kugUQ5sPYEYV5qXZnT6oWRwJYyU0aJ+NMmkgPA
 hm+uTkPAsoXfSuAGM1O3Zxyc/Pver8h2ZnmZiaS4UkJJqq2fZ23sFsjApGBdoJWXiZ01Qg6cjwl
 Ul/w4sQ8hVyziKbwyGIePc9gtB564VIO9QgVDw65HkPeDIFT1NYk6zhJwPQC2d2eK5J4x6ckxIc
 hx89epfMlPndG24/hXvJNLn0iO5eGBAH5JbTSfUM6wLNnByIfUoC24x1TPre56FhjYAK02NI
X-Received: by 2002:a05:600c:3e83:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bc0ed594f6mr48262675e9.26.1796814502131; 
 Wed, 09 Dec 2026 03:08:22 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca733asm5576012f8f.4.2026.12.09.03.08.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:08:21 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed,  9 Dec 2026 12:08:20 +0100
Message-ID: <20261209110820.227403-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] configs/friendlyarm_nanopi_neo_air: bump Linux
 and U-Boot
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

- Linux 6.18.65 -> 6.18.67
- U-Boot 2026.01 -> 2026.10

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 board/friendlyarm/nanopi-neo-air/patches/linux/linux.hash | 2 +-
 board/friendlyarm/nanopi-neo-air/patches/uboot/uboot.hash | 2 +-
 configs/friendlyarm_nanopi_neo_air_defconfig              | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/board/friendlyarm/nanopi-neo-air/patches/linux/linux.hash b/board/friendlyarm/nanopi-neo-air/patches/linux/linux.hash
index 99b8fa41a5..924b428df3 100644
--- a/board/friendlyarm/nanopi-neo-air/patches/linux/linux.hash
+++ b/board/friendlyarm/nanopi-neo-air/patches/linux/linux.hash
@@ -1,2 +1,2 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c92606f956f09dc50b5a0e2af9e86763fce27ada1647de97f8d1ac8cfc95801d  linux-6.18.65.tar.xz
+sha256  5101aecb9198c8153f6915b5f5186333b8e5f01b7f19ae465f39c14dc3a0a54c  linux-6.18.67.tar.xz
diff --git a/board/friendlyarm/nanopi-neo-air/patches/uboot/uboot.hash b/board/friendlyarm/nanopi-neo-air/patches/uboot/uboot.hash
index b6a925ea4e..66c72d3afd 100644
--- a/board/friendlyarm/nanopi-neo-air/patches/uboot/uboot.hash
+++ b/board/friendlyarm/nanopi-neo-air/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b60d5865cefdbc75da8da4156c56c458e00de75a49b80c1a2e58a96e30ad0d54  u-boot-2026.01.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/friendlyarm_nanopi_neo_air_defconfig b/configs/friendlyarm_nanopi_neo_air_defconfig
index 796bd4f6fb..9d9446eb1d 100644
--- a/configs/friendlyarm_nanopi_neo_air_defconfig
+++ b/configs/friendlyarm_nanopi_neo_air_defconfig
@@ -13,7 +13,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/friendlyarm/nanopi-neo-air/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.65"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.67"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/friendlyarm/nanopi-neo-air/linux-wifi.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -28,7 +28,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="nanopi_neo_air"
 BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/friendlyarm/nanopi-neo-air/uboot.fragment"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
