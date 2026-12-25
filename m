Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA05606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Hj2pw0c1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jHT6IfTx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A2F280DA6;
	Fri, 25 Dec 2026 17:34:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uspccjcI_Mfn; Fri, 25 Dec 2026 17:34:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E43EA80DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220074;
	b=GprUWUL0zs/7Y6yoJO8170eK10bTfioJttGKhLG57U9OvA5w6x1Ns1dhJ4EjYT2oxvGC
	 8g+Wo1opGgCVfm43DiKcRhRsUBlfnUXoP34hpo0NeURiriPCmN3tCZ07GKNo++AZ6uE+6
	 xzEqJgmiuuS7eooVaL+SRqR2fz2D3JP8lbIqsp7Va5x+NW7O8Ypmp0ic231GOEjdvDEtp
	 9ETMomsISC8VSEiu1gFA6SrY1dL0/XqH1Cw2SB66Vu4V7IITpREb++VnjejbRxq+Iq6Nk
	 imWnd0TpsR31/komHmn/2SxF/Ze7iM2QSMK4I65BNLo4QjZX6+/RKnKlEOoTCJ5b4/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220074;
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
	b=NzncqVNIoUyi2wx6P17hn+9cvxtKR+FUwJj4klkUPpkD18E/SiNZBYmhDc9kZdTElhOz
	 KshuxFTw/cHsY7Z3QCuW3EA66ofaKqN7jrEIetxY0Wt2fM+Hjei2EmdF+2+pLNUB8y38r
	 sdtdxvQUpIrWa/AoCHSxZ3lm4OPGkvs/rgQEDd2EGoDMlUQDOs9GxMo74/InjM6G5EubK
	 DKC6KSECga+YaU1io2QfQqOSOtOSLZzX1BwtHJGTCoq+GykKEKpq217skSxDEWBcf9dXd
	 /XB1jiiTNZp3kHJ+oUaIsWnYCjLu6bxiMjnZ78nlevMmrsyMuP/6sCCkjVELBIrRnXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220074;
	bh=Urz9nhMIXKL7D0urnzNU/ReLHwZlwukeHgXsvGGfrBs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hj2pw0c1yWH2wWorAi2yD1D8y3k2XsrrhLeaY4ObK7ou5MQ7LXOcb3BA67WQnbKXP
	 sXd4u9LmRN7QRJNp/KffsjamgwH/L2roWqVsDmtcIZdMmHvyjbDSuV1hbagjsI/KF9
	 7ID4BfaYCp4MB4I7C6mQ+J/HXhEJYcxsxWg3gyD8MhbBvQ76NcKKU6F7pnOqol+24/
	 ia7w/DFkaosjxQ2XHA6U/QBDgv3N6s997wCBxuoxczh27pLzxS9RUHyzbOzv0m7P9s
	 Uo58rIDyqFEtdJUg58LWDO4sTXdArsy7qZspP60Bbxu4E7t7HjhHdNQoHzVevaSaJu
	 pMaqoMzjgJ8Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E43EA80DD1;
	Fri, 25 Dec 2026 17:34:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A109389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48D1C60608
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UdpaA_LuE0dJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E27556064D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=jHT6IfTx
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E27556064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:25 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so25681855e9.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220063; x=1798824863;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=jHT6IfTxyJjPfjB0C52GRFcgHAkfXCcdCaRH6wsVJIfJUL0GkuAtkxcvor3+gHRbCi
 QLKKrYfEJXb3HNC/nVn1dKcPW5449sNcrCJsjx/VQjHaNZZhTf/l0W10ITKELiXWRuUE
 ncA5qcpgzdEuUagVm5oZNEtSBkpzS0SiMQS3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220063; x=1798824863;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DTQC8Z+RFCPK0rKeXw2s7MdYagAzPgVB6WZxPegN+GA=;
 b=TtT246RysJb8bkfD53JQwZOTYucQMdomQUvPpi3jrBDYQjOufXiCDqUwxr7BD46rkz
 npoDvqrlHzmI9XOrj+8q6AXPOq/VK2sk0QpavKadVLdeGyVTUPpmFN0pgoraIUcCbynP
 kd+nSg0lA3RfSMYVLuaoQUS6Q8N8jbKGMBv7TB7JpISn4V54RVn+vW4f45W9EYoZAQRM
 VnaJ/2bCiO5bJIXdDDVj76MdFO8VRFltPfGg6xfHngwCNfQA/EBGJnVMQ6huTFMeh2sO
 5syJC4XrJujchqyuQURl2UWT5jky3kWda+doIQZ/kCLfxOXD4oMVD6rl4Ux+Om6E9kqm
 W0Aw==
X-Gm-Message-State: AB4q+uGW7zIxzEsqxw+IGtjls64Sask571mZnUotJ1wS7u37LVZUDVXK
 YyitYGEliR3Rnf1FbTeF1HPQGI+M2yIdMu2bZLMdzRYAR174tHQJJd3nV+FV2NBy+qi4emG5Aw5
 KvyqBHNY=
X-Gm-Gg: AZFdTZdIbA9DK38/LYm3/Y3Qtoc7MnaORQWZCvRAGVpYxCtYqlY6axDdpJItnZHxb8W
 hU2WlqShMb+/mcqKG6jbyGBFxhifjOn3CZHnCF+XbI92Noj7k8fXq5DwSPqnGuznf+uOIKeAlg6
 OrdwZOCHDm4nHwwuc6Faa0RUqK9VFgM1ysfNKBAqL9GEnbv8XJ4Cgsq//EQkVF9UNHaG411LEPD
 w2uxDqolFUEoPteq6kDaDE82VGjNVseX5lQcHpucmYUHdJDuyx79AkwFhShlq4eBhGCTqYCTQga
 vO3sRFPau+N8NGT8VN9fiyt/3JgwWE61QK3vB9VbIZ05Xpvo9kmw8wC9hGyRM4Pt0g2YqqCCpRo
 W04XbTwy5BTk+mhpOn5lOJu0/Mx0UwXwq/BBWFOm8x1JpiIiPW2D/O4Ywtc4632JFq3tzEAwc4U
 cvdaNiM2Aq3fkXafPYAlTtqGoMswjj1WshX2h2yRdaT0bW51HWwuowOxf4ItWckxMNbdi3hGrfQ
 wqgPjMayPFKOJoUzR/0dJkRtOTZfWEPAsAoElyOENwo/1qhlDqqqlftfnMFhCe5vLCAOAtDLDA9
 97kCrb754EKLkrgFH/VJQ48pzNYhCaNQKcMmzcDN8xwfOU9sxvcoht6D845NMtprq1yaD43dX7H
 PwF5uhUaReXyx3C3BPtXVIsk7S+3UBBjk2efsnSL74BqxA9p1A2KVp6oQHNiVs+H5CYm+XV1qgw
 6m5uFmQvj4zadznkTh4A==
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bdcf8bfbb0mr229033745e9.16.1798220063493; 
 Fri, 25 Dec 2026 09:34:23 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:22 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:51 +0100
Message-ID: <20261225173408.3993363-7-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 06/22] linux, uboot,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
