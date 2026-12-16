Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85128606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e8k+qXQz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwYtrIyH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C30882101;
	Wed, 16 Dec 2026 11:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uG8HNh-P-FN0; Wed, 16 Dec 2026 11:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 840168210B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420311;
	b=W4/iLv5uUCgdKh2dyx6rMTMPKzuqXHhMCMxq8EKQdoan5AwYHNUoyoeVwxNfxQTrbgco
	 fSbP2X6ve0pca8frIjpuGIFFh3+JnWuIBj+GB7erWABa6/GcbxjeAPCWBuAIRerJtSeto
	 wY/FbURgkEzKVrhQwuMkxVUoD/BS23b55Q/C3TciIFEMkuIq5AHb9DQkDYdV0kPnqSXNj
	 AU7nVIHRD+G6lKB4eGswT05daeLej/NUSh4lBRvatIBY7+e7VjZraMTl4QvTjVlbyGluj
	 h2nikTf5toqb2wxOvLmSZi1HzXRyM9TwE3DnywwtA3hpmmqT+V78Qk5qHJ2Q/h2Ueag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=orgeTgtwNZX+eLegi7CJc7H4x7PxnUfOrOt84gOrBW4=;
	b=IHdIu+CDheEb8mHvljxen1QwIy0eCdUtQvVXvErxLmxK4U5q9+Aq/fC0nQanL4PrQaS9
	 DQcMmW8jH0LF7elqC6iHP1oSlC3I8xvqFMhMa1jbXdkl5Q4J0+OKFcXWdzjPfhIJ4EESq
	 ruOpkbSa/RbiFqB6oeoRxV+FyXaAQaAxA85rLBE3j3p0weUi8Y55Jr5Yh0K/kRvLeXc8c
	 ncdhtDCjf7AN76wZZZmyilPNZNkDFGsZxi/kwryyp4DLU0CuRnzy4k1+ZN+3e0Vw8tHdw
	 1aDLIYVkUeRRXBk1aIbMNB5PC9Cc7VNoQdKTa1UPr5fFiB08Jzp2pKF8bHXpggVKuCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420311;
	bh=orgeTgtwNZX+eLegi7CJc7H4x7PxnUfOrOt84gOrBW4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e8k+qXQzhiupkigpZ5c+OJVWWBTqkxQhnBJDQHqMlBvAZ/r2tBby+/XLiV5pPflcE
	 WUxGlTodKnxI70+uCkSfaVzhHkgvMHnClVebvzu+Grk7U0SQ9pfwYT6iw1ONbhrHM3
	 2U4fvxAqXlP3oajBk4dmn8XLzNDp8UFHzS4sy0D4XkWbPBXmhGJL6+wLg/XCDgbuv4
	 Ccf1RfTJK2cHzbOx63h3dzOD/GwWK97FvPyBYAfgz+RvuFMddPKWhw8V+rGHkK2r4J
	 rysE0dVaoXz7VjD9UTGm+1d2D3JSZBYx2M33TU3xQQQp3n0izdpYC4hmsMnwFOyWD1
	 TGFKPFTu/n+Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 840168210B;
	Wed, 16 Dec 2026 11:25:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 310A42FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 229B840F35
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WycW41estSF9 for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B1C840EF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cwYtrIyH
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1B1C840EF6
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:07 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4eb245bde3dso156520f8f.0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420305; x=1798025105; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fi/3gJfGkrCJSofp4Z+Z7IhzrwsNtJ2gpw3zYB1gDAY=;
 b=cwYtrIyH5jTsLtErgpZyzwdOqKPfX9cmRKAGde6ySdIe1RLBwCjjxxoMziFdu1IVpB
 6SZdM276zEGW4FpC5d5wyyd/lz8xbPFSvl7naqJzldVzLYHKPprlQS2i0lSOjweB3kXf
 Qf5Tx6dgVpLHRhAQfkcyNrQo9dbXFAB1INKmDFejhxpAYYXYGZWw+wIlmbC5/MtiG9M4
 Kl7y+X3svFAwo8AfxBjS1Wvi4LSmOVl4/zd7O1qrnTOZ3s6kRzxIKn6MFHtbFWHmm8Ho
 ORNmCwJS3hZwvQ3VVIU8VgYIZZqY9T+jcAlAPff0bBW7nb45HmbCGr9V3szq2tu2KOhk
 odBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420305; x=1798025105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fi/3gJfGkrCJSofp4Z+Z7IhzrwsNtJ2gpw3zYB1gDAY=;
 b=ydSE9jJu6mFwRsUmP5DP9FtLPRXZgv75Nc61Bhpv6Zf6WstVzlrMNe2myDYXVoDk70
 6KaS6z/sdWXAj6nTUVSsuKvcb9nHa7KE1mi2dXOEgLvhdqgaeg3aTu8oQZqHOQWbpB90
 +Wh1ilDZVCHvZIWs4IQopLDRufyOkwSfrXGGeM1f42ti8dl2RmjDEh/Z6NB6x5rp0dSZ
 VTtL7OvGLmVHz3l/l1sO3UnjLAxpLDJYkUji40r4rZ/A7BVXlQJTVDHmaGsRIbSd/KC5
 +d/POQ5vq5rAo3Wj/bdtRE7sqSLZ0bWbF7Kr+u3kUjsNFJn23mGTLXnqPEdkBPKpWux6
 ADFg==
