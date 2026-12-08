Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7858F606A682
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 16:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LoiimgPc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6GyiOhd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E29540676;
	Tue,  8 Dec 2026 16:48:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3QJClilN2blu; Tue,  8 Dec 2026 16:48:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4DE69405C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796748513;
	b=sardop1UQVU2gl95zJ2Gi2BM4VI5934+QjsrTd6gInva7oWjrpI9VNhYAIv7OUfMWeOc
	 +x3QtZosLSpDQrkALo0tq2A+a6TXfkm+Xd1Rh9JBl0iOnyBlIV/2WgKcvkHqNsNu35qvl
	 zXkghr6sq1ETyeM7oCQcg2GUuFRFslBPgtH+HnbPmWwhYPlVrp8x735Mm5ORFmZwYMY9T
	 9/TWCIxLpAYoZXvthL+9UA1Se+KR6Komz2jYkF1ezhy3FVt/X6AJ9/GzBARKZxvawBacR
	 tDzaxyLxJ+qcOxLG9uldQ9fgOuZeoCn/jWIkYom0+Mp0GXJigldjV/GcPnyBmbkUkFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796748513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Y8QhnBstgikcQJQbyQx9pJ/H/7rNn04I4m5AaPVm0fg=;
	b=bPd0wviCxD7UwYzV8GC7m7Qcv4IqgPwmauf0wktg3XC97OLqP2P9M6RHKsJbeA+dqKzN
	 mvUcLQRfUPHdDj04XYF2i/UoJ+MxqK+BYEewaHkA0hKqa//Qs2gjPau13hAx7hx5GQhdt
	 oOcggkXZZ+/GzxSTHivQKtve9E2xMDK3sl7s4xGT9o+Lsw5JvvUtyPXWLg4PjRwYCNoiI
	 64fpD4qxcQ8+6zGWVZx1zdEcLSHXS4wV5PLWYoER33fN3p+cZkj2ejgN5fLuZmkfK1FQw
	 Qa/jtXfjl0wqgmmyXR/msXJwEmuZNfhHvg1Te1upq/LhEsAr91ZYF9zHxCa+OCSkS0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796748513;
	bh=Y8QhnBstgikcQJQbyQx9pJ/H/7rNn04I4m5AaPVm0fg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LoiimgPc0CugRVYsxghQXsN8OQ5uNZhrZmAfzgisxlryFB1jBFjp/XIzyR6MR6zHr
	 Km6psk00WoGGdPASjfskx+kbZgzNU0XwZ7LpPbr2AS5khAzkHJ3vUVXhAd9mblCScJ
	 7YnIsbCMdFz7BJ54Ehx4DIEhc7z81sSLFrNCkrPjdGg0oqeL/Juxcd/MW9Rq76Kprb
	 VtTQ7EwtMvyufPzc+2HU7iJLD6Yp4+41FXEGCTLShemR+JxayYY+p2HYl/XeRZunY4
	 SZz4/GoOAaR/P/bPrhspw9YRE/ltMHS5JVoqlq4JmMWn2IvORKr1nrTg4H4yrLe2Qo
	 9UYJSHIj09/fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DE69405C6;
	Tue,  8 Dec 2026 16:48:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 916811C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:48:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77774405AE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JVn1Rf0D7djL for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 16:48:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0C0494007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Y6GyiOhd
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C0494007E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 16:48:29 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso30742195e9.2
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 08:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796748507; x=1797353307; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CShfobJ5Y+fOJJaM/ZD/rR5rPaExpqYziB32L0YJVyQ=;
 b=Y6GyiOhd4P9fHL/hfA28SxYS+ycSoqfXh4R8Z2OlClMbnZhfYabGbyVpED/J/Awudc
 8Ch9wozjshf+xQpRcjDnXcQFcoRpcSmV9ehRyAHIrSEkSLBxn5TIaOijsuT/NFy/E3gl
 GrqlnqE5qjz0JI1RWp8oTyOp+hyeVcwF8e4HIlY5DXtIQ1o9mlnyDhlVbZxsZQPJ8ffe
 tYBguZjqSNT1+RBrufcNVZLAyHHolYAl2SrFopC01FZkH3S9rF29p9KRi+Cs3lEaMK0B
 dLz39ad4gnC++ahupzCA2J1poMccuOG4nG7uXw+h3QSgi8bozjC+5fbYQOAGHIvmEkbV
 UG/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796748507; x=1797353307;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CShfobJ5Y+fOJJaM/ZD/rR5rPaExpqYziB32L0YJVyQ=;
 b=QCmXwzJqkfhcYNq77SVrH62dq+MPovBcvv4HPppHXaUYg/dG7Lg3qaEj2QZaSvIEJD
 liXWXtkqhpk6YJXWfj+MCslYnfF7SQfDDblhd5ahc1mhikV9lNhxxkfl9vuYU4FQBzsG
 Ep8CdNrIV8KorkxtRZG2007XcBQb/92iaKbxkWFfj3NmfbFpHvNn98U+vo9fz8pg7MHh
 qVGYY2S5MQ92VXAm5qoTZfERrNdDhu08MPtUGcZ+d9izOZ21xuT200b5Z/P92CTy6Y6S
 yEAdJRWzU692B0tDIymWuEJIx0LkEljGEWM9VscTDe3dSiE7kfylX9Wocd3zfYoO3ckw
 RTKA==
