Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D649B606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O+Z01bYL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A38E606A7;
	Fri,  1 Jan 2027 16:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2q2JGlFZrM9o; Fri,  1 Jan 2027 16:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8772460882
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798819854;
	b=dYxeXW+wRh/VxmjenbZxFzMUjxF+rWAqyRGJ14u4YD1DYUl11yoXTplnuiB1gRYb6riJ
	 uADTdx1638ZFWtrF0kc5accux0y5ItFwh+nCupAuqe5j2xIOLhNYmx3iJnkVzqNgiUXjz
	 t21DKwao9QXRghOfs/kMIa7MaTfbrOn3NsIOu4rd2UgA14TdStjRewRbEHg8dMtX0Md7z
	 dATqtmuB3ynjoFtOsdrHS67G2LODOs7RyGdizlNkyygtKZ5i+KePd+3bYGzVljIRbtdXC
	 o3BTLiQeqO0dx9RR7AqXEWMHC4cG/uKshOPlmQEfDth5t9w8h+UfD/penXourw3MsQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798819854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=xE1cx5e8RqBgygcbjTMC3+FkszBQgfdHPZDxtwYRbc0=;
	b=s0PrwfPooR7N+xs5cuLLc4rH8JEG+68cw5UhKcH0eHoX60mZ70G4JpK6Raz3BU1yBG2c
	 KdBhRMhsdFlvxnpQJ2U/TMgYKc9L2qwW/zGxBOyfrv+trjEYWwoAefPcR+gZ2R246GfKH
	 9eJddIoLLPmVMvGOH0vhRTScJEPVgTnG8/0zzsAoWnV9elisU+Gc6bkvKllwzeBvaW0nK
	 82kRb8/h2Z9xSDVSJeuFmqYz43jp+u2RyHnkXrZ0N7XFY6n0T5HhAKVqUxNKmFUO6lMBm
	 214yrG2c/5uF0luTk2AmOXEYHwROOJr6L0ukpVPww3htkEHtyEF3fQHtbnQnlXGvapQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798819854;
	bh=xE1cx5e8RqBgygcbjTMC3+FkszBQgfdHPZDxtwYRbc0=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=O+Z01bYLpBB8Ka5qDZzZfm7cO9x0m3i42Mge6zZXkEa7F3Ca2oXJ1EnUS6yvswZLv
	 srI29HJR+NhNjClW7d+yeHSXYRQ6/m8pZJIqofyv8+J4aTmDitCSX/MjrwTSTkTpAj
	 N7gqIDtrCy+AZaN6vb8ksdMjWU4jhhNHQdqyyZGckoRWZ0y1lxm2mm8KTrol8Y8Mwc
	 nJCL0dReATmr1dT8Hr848vHnfb8jSdwrkWDwNP2WlXGLF+tfSBxLE6IwufbSQHRlOS
	 7S8nZ/Auqtxgy3zTHJUOIn0YyCknhTVuPJ7MDgjBRLXJ9zfcaw8DV4gnvEbZTEFdyJ
	 bWoxH9WqspY0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8772460882;
	Fri,  1 Jan 2027 16:10:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD232960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9F06F80BFF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AxGENAst-t0z for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CB0C880BE5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB0C880BE5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:10:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E07E3C63441
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:10:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CDBA7608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:10:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0B21D11550051; Fri, 01 Jan 2027 17:10:46 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 17:10:44 +0100
Message-ID: <20270101161045.1278023-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] boot/grub2: disable on ARM Thumb-1
 configurations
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

grub2 2.16 fails to build on 32-bit ARM Thumb-1 configurations. GRUB
links its bootloader with -nostdlib and relies on its own compiler
runtime, but grub-core/kern/arm/compiler-rt.S does not provide the
Thumb-1 switch table helpers (__gnu_thumb1_case_uqi, _uhi, _sqi and
_shi), and grub-core/kern/compiler-rt.c only provides __clzsi2 and
__clzdi2 for MIPS, RISC-V and SPARC, not ARM. This results in
unresolved symbols when generating moddep.lst, for example:

  __gnu_thumb1_case_uqi in normal is not defined
  __clzdi2 in scsi is not defined
  __clzsi2 in zstd is not defined

Since supporting Thumb-1 is not very relevant for upstream Grub, we
exclude BR2_ARM_INSTRUCTIONS_THUMB from
BR2_TARGET_GRUB2_ARCH_SUPPORTS.

Fixes: https://autobuild.buildroot.org/results/17e9d587fc859cf7f74185a624dc20c27f5b6c40/
Fixes: 273a27804a18c5e232907d5ef6bd01957cf090d7 ("boot/grub2: enable support for arm and aarch64 targets")

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 boot/grub2/Config.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/boot/grub2/Config.in b/boot/grub2/Config.in
index 8cd56cad00..85c7308115 100644
--- a/boot/grub2/Config.in
+++ b/boot/grub2/Config.in
@@ -2,7 +2,7 @@ config BR2_TARGET_GRUB2_ARCH_SUPPORTS
 	bool
 	default y if BR2_i386
 	default y if BR2_x86_64
-	default y if BR2_arm
+	default y if BR2_arm && !BR2_ARM_INSTRUCTIONS_THUMB
 	default y if BR2_aarch64
 	default y if BR2_RISCV_64
 	default y if BR2_loongarch64
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
