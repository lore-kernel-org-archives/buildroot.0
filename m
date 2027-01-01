Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BCF606A68E
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i/dCi/wC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 213CA4033D;
	Fri,  1 Jan 2027 11:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cyPNPes3WZPv; Fri,  1 Jan 2027 11:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 262294034C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798803795;
	b=NNbL4yQMpwKAwG7x9UzC9Cb9UlwVzdzmQns+DZHRqIJs4hGENGzsYQ7+x+s8oWdemN+z
	 NI1ia5TwFUpeoWhlp55Hprgf7tOBAOt5swk9GbW89rgRcstNk1k5BTwi94YzFziNp/Fp+
	 GV3Ee2h7sS17cLcSH6gMIDl3DLU7RHy1ze8w3P3t/PMG+B6FuT3jZCroEtepWgbpQV0z9
	 BVqfPn61MY643SnyRhFmz/ocJs2AoLFACKnzOl3gogea9XWpgy7AzNROyDg9ZawY7kNyq
	 z46OPw4nAQMapeCOpaGVQTePIUyX0DBKy4JWbj5hfAfB/J5A+518TblrMWqIj6qwgyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798803795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=xrMRQcF+xk9q8xffE4SSe7yYmu1rt1tAclnJgFRsO1E=;
	b=e+u1CtHvDMF83tFXWhCvHeyu/g++hOz3jIDBlusufhMROu/WZJWxJ4BKs4NRaXWk+PaW
	 e06c3UnpLXOGPZXfcz9hyD+p8LQoMcLl3TwHRAc5gxJ7+sweFkvS4gG3l0I/djZccPGNQ
	 NT9i5POfbYhvenc1HUFZK9/cfPXOiEtuFRgf2wgfPJImBhk8e5vXqwyNtwAtr7ZNLPOwO
	 EIWzdlbeSwrIyMthzPdfEL8IQCHaZuw8lGjR1hG+m1d5SjxjwrOvJu1Az/gFYRhjxztsF
	 cTTHkBWdMgztHhdKzFCB/pFCYpvOW2X0IKfQrT2J3HsF/kJg2HjqOTJNmRSW3Bo2nBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798803795;
	bh=xrMRQcF+xk9q8xffE4SSe7yYmu1rt1tAclnJgFRsO1E=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=i/dCi/wC/HqiKVMKYvDjhwcwzx2/JAEtVWZV+noNHIiBvfnnL7oWXN8RFas8JpFlq
	 mPyqrwEUkTAyB+Yb7qWYBWqn9VDDSKOymlajvaNBMSRCq0U0vRH0J9Eww5JwrkBpGz
	 A6RLUK7ANqZfFJ+PUBnir8hrw0UtHd1r2S4M5rfYIY1oDiavU8zcg//UvdTZ9xOlis
	 s8HdHGouQzKDc4ESh0ElWhXagwJPUSToF86T9d35CDzImvyGBwEw5RNp+mB4jXKNOZ
	 H5qes8QAqUm3zglv3YqLWaC43ljz8g5e7mpW3aIiBw/dz+GN0B3JD+eL1kgn514TXO
	 V7YV0MhBEFATQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 262294034C;
	Fri,  1 Jan 2027 11:43:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 558E0DC7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:43:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 455FF80B42
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CinOpsaJZ8wV for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A3C2E80AD1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A3C2E80AD1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:43:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3BA6E4E40511
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:43:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E6D6F608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:43:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 11A8311550051; Fri, 01 Jan 2027 12:43:07 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 12:43:02 +0100
Message-ID: <20270101114303.1060393-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/uboot-tools: force -O1 when
 BR2_OPTIMIZE_0 is enabled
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

When BR2_OPTIMIZE_0 is enabled, the target uboot-tools package fails
at link time with errors such as:

  image-host.c:(.text+0x80e): undefined reference to `image_get_checksum_algo'
  image-host.c:(.text+0x102d): undefined reference to `image_get_cipher_algo'
  image-fit.c:(.text+0x1c72): undefined reference to `fit_image_decrypt_data'
  hash.c:(.text+0x379): undefined reference to `sm3_init'

The problem is that under certain configurations (like
CONFIG_FIT_CIPHER/CONFIG_TOOLS_LIBCRYPTO disabled), some static U-Boot
functions, like fit_image_setup_cipher() are compiled in, even though
they call functions like image_get_cipher_algo() that are not compiled
in, hence the undefined reference issue.

But fit_image_setup_cipher() is called in a code path that cannot be
reached if CONFIG_FIT_CIPHER/CONFIG_TOOLS_LIBCRYPTO is
disabled. U-Boot relies on the compiler removing unused static
functions at -O1+ to drop them; at -O0 GCC keeps them, so their
references to unlinked symbols remain and the link fails.

We've tried fixing this in U-Boot directly, and requires some fairly
invasive changes, and we are quite convinced that they would be
rejected by U-Boot upstream, with the argument that we shouldn't be
overriding the default optimization level used by U-Boot build system.

Therefore, we force -O1 for uboot-tools when BR2_OPTIMIZE_0 is
selected, so that GCC eliminates these unused static functions.

Fixes: https://autobuild.buildroot.org/results/1c49987aa795e11e4039f55c9366befc277da313/
Fixes: https://autobuild.buildroot.org/results/fa2545c1f15fcb401c067061e0a6d43cb0d3448d/
Fixes: https://autobuild.buildroot.org/results/c3e4cb442c4ecca672953a406034f8f00696a098/
Fixes: https://autobuild.buildroot.org/results/de1c8f850eb904e02918affdfe2a0db511955966/
Fixes: https://autobuild.buildroot.org/results/88955b6b679059e5930ae3782f639048898fb70a/
Fixes: https://autobuild.buildroot.org/results/29bd5fbb83a4a2b2857fba9297a4809193b4b349/
Fixes: 14a0169714cd5c35be40faadc066412f144bc1a6 ("package/uboot-tools: Bump to version 2025.10")
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/uboot-tools/uboot-tools.mk | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/package/uboot-tools/uboot-tools.mk b/package/uboot-tools/uboot-tools.mk
index 367cb35ed9..254b020046 100644
--- a/package/uboot-tools/uboot-tools.mk
+++ b/package/uboot-tools/uboot-tools.mk
@@ -42,8 +42,17 @@ define UBOOT_TOOLS_CONFIGURE_CMDS
 	touch $(@D)/include/asm/linkage.h
 endef
 
+UBOOT_TOOLS_CFLAGS = $(TARGET_CFLAGS)
+
+# At -O0, GCC emits unused static functions referencing symbols only
+# linked when FIT/crypto/SM3 support is enabled. Force -O1 so they are
+# eliminated.
+ifeq ($(BR2_OPTIMIZE_0),y)
+UBOOT_TOOLS_CFLAGS += -O1
+endif
+
 UBOOT_TOOLS_MAKE_OPTS = CROSS_COMPILE="$(TARGET_CROSS)" \
-	CFLAGS="$(TARGET_CFLAGS)" \
+	CFLAGS="$(UBOOT_TOOLS_CFLAGS)" \
 	LDFLAGS="$(TARGET_LDFLAGS)" \
 	HOSTCFLAGS="$(HOST_CFLAGS)" \
 	STRIP=$(TARGET_STRIP)
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
