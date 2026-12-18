Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AA5606A336
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K9V9BZ5D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPJTnWEp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14A93410EE;
	Fri, 18 Dec 2026 11:10:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5APENsLGQtgF; Fri, 18 Dec 2026 11:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04995410F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592257;
	b=m+KoCWh+VeWvBdo+/KCgXaDMoDrOkmJUI+pKSdYCGegavGpBqcoB98FRyhYwGDXtbOQt
	 wsb5GZtoMBRLpQIZxDEfKG/D9WUzAmbNLRxF70yOkwlVlMrK0YFSPCMtyn64UtL5ovhNp
	 jULTE4c8ChqtJvZP1ff8zciGCwJMVxsJ+F6a8TeoVYT53g6lZXqx8TzjR63dQLwyMKqNc
	 IVdXe7YV8vXNwbRh1bI3CCW7jQUQlxKCHR+ZWpO9QG5fQwsSwKalec37alUXP6B5MK7cF
	 LOLaNcFaq1tj5X9WDgeMndkw3ENZbo+/5e+4ktAmX//ZX7GkkhrP2uRXZhYIvWZDigQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eI70ESt8SaWHz8ULmXXDyGFxDgOMl8u+IO4Dtzgr69s=;
	b=LaZ89G4mavaamDHUzLb3PdRb+3bl8607bBuEfklBtofoQud6MsVefDP5ZaMp16t79Upm
	 6tBe18BGZ41AJrIo3gti866VjgTwwwRkeeSIExLuUlr+aANkEdz5s5TtWAW+vlaS+k2Rn
	 JcVmCfIuLzDcKKh/EEhwACKhANrU3T8WI4jCe/ofjyBsRykoNbJ7ebekmPI8Uwl3ebkMP
	 DWZVsZhecFhMBnrtllG4KVHlyk5xRROU/lyFShPMTED7w5VrmYHcWjJ80kz9lA5v0RlZ+
	 TCFCjSCfL3vwJ4ykGhI/AMw/grM02HMbJazCIOy5v4yHZ8yBcGka3S5PeWRSOdHfnpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797592257;
	bh=eI70ESt8SaWHz8ULmXXDyGFxDgOMl8u+IO4Dtzgr69s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=K9V9BZ5D6QAavCyNW512/sH2WvXftXCwcu1FCr0mBwBEbIEo9W22V0eTBcJMFbUx9
	 TCFUAzfvdiZAx2joy98sosVstdJpedRSLPZaxhL7VA0Un9bdOdy2701sGBvkKoV5Fr
	 tb0N89gnpRk29joVA1MQtoOZeBNdPqRoy9qhgd+H7e/fb8UkqhznA9RT/tmJ3IKRGj
	 pBQFA7CuyzQqvXjkK34I16CxLxAObPAbRlnct1MlIjjQkTElxulACO+C1xw7JccxRA
	 ZJIOu1uNHZ93JriabCeW4FSzuMD3hFque9IA80dPoXFem5LtugyWEl3NZp0dmazDiq
	 aHqtrqnIisczA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04995410F2;
	Fri, 18 Dec 2026 11:10:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 793DED7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5F85740286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OQjOGEnSmam3 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 605CE40128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JPJTnWEp
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 605CE40128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:53 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so15377095e9.2
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797592252; x=1798197052; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=muY3pmX8b92bPXV5Fli0qrGHrtCMVuojObhKsjU+XZs=;
 b=JPJTnWEp/H73oVZWFs362vkGpFQbwMxH+vLTFKYH5dSxXo4XceD+lmnPNDMROtVjeW
 6bCWh8GFgxMgRikERVDTFD251GlGLdK09eFSZc7M4cY28D1yIaRAZ2FwMnndoAszooX9
 MsxN0A0D+jLUlZA5Y1QIU6GJ9DpYM9MEkCH25Hb8InI5VrPL6tbHru1/sO1qSTjrV1of
 ozVbu8gV0VKDyP3jv7Eis+dWymXrEahN7vWTtu3oczzuNxUNaVc4nxz5DbYMxPDe7Fw5
 iFh8IQrTY6OUIkYI+rZ0dnppaq7WIXK7GG3xHNbmAiNYZuPoA5L2Q4LEjVCzqxc7zr00
 /IKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592252; x=1798197052;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=muY3pmX8b92bPXV5Fli0qrGHrtCMVuojObhKsjU+XZs=;
 b=zEGHNCfzCxmF9U3z66yvBRSn3ikoxEGCTz9HfSTtVc6JNmIckYMjdhzKkg9CdiA/MR
 5v+w9ibHcJ6cN+mBqEK6VYj46tP0NWBAkvkJ9X9qQitvLQWnvesGUKRZE8MYCqeAgpJo
 YR262UHv6ejNvDAMxBLasnEhz1jMB8i0YQs0I5+Zmq/uke4ZK7ySHYr4o3IxJHTSVDAo
 dM8Sorkkt3hSTLU6bOpBjHSQ/47E+e6R/pLPw9w0JEsS6XAIWujgto0IdQUPnP156GdN
 /XN3wlUlXITD0WRIDiDtvPnmMEaAG0JNFfHzgHVN+b4szRBcRhTPkEPi7XI8Tp4UeUGS
 2XUA==
