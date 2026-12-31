Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3FB606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pw1KuQJ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vELwW5W7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11EE5606C8;
	Thu, 31 Dec 2026 21:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gAQIK15ldfFV; Thu, 31 Dec 2026 21:33:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 32EC960634
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798752803;
	b=jne+Yz5XS6c5LYEuHoYnLbiDt8ls5rORzNk1bbXTEaBy/eAr8zBrZGcCdlcKau/FW4xz
	 kodzu05xTTMTTZ3LhLt7U/k/mOxIIDxWAAvfwcr15BuKY5PCosTFmrJarRBob49SghHGE
	 oxre2/PHebyTwRCKANTgN21RYCM2W3Iklc0j/KqLXKkrFHqOcHk5Qk/aBAm3dXahGWOkr
	 zYB2rz7l8i339H/HxAJf/u2jJt31IQOiC1+TS8dIO/aV2MnIiat48ewMKkoezAFDiuzAZ
	 60ICkprTnKI+jm2wsJWRBhjnL18w8fABs4e6r5+2Nq8eshZmeuhprVIlz/P0agM3uQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798752803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vq8HCGOhxza9juK1A5zSK0t32H23vTkZd17Cx0lu3Bg=;
	b=bHeKg0asKTKEuHl+/RkqRuEGzn8x8Hy1v/noUOzFbmTcWHugYtPrJ5aU6ygwGudi55Q/
	 /IA2wYoExMR4QmQacb5M9kGRx1A6F4ANOHaGZnoOEiEtLA1bOqgsaxgo/AcJGj9Cuwt6l
	 dGopcTiUiSytYGwiEo05gY9PEuj6CBDL5GpE3qCgt6TYz3tBWZRMz1EKx44nQ4aPie+64
	 7naEK6YXuxDIInlb+9hGV6uHfApOMdBljSHmopAg+lBtJ7UTWM1iF9t4zjAluskgAGxVD
	 /YrM1lfIeV9f6ewIjJw6Lzv70vE9PtTjWc8XHszARlevWAZlE7+xIeiOkETT1V0ZIjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798752803;
	bh=Vq8HCGOhxza9juK1A5zSK0t32H23vTkZd17Cx0lu3Bg=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pw1KuQJ1LpFVYgeJvAMRPS0iVBxRWhcWL6hxwPA9WnniKK19LPCSsLCsKuTN15p0q
	 Ynu5IPq9W7g05Ur9yJGPbcLIFG3VSAzgVHRoyetlkSb5XoKsVcXBQZCZl/0tVyIku5
	 gDpiFpVRafNQ/w9maa9leuzoSHoWz+nFCpYpV7v/Ju/yfrtwdsZOGUzJF+fC0h92D5
	 A00i3078XnFGG7/chyk48utWLCiTx0YwhXo1Khi7oopOUHbhqQkHBRmgKJ5jIhBg0M
	 +vp62GTSspmZYYIMTQnVdbuWDkNLaaxkJsQoxv32PhnI9lnzmi27xFtef1RVTzhDCf
	 xVDfkP3xSwSrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32EC960634;
	Thu, 31 Dec 2026 21:33:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0979B33E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E37218073B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hAxjCrONYhrQ for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:33:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 418A28071B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vELwW5W7
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 418A28071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:18 +0000 (UTC)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f7607efdb3so73889545ad.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752798; x=1799357598; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fbm5AmOhSUq/oiFcyJqJ0Xk4kz6xI+PKSZQw9jQWOxY=;
 b=vELwW5W7kNXezny8XBi/C7M/N38Cs314g/ztJepaKX+1S2okj8TCWqq+th+kNR79l4
 bbDPaPGwZkjKpyktc1FCZfSV807sbN4oH6mD38yZKb1Sd/1Wmfuq7xbCtyJc1ZXBx/tX
 NP1YHfnC2wXSHwCdIkKFBHNkxqkZMvRJzlMY82p3vDsiBJ9HRV60o6ddFjpCQEPpxYtL
 BBeIWXArUn+l+HIZ+c6Nt13x3XSnY6MIXQDcj0L0Fz2BjK0vAfPohBa0Kv+0Q0bzzVvP
 QtqzYkQrwulLsSDDjPENctzS9AlF+OPSdlu3e7Kn79T6jJb1NFPrYpouEDBKj0d6/NCH
 d1zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752798; x=1799357598;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Fbm5AmOhSUq/oiFcyJqJ0Xk4kz6xI+PKSZQw9jQWOxY=;
 b=MiK42WgzYdPD6MrAvWFdUXOs47uVeFOeJSpHrZd9U326+djzMk9CKdW2rvLb3TZDY+
 DuxRvAh9evEfQBdS4bzbEUL70yavp/fdFGfS4hWQ2xcZGPncmOVykHoCnotuKZtDMM3D
 Y24QzK10+wFAr0i4d266jHMwLe0w63BRODUTNah5OUwSMgaF53vQAX2FSLv19aQC18HT
 fshV9CSB36KlXH79G48WSA1Giaf1vbvbqgBbIfLxQNkKPGkXH6gzL2KRSNACyn5ix/9n
 +HG5tC6HoPXbwLTKAqAjTLGkn61rZvgBasSgt/yUVeNwDc77zZvq5Zpgy2SV8sSwARcz
 mANA==