X-Gm-Message-State: APuU4Z9b8Qv8hhvPdiWjTMkSKwDsI6jlh4IU4ULQGNg4Yacl5MB9MTJp
 k2N/1W3LdiMCEW+8gExv1tc+usafrw9waWXyWyGFsShIm92UpVjVdR6ul9kEPQ==
X-Gm-Gg: AZFdTZc2dAICRsTnS6xZEpwlMt9LCwQ15vaQceNZDeeWx3U/MfLHHeFjXjE/PcvhD7R
 kdGoyEJBnEsQWdbP/MymH/xk0Ua7RBfwJyxqQArcC5u5w+zyo2MESZGbSqGKF42ATgtIqHfnkwb
 eQDn8vDe1CaQj5YYe91H8dn4yGHc8NNg9crcMIcaPqpSIpiMj5wVGAykZ3z2UVWirJuMVXt6qbJ
 LxG3UBv6P3cU+Ps0SKOWVYsZ5R5LW95XLv+9bDhCTGPGiDszk90ttcu6u5oZ7Xsy0r3pxUIzz6s
 HnFHjzDpGVfiYtiQFlQcWB0rSLdE7Z6ErJHfJGyv+HIzqZr7BrZSdsGEcX6ae8EKAwpnxidD7Yk
 0N3VxPFgxovunh4VeUL40kfztheidEhpF4p3OfTNK9ETI/pxcRQZnnWWJ+us1PVH8oSep+Y3E6z
 B49B96t/19mEWNHANktDqV4W86DsiGm22bIlVXwbotZkUfZVuyuuSLmUoDgR1PwbKvCKN6iIY0B
 p102fWaR8Ah3MD7J5FCbTELEWWGVPOk07bcZPAV38wm3lj3EV39pb7B3fGX27vLx996O0pRpiEP
 pUuxWtb7kgzSmFZQ5nrksCNN1g+fhbLQrjFNll2s/L/+YcHP4h7RkJ76EGGWCJkHBh9GqNJk26w
 RPYOvrGoGpE6p6PAWQoIN25KPODcpch5s
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bbeb8f719amr285928925e9.30.1796748507332; 
 Tue, 08 Dec 2026 08:48:27 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1248:bd70:3984:299d:7a1b:451c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bd2e70sm83371995e9.8.2026.12.08.08.48.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:48:26 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>, Vincent Jardin <vjardin@free.fr>,
 Maxime Leroy <maxime@leroys.fr>