X-Gm-Message-State: AB4q+uFc6YaIvcTqpGdrZduPmpN5jPPxgNQblUktN2CaflQLzXuYgJQS
 qqWJHOuQOJj3AB+Afe7Md11oru6BpUmRWrfiOQoFZvAbL3mLWvbzdYzEF31RxmHW
X-Gm-Gg: AZFdTZcU9e0KRB1xz2zc5tv6Axwvh2uJszviQ8vCh/rKM0dQoaWFWYn6/tp+MsvujaT
 CQ84IY7XBCgF9TkEIGMwag2mUrcoBPgssdE64JPg5r4g9/bLW4mLvBFJ9yY9WJ7oPjuErktDsyt
 Lr92IC0ZQYLKTqnAPCNe09p6j1Wy3ScnvkjK9vIx53YrUcZu0WuATuCUh8PDgvQABjhLw2HpKDZ
 bu46eHE80YLv3cKa9Hj6tU7w9sW7G0qcHcPRnPS/vaLiBFM6bffMjfsgEufKYEw5j1YDWytreyZ
 KS0nxv2f4zMex9WvGDqT8DsQ+6zbqBp44KE3o6fWDix/x0h2QVQQym/jz19tIichhGM4ceQmRQ/
 JiIbgFVY86lAZTubGMfGPsOpnfmybqgsyHzqgNyo8LKrsr93pph3fEj7MWrHk1qXJaU9qT8s4nl
 jRwBGubbnpr/4wzno7hQ6oJQiXevHldeCQBUlmfPRhxvtS7zcjoTntH8vBL+6PWxrhDUzsGfLMA
 zVKwQr46guxgGHs+UkP3Qm0Ts9142xWDPHsYKawPq59OtYFNGges8vP/HpQNIRudByG98gAaVgh
 DLCaP1qjgNmQmQ7UpIL0ZwjtJMc4DOxJx/O+8v9tff0Cg7dKp2/gCiAZ7OfbC+NPjv94mn1C
X-Received: by 2002:a05:600c:4ecd:b0:4bd:97b3:51e6 with SMTP id
 5b1f17b1804b1-4bda5f74e1bmr25895125e9.35.1797592251934; 
 Fri, 18 Dec 2026 03:10:51 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm313846565e9.7.2026.12.18.03.10.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:51 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:10:42 +0100
Message-ID: <20261218111044.2029305-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
References: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 3/5] fs/ext2: add options to build verity tree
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like squashfs, build a verity hash tree for the ext2/3/4 root
filesystem. fs/common.mk already has the hook: add the options that
enable it.

This allows a read-only ext4 root filesystem checked by dm-verity, for
systems that want ext4 rather than squashfs.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- help: the filesystem block size must be a multiple of the verity
  data block size, which veritysetup --data-block-size can change
  [Fiona Klute]

Changes v1 -> v2:
- none

 fs/ext2/Config.in | 30 ++++++++++++++++++++++++++++++
 fs/ext2/ext2.mk   |  4 ++++
 2 files changed, 34 insertions(+)

diff --git a/fs/ext2/Config.in b/fs/ext2/Config.in
index c50f22626a..2c5cd57a75 100644
--- a/fs/ext2/Config.in
+++ b/fs/ext2/Config.in
@@ -92,6 +92,36 @@ config BR2_TARGET_ROOTFS_EXT2_MKFS_OPTIONS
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
+	  mounted read-only. The filesystem block size must be a
+	  multiple of the verity data block size, 4096 bytes by
+	  default. mke2fs uses 1024 bytes on small filesystems: add
+	  "-b 4096" to the mke2fs options, or "--data-block-size 1024"
+	  to the veritysetup arguments.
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