X-Gm-Message-State: AB4q+uHXC1gMpfGOj338aC/EdESHyqlkfR8/9Chb9DLV7o252mxOvs1V
 XmMR4hnykM7eXxznfuGgPrN2V4nQXY5Ze/ZEDsylMoO6kAJPBzAPQtzSiTr9LXaz
X-Gm-Gg: AZFdTZficAarYBdagJA53GDWLDfGg6skPFGEDRvwNheya59VIjauRCx4MNnubDbAxzQ
 wvIrkXYs+sj8slsJnreVORZnyHykzyZaRtuAwBZ5VD210KLGea+P5c6dwWJ79Sptplh6C0VTQIs
 ymv7dvMevCtcp+DAJN8yK3/TXw4Bg9RypqyxVtlIrkbhpxroFAjqbYu0cN1Bvm85unm0AyazY9x
 MNPhi7oUHBPykAA9oJUxxEIMlxVLiDYn9g+k1cNk1arSPhpeNpYUJQ+IfgwyLmM1dUouY/86aSr
 EMsV2njda6bXa/1Uz5HfzF08VY/PvPu1HwXgtkJ4yscoIDIrPgvwjcpy7Isar1M4HT/klIjTWBb
 1xXCd7v6GRsqrcrog1/uJN2s4ARa1h4snblaM9D+u/xHAXzXEC3fx5EVs1tabF8xxsyyNP2kRod
 CambcXy+48sMOC01fqexei20vjkHTUx7dZHLkRZIP2uXRcYJnaSKHSfQ02/lcjy7BnixsOLvr+f
 SchOZADN0P/LOpkS6VXGhqh42K2dRZ35lG9PMlybJ01AFRnG2h4fQUJ0trtbbbIy12bKO9sMUWK
 gNkyEFCtS+v4i0+/UfuO9rT1VEcYxFBQVYDbKfqWAgGU8379p4tCvVn0
X-Received: by 2002:a17:902:e804:b0:2f7:1b60:cc16 with SMTP id
 d9443c01a7336-2f77210a838mr242181355ad.6.1798752798095; 
 Thu, 31 Dec 2026 13:33:18 -0800 (PST)
Received: from [10.0.122.127] ([50.47.124.161])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7fcc0bb6esm119288175ad.4.2026.12.31.13.33.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:33:17 -0800 (PST)
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 13:33:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-llama-fixes-b10702-v1-2-067c247f92f7@gmail.com>
References: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
In-Reply-To: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798752795; l=2998;
 i=joseph.kogut@gmail.com; s=20251022; h=from:subject:message-id;
 bh=7oXF0Q3615HW3DrhBgcYJgQl6Km8d7v/at/OE7yahy4=;
 b=sY3AvgcCAluqJPHBn1p/2MUFyBsQvcRfWmu+FNgGe5yHvpY7I+EeiEzUFb1CsF+NhYFISZRBP
 g9adr2fOTDNBC0LwfK08AsKo7gGLf+nZ6XPl1l9XCehrnsDKWu6GkVa