Date: Tue,  8 Dec 2026 17:48:21 +0100
Message-ID: <20261208164821.853271-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/dpdk: add an option for the Arm SoC
 platform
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, DPDK takes -mcpu, the cache line size and RTE_MAX_LCORE from
its table of SoCs [1]. In a cross build, the SoC comes only from the
"platform" property of the cross file [2]: cpu_instruction_set is
dropped, and the -march of DPDK keeps the toolchain wrapper from adding
the -mcpu of BR2_GCC_TARGET_CPU.

The package sets platform='generic': no -mcpu, a 128-byte cache line
and 256 lcores, whatever the CPU selected in Buildroot.

Add BR2_PACKAGE_DPDK_PLATFORM to select the SoC, e.g. "dpaa" for the
NXP Layerscape: -mcpu=cortex-a72, a 64-byte cache line, 16 lcores. It
is a free string, like BR2_PACKAGE_QORIQ_FM_UCODE_PLATFORM: the SoC
cannot be derived from BR2_cortex_*, and the table changes with the
DPDK releases. It defaults to "generic", and depends on BR2_aarch64:
x86_64 does not use the property.

[1] https://git.dpdk.org/dpdk/tree/config/arm/meson.build?h=v26.11#n808
[2] https://git.dpdk.org/dpdk/tree/config/arm/meson.build?h=v26.11#n916

Signed-off-by: Maxime Leroy <maxime@leroys.fr>
---
Tested with test-pkg and the tests.package.test_dpdk runtime test:
  BR2_PACKAGE_DPDK=y
https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3169952049
(on bootlin-aarch64-glibc and arm-aarch64, BR2_PACKAGE_DPDK_PLATFORM
is "generic" and the DPDK configure uses -march=armv8-a+crc
-moutline-atomics, without -mcpu, even with the BR2_cortex_a72 of
arm-aarch64; the option does not exist on bootlin-x86-64-glibc)

Tested with ls1046a-rdb_defconfig plus:
  BR2_PACKAGE_DPDK=y
  BR2_PACKAGE_DPDK_PLATFORM="dpaa"
https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3169949095
(the DPDK configure prints "Arm part number: 0xd08" and uses
-mcpu=cortex-a72)

 package/dpdk/Config.in | 12 ++++++++++++
 package/dpdk/dpdk.mk   |  5 +++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/package/dpdk/Config.in b/package/dpdk/Config.in
index b658145e5b..badb3a9f91 100644
--- a/package/dpdk/Config.in
+++ b/package/dpdk/Config.in
@@ -106,6 +106,18 @@ config BR2_PACKAGE_DPDK_APPS_LIST
 	  Buildroot packages for external dependencies. DPDK
 	  configuration will fail in case of missing dependencies.
 
+config BR2_PACKAGE_DPDK_PLATFORM
+	string "platform"
+	default "generic"
+	depends on BR2_aarch64
+	help
+	  The Arm SoC to build DPDK for, one of the socs of
+	  config/arm/meson.build in the DPDK sources: generic, dpaa
+	  (NXP Layerscape), cn10k, bluefield3...
+
+	  It sets -mcpu, the cache line size, RTE_MAX_LCORE and the
+	  flags of the SoC. "generic" runs on any armv8-a.
+
 endif
 
 comment "dpdk needs a glibc toolchain w/ threads, gcc >= 4.9, headers >= 4.19"
diff --git a/package/dpdk/dpdk.mk b/package/dpdk/dpdk.mk
index 55a8686885..74c6991967 100644
--- a/package/dpdk/dpdk.mk
+++ b/package/dpdk/dpdk.mk
@@ -119,7 +119,8 @@ endif
 
 # DPDK's meson shall need to be clean'd, hack here along the enclosed patch
 DPDK_CONF_OPTS += -Dcpu_instruction_set=$(BR2_GCC_TARGET_ARCH)
-# Keep the following, even if not mandatory, until the removal of the patch
-DPDK_MESON_EXTRA_PROPERTIES += platform='generic'
+# The Arm SoC of config/arm/meson.build, ignored on x86
+DPDK_MESON_EXTRA_PROPERTIES += \
+	platform='$(or $(call qstrip,$(BR2_PACKAGE_DPDK_PLATFORM)),generic)'
 
 $(eval $(meson-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
