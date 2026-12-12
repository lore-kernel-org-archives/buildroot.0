Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0037606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 20:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WkpDwoqK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65BF660631;
	Sat, 12 Dec 2026 20:30:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWmS6E5pOwxY; Sat, 12 Dec 2026 20:30:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 96F126069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797107403;
	b=NCmyCbug/5L1i3boNNXc1qAPGr8Ldn5RlPB4veZ0d6djVhF0TESTiLBypemkA40hYOLB
	 QbyUjrtmPJ4tjgAiRpGtZbI/UVtIGfeUU3w1OKUhY0x+Y4NPKeFVUbm4ayUnmuJ0EEFX6
	 7prqTnRBqUgYyRQhIKj4mwoqF8Q98UUxeUBI1DxkBZf1CrSc37G6HkOm6UOI10+ttbWDX
	 p57LLxh1cU4QsWrrqzMgXh+6tdLX1OfmiHEibcm/pwnjMwtIFQRFT+sCFtppViYq21rTx
	 daFkF+BelUUgeKCT5754LDJk6+IMVZzFarHjQqV6/JBLxpB3UmAKPM5fcVz67yDmZLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797107403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LiKKE1uJIxxlRrb/cOkgtXTXdL/H1nJcVYE5vOKimQI=;
	b=KF4aoK80XUado4WbixDyKHPMya1tNLyRpJGW4Pru0M3i3DB4tMwGt3J62ZrXYgvZn+YM
	 4xWxzMZyCGl+o1ipN9oMsrm4mWoE/jazicAklfzp9jRKTb+eDWFbZdNf8fB1IjDZWrzZ/
	 OOIQ2IHoz7xs4f6NxVebVMpu1Xl7CQA0cDEF0Fkj9Uwfu5o7jcPRV3TZvpfua7/HRZU9+
	 Mrc3k/Srisufng0EsO1CReq+PReNsOH3mEQ8vhdKIJE3oEPi3B1THGWXhKaKpLC5nPo+R
	 jOFwyP8vAsY3/DHY6s4YDutFx/sUKKaeK+UFsLQElmqc3lF3bhp6ji+W/P8+L8XlyvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797107403;
	bh=LiKKE1uJIxxlRrb/cOkgtXTXdL/H1nJcVYE5vOKimQI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=WkpDwoqKBLbADW4tnCql/liLEq06o5qu3Hh7QRyz0fn6e+DMYhyCtMfDZDqkW4jFz
	 t5Z8X5v5lr9lVCrIFIrSVnVe7DBSSvYpItchoYmll4mKWhlKVtb4sRmEe7J4DW6XVW
	 MF8AcJeDTrLxHleV/8xcAqmcVLvZTiBNsyAdEVF3QRO7H2XZI0Uxq0jh4wKW3Q9YAC
	 G/iWPhJfKSQ6mkM2s44z0Swwz9IF5yV45o7jJ+edxygmdbV4ecIBRpsyZttDNzDooi
	 Jlhx+p0bdnKkt9YZ3kl7FSNSTd60DlOelxHY7oRYSAUocGaq8ieM16wJ95mL5H4RUc
	 3jHrNdMMjka4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96F126069F;
	Sat, 12 Dec 2026 20:30:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30E1C2DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 225978112F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fwcLinczVXA3 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 20:30:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FFC58105C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FFC58105C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 20:30:00 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A66D12C856C9;
 Sat, 12 Dec 2026 21:29:58 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 12 Dec 2026 21:29:36 +0100
Message-ID: <20261212202938.17878-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] boot/grub2: honour BR2_SYSTEM_ENABLE_NLS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

grub defaulted to NLS enabled, even if the global buildroot option
disabled NLS. This installed ~6.3MB of message catalogue data onto
the target if BR2_TARGET_GRUB2_INSTALL_TOOLS=y was set.
Pass --enable-nls/--disable-nls according to the buildroot global
NLS setting.
Also add $(TARGET_NLS_DEPENDENCIES) to grub's dependencies now.

Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/60
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 boot/grub2/grub2.mk | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/boot/grub2/grub2.mk b/boot/grub2/grub2.mk
index d34415d467..9edd5dd92e 100644
--- a/boot/grub2/grub2.mk
+++ b/boot/grub2/grub2.mk
@@ -19,6 +19,7 @@ GRUB2_INSTALL_IMAGES = YES
 # 0002-Revert-configure-Print-a-more-helpful-error-if-autoc.patch
 # Target grub2 package doesn't use autotools-package
 GRUB2_DEPENDENCIES += host-automake host-autoconf host-libtool host-pkgconf
+GRUB2_DEPENDENCIES += $(TARGET_NLS_DEPENDENCIES)
 HOST_GRUB2_AUTORECONF = YES
 HOST_GRUB2_DEPENDENCIES += host-pkgconf
 
@@ -159,7 +160,8 @@ define GRUB2_CONFIGURE_CMDS
 			ac_cv_lib_lzma_lzma_code=no \
 			--enable-device-mapper=no \
 			--enable-libzfs=no \
-			--disable-werror
+			--disable-werror \
+			$(if $(BR2_SYSTEM_ENABLE_NLS),--enable-nls,--disable-nls)
 	)
 endef
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
