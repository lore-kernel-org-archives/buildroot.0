Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A5E606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fD7yFNq5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1JDdlzh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDFDB821E0;
	Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id unVHNwwR3hgh; Wed, 16 Dec 2026 13:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D49F4821B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427714;
	b=OzW5bYtAVl+Wb5P4Cwo2ZeaTcIV/uo7X8683TwdDxnnTh6fR/LEdfLNNTZV0ScndibsW
	 h7wraZ14ypA63ttNtMQIjcVg29C+UqtnRX9+jkp+7YBCats/zhQW0LIR2drah1cFwqQmn
	 1e7a9YKx+z6OVm3xfIAU7j/nqx+y7DAz17Lw/Ds+x63KdZL399ViyvPFjwiuewlFd47Wg
	 VXNRc+ZaEuCIUvokosFySso32BI38BlaDiiEPIGQtRbdqmqO2BCWENASLa2hrvB7yfDjT
	 7Y+Gc4dCgcanJCA1mlgAJ11/eHGB2/s9mgmv+XBI3PDL2Zk0wpi7acSBvZWk/NKCmhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YxxrQIM/FAsYnW7sxpgG0JCZ/KX77JW+gV08Uu2NtB0=;
	b=cb38uriSorLQoTAEUIth1J5UWlOhbG7eM7/Tlq1ZUJrHZOiRCqiATQly6eCimsZAxNib
	 FHh6gioOxwnFHd3zDdDpUJOWzOfbWxH8r+otNCKEXD3YZ+rtK4SZG1SWo1/h57cOVVEvA
	 Kp6cjemv2vQVMs3w1PVcTm6tjYYgzhjoQEpMmgLEQnh/xzNJVQInzLUF9YvWrhhbGJ0TZ
	 zRPltVJcJpnZDtoLaqnBwz39FT/IKkcUh+QrwGCbYnlvdKTDOOFI343PFCNPzeRHFsIgK
	 1Dd64kMmURaJZTkNpOcfBpJllKcJCtKHmoQFO3zOtYYKclq6CwR1QzqocUBOE6d8raw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427713;
	bh=YxxrQIM/FAsYnW7sxpgG0JCZ/KX77JW+gV08Uu2NtB0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=fD7yFNq5/q7UcL9aRCpqd4cGzjwYGP3J8ex0r1Dw6+NHP9RPQO9h9lCQDTQIGt3og
	 zeVIVCTK3hVhYTCsLaTRsrrnF6i8hAmgzTdPdcHLrZYjsv4U1dPHrGZJ6vxoUqTcau
	 6M1AYKi5vff5Nl34UCd2b7AZgHEQZBbJx+d109SWdnC+e+gsZDrk4gk/U0JlEsRXmv
	 Dmmqys3GfSmuv+tsNVy7/EjBugWYdB/x/TW6lxkS6FJR9/2q+go6MAVHjxSvux7ZNx
	 zwrZxS0HuJEPiUd4X2WWd8/NlVmiQp2zZn0Gt5n+YdIHWJBBTBZypwMNw6oWEtNp7w
	 b0CMrlkcO7UFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D49F4821B7;
	Wed, 16 Dec 2026 13:28:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 01396372
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F31BF40B1B
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4HPjWbOkttDJ for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B90840AC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=F1JDdlzh
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B90840AC9
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:29 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso12296365e9.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427708; x=1798032508; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AO7XgjBIT4oLlBEGhDqA63fDL5T5WuBPuUVoom27LZc=;
 b=F1JDdlzh8AufgVrRNdBvnHpevDzOEv7Mjiul7aF7ol37MHeuOS+DS2GNHNX9WWKuUZ
 bahgMlYuNiMpemUNyAveS3yXbkgbiFlXwl5PbBMs0kGM9uI5Wnrkr+Fa/Es67iIDtpgg
 V4/SAHgs1XTRTgAz6OIF4TW+tYA8AeQ4CvjUnixLc26CzP1+5Gw1xTnptEoeiraGPhil
 Ph5LuF1i/Lv5AFsK5BNAdgyS7S7HhZwORGzAncof0kFxsCwWqmgyiH4C4eYPFtRT3iv3
 jKEKCS60HPAkktt+ZoJOaMSdcNnKeCOjcyWqXROrmB4fAg1cISsFYZN8HdMqWJYydwrl
 EzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427708; x=1798032508;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AO7XgjBIT4oLlBEGhDqA63fDL5T5WuBPuUVoom27LZc=;
 b=cgSvLMyaO4PNZ8MFWfvZms606f3Ifgi8m7np9W2R23/ZXgOY/OsPvsncHypNw2tFwZ
 Jh4CpvSjasPmGpQ2W39Qarhdu7RDrIy7gI8BjUxLDoKenRiyev9E3O/9XCTcVc5ihUl8
 HH7F8ekFdQ2QZTvVe5lH12mvR0AiqBeVbVkSiaf+T1rZqgFLdiSv0EOCx7eaapEyNIrw
 npXYhfdZyWIMIbqVCDNBCkW7Ib39NSqFWb3dGlDbXsdFCYgOZ2arIjEnjskEhy4JJDFG
 Y6ByG3f/kjsCxn5rDcgVChLpoYcPO2nlxvMZjddHjsspf8JQvgRJwlxUVm+5BrnkQluJ
 fygA==