X-Gm-Message-State: AB4q+uHCRlPs0k/RifZBTwIrCSQAqlq/k6NeqkQNSEpJ5LkBwduPb6OM
 bMsYv+4jg7Z9sqRQHOZK2YQbhtu3C2za2m6xGeKXS059G7FlDXeuTiWN5ID52fnE
X-Gm-Gg: AZFdTZdigTHv37hvfXxenlbcgseh+BR/w3dUQVIcNc7dTQ/3bI25lPiVwdbqpHusoIt
 1FlQaZJPwr+oIPT2vaqDcu0xY5zyxEAur5rUoA9McUun1kZiKp+Q5r/8DmlrFREskI3BZdlge51
 Nf6dxDpHpD3ldxJzuUuDw++JXHO3cHwpsgJxxUmYfDZCMKGzDEBkqvIxP/XDCeD2i1eJp8c8stn
 ZXM1gscqmPzu9L/WN+RB4TpmDagUHHUYbHSLsR+vtU56MgDxhh5nUCm6p34yC0HtciaWWUJD/Y3
 Nlk7NT3TFHREQdpDM/LoIYu5B91BRKMZLN1I5n7B9rhGrf8RKeeGGR4Fj3uPo9czlAagwZMcUqC
 yVFGZFYnQK6MY0IbkxpjfdRizMwJbkdrzylaAlsUtgKGLqmtbPKLsQ32t+1SZ42dDwMgrGKOG1K
 ubq3EOMCiJe/SYxIhVHSw4avstik3U0NHhPbYmPAYkxaERxBeMxz/pI2ImHhPZqCcIXduyfFUQg
 PEMOUval1VTXrGfu0yetiR3syd8MfocSDOk1dOUFqpe4GfKoRRzpPcrOWtgK8Mj7dvB37TgAHYK
 1X2A2EJdFg+ggIl8uGNeX1zEXQ3QgYeeXczgju01ygSarLk6tiqSXYY2ITJwridp0dzIJ6ZJtj5
 W4BcE7Y/HM3zwhL9I3MQvxM7N3mxfdGC98w==
X-Received: by 2002:a05:6000:40e0:b0:4e2:4c71:6ea6 with SMTP id
 ffacd0b85a97d-4ea5cad2a9cmr4006576f8f.48.1797420305135; 
 Wed, 16 Dec 2026 03:25:05 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.25.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:25:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:54 +0100
Message-ID: <20261216112456.1333587-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/5] fs/ext2: add options to build verity tree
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
