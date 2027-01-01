Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8DB606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dp0PjVeU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E313608A0;
	Fri,  1 Jan 2027 11:18:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1VjSbArjVVvI; Fri,  1 Jan 2027 11:18:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CC6A360727
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798802294;
	b=kiH7hUqxL7q3VK8pPGt+6EmRatz8EkT+KamR7tD2xxMZj91dMY+MfKVJlqyfn+xtf6My
	 jyl//eoDiS360OpNhkNE9oNQDhRVXpIqKpP+G7npPLD+Cb6dFFncx9wYhCUjPPuvtup8Y
	 v/4ck2kn/HLgrz8cKaogjGLeo+mjAP161mzbFY6W10gddRP6A9uydAS2ot01rXLYJebSI
	 vmDltBLb2yfn49g2vdHJTGosr8QrPQ7MMlGFiimkqxvsyyPisdjtpb2W2hfQ26jDqG/o5
	 F8z0uH8hvCmt0EALegV91Nv+7Iv6FDnulzWRjJf674uUd7ckJ/EJpql4fQ8gxtN3Opg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798802294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=WQN+ENiha91ziM9nwDyy47tviqbNn1bPES2oOqPbfCg=;
	b=XNcygh/TxBFPUPcwyLX1JsAY71J7NtFaMqKxpB5tGPYgaw1o5PReAlVM5MRiaenha/Ji
	 AMHltHhKJVonzSeR8iF7oE7nSIlcs9WXMW/VJQkJ3ZYyqFUjZZDoLYzV0u/oIxDuQ5T/C
	 NXXn+3X+6QNBRCG/ULMfKPWhTB3h6oDiNyQC188451pOKHSdCgcI9hvkVz8zlfZ9MTbtq
	 cRap/+CaSYOW/r8IIgmjA8xW4SC9BZjXq45bSJg/gaFFbHeUA22XyoskT1tDXvJ8YN9Se
	 LA0wSJQ0zOKicOfhVkCXWcrXrCgTWpzFPzTUbh7ooWCWvZiAXwDZnSPbMunEPSH4hqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798802294;
	bh=WQN+ENiha91ziM9nwDyy47tviqbNn1bPES2oOqPbfCg=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=dp0PjVeU4hH7LmSaBimHqSJIbMFnFaD7ZRfoL8B4MS7QumVnPqMg3PwrAK6kqvNQ+
	 tKP3KxHmv0PnHGObtsI5IThfYYYDds4+1TXIt69le7je3OD27tey0JplkIBNIfGni4
	 5WzLwcTiPggtdsAZrLFQ4lkjnQwL6ESFZMlyAfLtgEdg9D+BYp7nOxJy28hSQHnz5x
	 FlsFl+a+37JK0mZaMPEYX8GR/vsFjP8d0XPRSuVn9E7LiJmyB4m59DPhDPkl+V0yyU
	 9NaqlhYcdY/D0j3aW0xa2g2ECMq2m1kTJ2JctPjSp5Gy/5WJ5vAsPdccRR7roP6vo2
	 HLtk3RjfgThWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC6A360727;
	Fri,  1 Jan 2027 11:18:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D6C31DC7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC4BE40692
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KOVcuJjstYF for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 28BF54068F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 28BF54068F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 06C811A03A0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C53B8608D0;
 Fri,  1 Jan 2027 11:18:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7789D1155006C; Fri, 01 Jan 2027 12:18:05 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Fri,  1 Jan 2027 12:17:57 +0100
Message-ID: <20270101111758.973766-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/gcc: force -O1 for target libs on ARM
 Thumb2 with uClinux
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When building for an ARM Thumb2 no-MMU/uClinux target with
BR2_OPTIMIZE_0, building libgcc fails with:

  ../../../libgcc/libgcc2.c:3011:1: error: r7 cannot be used in 'asm' here

The CLEAR_INSN_CACHE() implementation in gcc/config/arm/uclinux-eabi.h
uses register r7 in inline asm for the sys_cacheflush syscall number. In
Thumb2 mode, r7 is the hard frame pointer, and at -O0 the frame pointer
is not omitted, which triggers the error in IRA.

This affects GCC 14, 15 and 16, as the macro is unchanged in all these
versions. Fix it by forcing -O1 for target libraries when building for
ARM Thumb2 uClinux with BR2_OPTIMIZE_0, which allows the frame pointer
to be omitted. This applies to both gcc-initial and gcc-final.

This problem also exists in GCC 14, and therefore affects the 2025.02.x
LTS branch, so this fix should be backported there.

Fixes: https://autobuild.buildroot.org/results/5b63d5e170881e621369a5485e14ad0ae8be4d3c/
Fixes: https://autobuild.buildroot.org/results/149c50848392d5a6cb407e066f56dd94b0110dbf/
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/gcc/gcc.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/gcc/gcc.mk b/package/gcc/gcc.mk
index c183bf8848..ceb77c5f49 100644
--- a/package/gcc/gcc.mk
+++ b/package/gcc/gcc.mk
@@ -114,6 +114,14 @@ ifeq ($(BR2_ENABLE_DEBUG),y)
 GCC_COMMON_TARGET_CFLAGS += -Wno-error
 endif
 
+# On ARM Thumb2 with uClinux, libgcc's __clear_cache uses register r7 in
+# inline asm, but r7 is the frame pointer, which is kept at -O0. Force -O1
+# for target libraries so that the frame pointer can be omitted.
+ifeq ($(BR2_ARM_INSTRUCTIONS_THUMB2):$(BR2_BINFMT_FLAT):$(BR2_OPTIMIZE_0),y:y:y)
+GCC_COMMON_TARGET_CFLAGS += -O1
+GCC_COMMON_TARGET_CXXFLAGS += -O1
+endif
+
 # Propagate options used for target software building to GCC target libs
 HOST_GCC_COMMON_CONF_ENV += CFLAGS_FOR_TARGET="$(GCC_COMMON_TARGET_CFLAGS)"
 HOST_GCC_COMMON_CONF_ENV += CXXFLAGS_FOR_TARGET="$(GCC_COMMON_TARGET_CXXFLAGS)"
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
