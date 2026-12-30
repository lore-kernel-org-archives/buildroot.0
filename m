Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AF4606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mDCTpO3J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=O1qx/vgG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C2F0606F4;
	Wed, 30 Dec 2026 12:49:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0TVprGa36bSL; Wed, 30 Dec 2026 12:49:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 26FD860743
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634937;
	b=jQGVPClZE3mohLh4vt+UZVMiQcxK5pfXRa6Cn3qT6WMDgF0QVwS+xPiqUF7O017rSski
	 O2nUbhHK87PR/eV4AON5J0FQjGjbDhFdwLcvNfneu21Gj+rBC36CYX756cQOIYlapACvY
	 xIZdCzzBvztm5564hhL7xXtribx/2+4Er/yMvxptwSYz+fL2fen95rS5/ADFDDIF6GjUm
	 QwWRKcHQCDUrNzpm7t9TU4rsvnAWIkMb+f/uO7YCUK6vnHOf0PD2aT10rZ/3vSBwNM+Bd
	 MoX3X64hNhLAVc+pQcybjLUfAgVjDXHJYMEV7aOwoITVqTaZJ+NyPRoUMvChrMxLwPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Urz9nhMIXKL7D0urnzNU/ReLHwZlwukeHgXsvGGfrBs=;
	b=T/ecszvsGYNHe2B2LNUFpcx3SNNb4/Zenn0l4L3Z79z5ig9TjRFIRwXBxfd1XnPRjYxb
	 gQg3lbaWl494l7oG58O+3IF21nPGPHqQuCLGsRYOjWSgtAeOWJ5rb+S4mhQVc17AX2+3y
	 uLL0vinRnY4C3QewEgGXchUd0v8f0vq3Cy3Wdyfz3EoJGfyPp1x8zykWtkdI813UJxx3U
	 YEK8+P0TbLmoi3J2hFLu9EvZ3bGFbSWXAV/lLsc3lLS8RDQGEZgONwm+c+53HN8RbSx99
	 pwy2DZpw4DEAFxrvwMFjzKscDnIklMyTPb80ZCpl4c+DXgpsCw17OXi3mk0Tt/L1y6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634937;
	bh=Urz9nhMIXKL7D0urnzNU/ReLHwZlwukeHgXsvGGfrBs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mDCTpO3JND1QbzerCRIGUSRzpfBFqty440Dlq19hyCl1lYF7Bo7nVt8FcrAgtjYlO
	 E0+eD5kBTZM6HNjHKslnpFFQ47V4cM4QTCpAAOcT7YCywDnsgtNWHOeONqJqqP0iQ5
	 LZdSXyJ1j76FmVZDAAYAcjm0cu+dmeKytXhZ/ihIs8+6U/WeqOSnt5/QVtfY6RLevz
	 ZZJ2pt492c8bJ4H5UDwIWtwJUu1XWsfQMuZx6G0WDHTIg5TYP8r8ZK7n7EoI4FKTfy
	 svxGp8ucsR8mTjZqhetA4NK1Lno8+ophw1J21/PoXZ49KLV1rDPpttrT8Ob4jFph8l
	 uley5ekorB09w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 26FD860743;
	Wed, 30 Dec 2026 12:48:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 44A5991C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 36E37400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U6b3qkm1A8T4 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 55FCB4015C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=O1qx/vgG
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 55FCB4015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:51 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so52055765e9.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634930; x=1799239730;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=O1qx/vgGwobXV/JV3Sp+5pDqIsOjrkh/RzrmAD2zGdAveaZhTctCmNIGLg0L+54Yg3
 IKpgUhZjhzlWWoFV22kx+bjKEFYqcOXofE1AhjQqcF1lmdQKUJ0umJw1B+X2HLKKVNO1
 ezWRbyXV+10pnxEyUTgCZ2ENT1DyVitEMS0u8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634930; x=1799239730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=y/MU7e6s+1cliF+tRM3n/LiC6uLroXA/i5krk4ImfmBdio8IrCY9Hok2IZDZv4AcyK
 NDdcc0ME+ku3az87N0SVuIcw0RkYudums5K+x8mbYBDjyewyA9Te1Gw4AB1OZXG71hAv
 Zs5lZelhvR16VHcoHH2Ip0hVMLpQsFkK1b2UXGcSgFVA2cPyAPSZnug7aMZleS50RnRG
 dHa8eF39MJIUWBZtdOuZvcXXxM4QG8MNBsgQHAHBTazyDakY0O4oPD+Az9Ea5jfzKFsP
 QspD1dJByTF5r7ZcKyV4IPLNmyDAg09pFSRtCbKnj4TmbLK5FQSoiB1iaO1Bhtv7jMy2
 jk2g==
