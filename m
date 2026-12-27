Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855F8606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jISdByWd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Lx9LSESN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62FE240554;
	Sun, 27 Dec 2026 14:08:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KLib-8hXkZUz; Sun, 27 Dec 2026 14:08:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BA63A403FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380496;
	b=hro4EtnCdWOkiNpvWrV+m+9Ymuo5ufvc+AjZt3syDCv+1clO4OPf68RJGdkgR7FOXF1U
	 wGUzu+EAwHiWtH0d+Jj1EkctfFwLTJV1J6mD4kC+kofQIrU4vuhKNtkHSlo38RJj6VBPK
	 fswJI5PYJVUKIeqO1atRcNow9+rgQdc/9+Nx+HfgzdynV9cF6Te1fQiEhFETDKOZzuv91
	 3iIh3tNYxvwBqNXj0Q/5L0Cx1W6dbQvSgrUF9XKkwGFMVJuQCOxquTt+Cf6bMEIu++pYQ
	 JqjhyECJPMjp0ehbWhmG1NafupcqFScIP2zyxvpsa2DdckC9sIntuqhPd3gdQIT3HAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380496;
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
	b=pZDBoNbQz6UmuP8dJhwny3dqPb3U0B7cXAXmQsP1AckBg71cPpvF4lDS71KYdrDZzHwR
	 Xkq9XMdsz0BMVB2KdZYG0OfQOPn0QjI5bsdvGqX8R8XfoxJLFnBEyNZ2hhWIpLDr6VOwC
	 VdDt8TR9bYx+X06Plf+9o95psG5YrKpYAvQupQrnukKAYRsYtQ+gJOCu+NSj32uXaWwkT
	 HGg12r9IMnmCPPBZ0g6vM9G7uBLnf+jZu0OlvuQuIrTZtoXzJdEI7aBb513w4zUVlSzHH
	 6OAQ9epxDpQa0uSlyGm9Ow0/aaAvSybpz9ufNC9IdWM7vA2YIPJPHbSN/xeWZMPT+aQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380496;
	bh=Urz9nhMIXKL7D0urnzNU/ReLHwZlwukeHgXsvGGfrBs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jISdByWdln6obiUre8qki+zPrr20xz/+rRVUSB0+Huuud8laTEdK7lEPMUaXqLzdZ
	 O56bnteOqf9bMR8D6qwm4YeVvqD252kHEtxpOLZeLIbCWP1evZCdaUgQ0qYsrCS2xt
	 9VUr4QBkJzsHMXoqQa3Eonxd5j9+9RfqQBfPeAZrZXLVX5aq4nkOL0FbPcz8PRc3T1
	 04QSSXy+mu6HxN6CpRM5sbriDvCFFMJxrrYhXQQ51ookp09NCRLRDC3e0jPGTOIEPQ
	 Er3+fl2enRDxvsouyVv2J0QVMLDdhpRxClcS3yIZILNDR9vCLQ3OIgpoetk28Z5WA5
	 mgLRLKZ3jqzYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA63A403FF;
	Sun, 27 Dec 2026 14:08:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A449A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3085D4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7gnOnTbAfQmd for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 31B5D400D6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Lx9LSESN
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 31B5D400D6
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:11 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so41518285e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380490; x=1798985290;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=Lx9LSESNcsMtsqbXxPWb8sH6jcqA4KG3ZAgJuxyd7sbC03YOomuQBkZEmFHVGrbyze
 FfpbMjeP0ehai2njll7FMycA/eTch2CoPRUZRz4b24KXJnc1xJSUJGBOGmdnt6mygnMI
 jigzD9OYyHsA5Ef9h5EV15QrLgs8QNYCWIV58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380490; x=1798985290;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=2KWCt4XkIS995zqkWkciKKX44yTV/1v286hsQJ5MtGbLUqj/L8wLQlQ1S7z8oYBN6o
 weDIMujmRjPNsjP9FYzlWZv7IzYewhfvWgj1LWG4PjedU0riLeTo9YUj3GOrqyzxWLKO
 mCWNKmQoWIYam1yYW6Mck++tuaaaOD5xxZo6X8LgBuj/DoEx/im4Rj2jRoLI7Glsmd6x
 0JVw6nZJmAVlH1jHa2KaaDxMQ10m7qq4vsYyPnVG0rHf9JLiHCgIvOAs7F1TWoJ4OLra
 EpBU6/fk9kzkNVKUPBWEKLMLRtWZ2Qq5Wfoa+qrntJKE2ANcPEf551vXSeqxyvEu0t6M
 qqiA==
X-Gm-Message-State: AB4q+uG/v/FY83iteD9ngZZk2oxYHQExUMnnxs4LUfptDMJA/zIqKsa4
 ZTxNx3C1DgHUV29GYZpPXlnUFMTB0SAV7ObK9pyh2Ov/uGUsyghgNCvzttcw65sSX7AJfVQpk78
 11nUEBGM=
X-Gm-Gg: AZFdTZdnHy8nhlSDv2Tjtez32BoONpVMaz2pKsCRPZbnmhIK6132F5nc9PV+1Z86cB6
 Gssu6DpFJrXu8YbXFnf2kb8uGK0fT/CIf5Mls5kh6rRWAXt+8O8r/98iaRwiUwt8riWmHTpVngN
 0lfRKfnJLqClavauE7d7NkFVoIqU3csugCfJLtYqgVMMW/8rL19LcqI6GfIyUCl4udjAzjwmT4D
 1oymhpUhb6Imxcpi4NifRzzG97K/rcpXx3XBo9Pyp02SYEbeBv9KE24nVNIziteoaNm16RTHiTe
 mtJFvNfZtKufjLty3thv0TASj6DImyxOimMBS/KbQISpXqB9t4PUJ3kkE/+ztw9NSmdqXpZwcdQ
 8kvAJvghaTlw/NSIQoqGjqg9J82eGuGIW8hJ4HGGGgWLf1Q0EwFcmcl6a9XOCPa/VJr1w4Pvaje
 00Q6LodcXSGvYWMxYoKjjy0+4fUhR4b4Di/2X5gYoJSko0yUKKgfthsia+515NU1pspPvQvjX6u
 BQ3/LVDpF+aEb9N0WZSX15zromENrqBlwbFlZFD7hICjfMNEEvwskjYa7LISgBpRVTOOWkTqw5v
 ABWke7u0U9d+QOB7sDnZQPCU6aW5LkHBkWq4Y9KJIvPLXXbIZng2fQ2atDVtjMDYoe6dxcinSu5
 oRs7JpUiDw6zG6uQs5/DYAQSJSFpqRDOuHDCENjR52yVp4Tj/RTGxYxhtmgCDITzvY0qH7duBjc
 g=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id
 5b1f17b1804b1-4bdcf8b92e8mr285776725e9.10.1798380490062; 
 Sun, 27 Dec 2026 06:08:10 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:09 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:32 +0100
Message-ID: <20261227140751.651369-7-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 06/24] linux, uboot,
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