X-Gm-Message-State: AB4q+uGzeVPIB4n9by4WbuTaXicW7WNZ5HGzrVFh8AgKSn8jUp7KoqeG
 gNDsCRUurUVGhbcbfy91wzzgbo8uJrq/21fuydUg24eVtKW+H7TZQvkD6ds2TSjV
X-Gm-Gg: AZFdTZcBTA4h9PJ/PoVzzAAv0HY0xHtJqkpAYR9bsVXSN82DARNAiO9iiE2dCdyKHLf
 tdPmzv8x/dqRuf8x25CZvYMbQYJEznJaxPRqnA9yvFEgafBGxKPsB3hgNANQdgm/4rmNpdckN3a
 eQIo6JFQIXbhTDi/b/k9u4b+PAkr41EWfeNWmM1O9dGlNmW0K5tsli/CBxBE0R2kRfQANGma09H
 +gW4I5K7AybK6nptvAdTAc0ATPBX5c0wNaxjA2/FMTxVVM0R5C5fYVlc++hki1gYVs9DSNEprOV
 iqK6RKgtZX2h9JNz0EOKgDB2x9uMN8vmhrsL7NdaOpPp2/uoLpR2qMVN8jDQuIonOkWzHb+K5mf
 sYwRA6hxpEMv5J+nVjCjV1UnNdih7yJABdlUv6e8qMMFnDS9CuwyNPQIYy+6CaSZkKkeXP4Tlvc
 oaEt8L3XJrTSL+R0UEZgid8ZThZCNNKn7NAQlUlCD2GR6yVTFwC3N/6V6Hhy//k/YziJKnWpFQp
 ywNS3J/fJO2ZdDEEROa0yvF+XBWFV/n/E/uR0ecahd0Hzg8ScKWvHMQy4PYzBCQXfZgXFBJXmVr
 PPKAkNLx3rBEuKNM64lq3U4A6YwaQ4F6hKULwnhkMHSs5Y2xhynM3zy89xic7dAk9Krp05DO
X-Received: by 2002:a05:600c:198a:b0:4bd:812a:56e with SMTP id
 5b1f17b1804b1-4bd92c72be7mr54331965e9.4.1797427707855; 
 Wed, 16 Dec 2026 05:28:27 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:20 +0100
Message-ID: <20261216132823.2581281-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/6] fs/ext2: add options to build verity tree
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

Like squashfs, build a verity hash tree for the ext2/3/4 root
filesystem. fs/common.mk already has the hook: add the options that
enable it.

This allows a read-only ext4 root filesystem checked by dm-verity, for
systems that want ext4 rather than squashfs.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

 fs/ext2/Config.in | 29 +++++++++++++++++++++++++++++
 fs/ext2/ext2.mk   |  4 ++++
 2 files changed, 33 insertions(+)

diff --git a/fs/ext2/Config.in b/fs/ext2/Config.in
index c50f22626a..7c0feaab62 100644
--- a/fs/ext2/Config.in
+++ b/fs/ext2/Config.in
@@ -92,6 +92,35 @@ config BR2_TARGET_ROOTFS_EXT2_MKFS_OPTIONS
 	  option: using it may make the filesystem unreadable by
 	  U-Boot.
 
+config BR2_TARGET_ROOTFS_EXT2_VERITY
+	bool "create verity hash data for root filesystem"
+	select BR2_PACKAGE_HOST_CRYPTSETUP
+	help
+	  Create verity hash tree for the root filesystem. This allows
+	  setting up a dm-verity device for the root filesystem, to
+	  ensure data integrity. The root hash must be provided from a
+	  trusted source, or with a kernel-verifiable signature.
+
+	  The dm-verity device is read-only, so the filesystem must be
+	  mounted read-only. Its block size is the verity data block
+	  size, 4096 bytes by default: the filesystem block size must
+	  not be smaller. mke2fs uses 1024 bytes on small filesystems,
+	  so add "-b 4096" to the mke2fs options.
+
+	  The verity hash image will be called rootfs.ext2.verity,
+	  with the root hash in rootfs.ext2.verity.root-hash.
+
+if BR2_TARGET_ROOTFS_EXT2_VERITY
+
+config BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS
+	string "Additional arguments for veritysetup"
+	help
+	  Additional arguments for the "veritysetup format" call. Use
+	  this if you want to set options, e.g. the hash algorithm,
+	  instead of using defaults.
+
+endif # BR2_TARGET_ROOTFS_EXT2_VERITY
+
 choice
 	prompt "Compression method"
 	default BR2_TARGET_ROOTFS_EXT2_NONE
diff --git a/fs/ext2/ext2.mk b/fs/ext2/ext2.mk
index 89e0e7b9b3..da30218278 100644
--- a/fs/ext2/ext2.mk
+++ b/fs/ext2/ext2.mk
@@ -26,6 +26,10 @@ ROOTFS_EXT2_OPTS = \
 
 ROOTFS_EXT2_DEPENDENCIES = host-e2fsprogs
 
+ifeq ($(BR2_TARGET_ROOTFS_EXT2_VERITY),y)
+ROOTFS_EXT2_VERITY_EXTRA_ARGS = $(call qstrip,$(BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS))
+endif
+
 define ROOTFS_EXT2_CMD
 	rm -f $@
 	$(HOST_DIR)/sbin/mkfs.ext$(BR2_TARGET_ROOTFS_EXT2_GEN) $(ROOTFS_EXT2_OPTS) $@ \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