X-Developer-Key: i=joseph.kogut@gmail.com; a=ed25519;
 pk=pkWqHIjgowoQ51cQZTl6aTwJnXIFThap40f4w8cEsxw=
Subject: [Buildroot] [PATCH 2/4] package/shaderc: new host package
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shaderc expects glslang and SPIRV-Tools in its source tree unless
their CMake targets already exist. Import the installed glslang
package, which also loads SPIRV-Tools, and alias the glslang targets
to the names Shaderc expects.

Signed-off-by: Joseph Kogut <joseph.kogut@gmail.com>
---
 DEVELOPERS                         |  1 +
 package/shaderc/dependencies.cmake |  4 ++++
 package/shaderc/shaderc.hash       |  3 +++
 package/shaderc/shaderc.mk         | 29 +++++++++++++++++++++++++++++
 4 files changed, 37 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 04e48a73b7..98ae052eff 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1853,6 +1853,7 @@ F:	package/python-websockets/
 F:	package/python-xlib/
 F:	package/sentry-cli/
 F:	package/sentry-native/
+F:	package/shaderc/
 F:	package/unclutter-xfixes/
 F:	package/virglrenderer/
 F:	support/testing/tests/package/test_virglrenderer.py
diff --git a/package/shaderc/dependencies.cmake b/package/shaderc/dependencies.cmake
new file mode 100644
index 0000000000..502220d30c
--- /dev/null
+++ b/package/shaderc/dependencies.cmake
@@ -0,0 +1,4 @@
+# Shaderc skips its bundled dependencies when these targets already exist.
+find_package(glslang CONFIG REQUIRED)
+add_library(glslang ALIAS glslang::glslang)
+add_library(SPIRV ALIAS glslang::SPIRV)
diff --git a/package/shaderc/shaderc.hash b/package/shaderc/shaderc.hash
new file mode 100644
index 0000000000..a130195d63
--- /dev/null
+++ b/package/shaderc/shaderc.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  3fc77a44b18ab866009575675fb0cfd0c2953677d78d78e99b787f898c8b0d4b  shaderc-2026.5.tar.gz
+sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/shaderc/shaderc.mk b/package/shaderc/shaderc.mk
new file mode 100644
index 0000000000..b72ad96f39
--- /dev/null
+++ b/package/shaderc/shaderc.mk
@@ -0,0 +1,29 @@
+################################################################################
+#
+# shaderc
+#
+################################################################################
+
+SHADERC_VERSION = 2026.5
+SHADERC_SITE = $(call github,google,shaderc,v$(SHADERC_VERSION))
+SHADERC_LICENSE = Apache-2.0
+SHADERC_LICENSE_FILES = LICENSE
+HOST_SHADERC_DEPENDENCIES = \
+	host-python3 host-python-glslang host-spirv-headers host-spirv-tools
+
+# Shaderc reads the SPIRV-Tools CHANGES file to generate glslc --version.
+HOST_SHADERC_CONF_OPTS = \
+	-DCMAKE_PROJECT_shaderc_INCLUDE=$(TOPDIR)/$(HOST_SHADERC_PKGDIR)/dependencies.cmake \
+	-Dglslang_SOURCE_DIR=$(HOST_DIR)/include/glslang \
+	-Dspirv-tools_SOURCE_DIR=$(HOST_SPIRV_TOOLS_DIR) \
+	-DSPIRV-Headers_SOURCE_DIR=$(HOST_DIR) \
+	-DSHADERC_SKIP_EXAMPLES=ON \
+	-DSHADERC_SKIP_TESTS=ON
+
+HOST_SHADERC_BUILD_OPTS = --target glslc_exe
+
+define HOST_SHADERC_INSTALL_CMDS
+	$(INSTALL) -D -m 0755 $(@D)/glslc/glslc $(HOST_DIR)/bin/glslc
+endef
+
+$(eval $(host-cmake-package))

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