X-Gm-Message-State: AB4q+uH6iJXggxQn4He/C/8idcR97IMDMnjrcmiJ6olsCQ4XXfbuZKYq
 ++U6S/kuXIRFOUOr1KsiUmR7VyNaamdNDisIahpmqCD1+JOgr7LNxHe0AmerqRoTyudXEqtGIVp
 EpsH9X/8=
X-Gm-Gg: AZFdTZf9M1VDw9WSU/TprwHD/CJiPl50niTEolCHr/9Gkn5fhqtodghI2z4VAIq63Hk
 fbSvt1AlhSTqKw5GS6Zf/t62gPrSDE+bYNdQ5ptfF+CsN0keEZXCNBpFHEgzHNQ3c5StqOuWd6y
 h4NdCDnZ7cCvGaOQhhX2DzveRgOMcJ0n6Nb2tNdw1AFyMa7XPtzAMrUrldNZOcozHtyAOWo/MhB
 vywfrHyssSRVjEGb7segFP9NqG/BVtPvnyp5UCZbYRnZFcTyjZbm1Ne6AzdbouQozI2yN8tidVH
 8f/IJZ5CQq32fBuL0GMNXUHLSf8BbLa3h1N5oTun36tRflmfbsAWwn4qrf5sy9AtLSJMMFWQkJp
 YpSrUCFWDxklol85M6xi7/XeS7ABQiNmDnR9f04VxIfDyz6txIxXhh0l+awcHRZyFYOqm8vY4uG
 e4mi8Hm29txG3UZ120K4goM2pHaEzulFb20R9INOfBst+9EhMP3uEgIxebVzoQb8qzM3XOEko5z
 R7VnX88IdJwUWwBU9tdFW7vEPb6qbPI7E4fP7L90zYGG+pNjQiruYVUcSCa39qqx6Il0eN9W4Fk
 7jPgePB78TYd9BpzjvClYhcDrt96a9RR0Kn3An8LTLQN5ZMq8/ggMXLveuI9O4fFGlIdG9YnAZm
 mBLF1eEspSltHqNqIZjKw3X9r48S+YegshXVKv4PTkuiu/EXq36p3yBTlxOgvSRoGblk9NaqFZx
 54di3hLw293HC8FSS7DxLv
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id
 5b1f17b1804b1-4bdcf85bb9bmr360599325e9.4.1798634929733; 
 Wed, 30 Dec 2026 04:48:49 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:48 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:04 +0100
Message-ID: <20261230124832.885341-7-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 06/29] linux, uboot,
 arm-trusted-firmware: hash extra configuration files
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Declare custom DTS paths, the custom kernel logo and custom DTS directory
contents as SSTATE_EXTRA_FILES so that changes to board-provided files
invalidate the corresponding package signatures.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 boot/arm-trusted-firmware/arm-trusted-firmware.mk |  2 ++
 boot/uboot/uboot.mk                               |  2 ++
 linux/linux.mk                                    | 10 ++++++++++
 3 files changed, 14 insertions(+)

diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index cc4785801c..237e1860b8 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -248,4 +248,6 @@ endif
 
 endif
 
+ARM_TRUSTED_FIRMWARE_SSTATE_EXTRA_FILES = $(ARM_TRUSTED_FIRMWARE_CUSTOM_DTS_PATH)
+
 $(eval $(generic-package))
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index ba6f608751..1d6322d000 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -652,6 +652,8 @@ endif # BR2_TARGET_UBOOT_CUSTOM_GIT || BR2_TARGET_UBOOT_CUSTOM_HG
 
 endif # BR2_TARGET_UBOOT && BR_BUILDING
 
+UBOOT_SSTATE_EXTRA_FILES = $(UBOOT_CUSTOM_DTS_PATH)
+
 ifeq ($(BR2_TARGET_UBOOT_BUILD_SYSTEM_LEGACY),y)
 UBOOT_DEPENDENCIES += \
 	$(BR2_BISON_HOST_DEPENDENCY) \
diff --git a/linux/linux.mk b/linux/linux.mk
index 49325a3a07..37fa084eee 100644
--- a/linux/linux.mk
+++ b/linux/linux.mk
@@ -701,6 +701,16 @@ endif
 
 endif # BR_BUILDING
 
+# Extra files referenced by the kernel configuration whose content affects
+# the build result (hashed into the sstate signature).
+LINUX_SSTATE_EXTRA_FILES = \
+	$(LINUX_CUSTOM_DTS_PATH) \
+	$(if $(LINUX_KERNEL_CUSTOM_LOGO_PATH),$(LINUX_KERNEL_CUSTOM_LOGO_PATH))
+ifneq ($(LINUX_KERNEL_CUSTOM_DTS_DIR),)
+LINUX_SSTATE_EXTRA_FILES += \
+	$(shell find $(LINUX_KERNEL_CUSTOM_DTS_DIR) -type f 2>/dev/null)
+endif
+
 $(eval $(kconfig-package))
 
 # Support for rebuilding the kernel after the cpio archive has
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
