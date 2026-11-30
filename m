Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C838A606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GEuzNeju;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=YuQovY2V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A21A060726;
	Mon, 30 Nov 2026 12:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dKztmSDSjZop; Mon, 30 Nov 2026 12:04:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A46936071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040244;
	b=ijA5nvPiST4+HJraYeQQQs10AxIy6k4BQKSdmzRZCu5g0TdXtFLZKyPsf+E6wp0aU3zR
	 bnaZD3QxGv6BHTmRW7aHzHFvw/0ArdkvKkzGwm+susAMBmrpr4mjO5+q/ZiJ1oTtD96uR
	 dIMj+FpP3DtnBG/D2FBC/R7MoSZbJfHG1POsMYh7nHzVV0L/xiEhwh8VMKPKh0w2q6mkj
	 s8GFpZzvKOFI4cdfhsNmRVkno/pcfqqQJCmWSynehRCeokioSRK0189d5aNw7MduFeHWH
	 e1lNKPe8u+fytz0yYZcLlQoj86uPHWTbIKtEIamoSzDUrKyRuPhG+BQpmGlKNIMZgsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dN5CBAf+UWtLNGm0aLcQQjLos8dtzd0L6ev6UulJL7w=;
	b=W7oeDgZZQdlI2vifdQIY8I9V/zB009QwtUz4UL3oV0tuZk0ttP929CC2CaUdUHvO51s5
	 6Bgb9lGiATy9RvnKpS4jNrIcd3zvl+3TWlb47VNO3pyMsCEppvoC3AU0G9dGhks+EbTw4
	 BrvXRieGcvUsh9pcl1VfB5ql0AshcVzsHa20NgHEGxQtWBMyvIbu6ZB+9cw8Bxj4i1ENC
	 jX3WB6jGrzl0eH4Fwg7PBB+h9ZCj6UzGv9oQTLywzXk2V1KSL+oN2xzrVPFE/lqGMQEIu
	 AFZArfpw+lu1shr+CHIxu72+yLjckr14TGmhLypCqwE8ezYklgdRrPVah6TitN3kq+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796040244;
	bh=dN5CBAf+UWtLNGm0aLcQQjLos8dtzd0L6ev6UulJL7w=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=GEuzNejupvpe06Snlom79FeAYBZSfYg3NBtpK/8rdGTCepMVS01eOyvw0/e9+49/7
	 02N3PwFWORb6unixOiFW/xbP8zF3uPL7jEG8XUuhZ+AvYDtr3nX/ETXyMNfc8fttJs
	 MObBM2194uCg8FQbtynav8Z9h0S1jo61uJC7FUlrckbUJAWmYOLbH4No3ipf1VHNUo
	 kl10c9pIlClyd6/mBGbGZ8p3ghG2ujMyZfBJ89l+zPCQ0DhMwGtfWletMC9ayf1cpu
	 9N1n+Ouv01SQT8qoZySqZUc1e0Ks6jBrq0AzcOg5LRBMX/UAXZEREXRBRHUD7cbJaC
	 s7nMoc259BU4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A46936071E;
	Mon, 30 Nov 2026 12:04:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50BAAB6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 35A7D4060E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlHAf7BzCMsa for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 12:04:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F164640669
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YuQovY2V
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F164640669
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:00 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c4203bbb1e9so1743374766b.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 04:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796040239; x=1796645039; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aBH5LBu+6A5xS/6NX1Qvm6PNzy6KBUOgG2Wv3q7nGKE=;
 b=YuQovY2VtJ1uJ1kj4xSk4u0tnd09cpwhmFldX4x7dweT6pyk7j0JSHcwc6ikSJpuXs
 6xIXaYul+sSgdnM+oDSt8njYvwjEhHRfzuIwA5ayP+TV6PFRqyOw2smTNP3pjq+kJy6p
 5S++yL4vXHC3x6xaG1OiBx7tAuMFeymI1csawDuizTjOT/6omRYPfSw9ewN63LGBKBuK
 1Bss2usUCTAn753xd7n9d+0ERYwjX8OrUAOuTVoSz5X8RVOYOwXgxA05AaY5rhiPpRpw
 9gHKLwNKbdKQbqG1L3czfLW2/PuB9kSu8hQ1adcsKFL+EcHVbgn2CcdtqiSYU5PQBfBV
 5QDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040239; x=1796645039;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aBH5LBu+6A5xS/6NX1Qvm6PNzy6KBUOgG2Wv3q7nGKE=;
 b=iqc2QoFtAbnANj/6GghHhgi8ftJKghbxhsn8DSA/JLb62tQRVeGAXeqwlQ8o7G+0Nj
 46Ir8Wp9uLbYdnUqs44LWBUvXuxRAh0sA0xNwLhupSjotzM1nEzIaQyOToxLwFuwTa1c
 JoxP7fxGVTRCx+cjLlSZDDzGhaanyoGc58W6I2qmVUzKuY73/xauEH3kJEH9HhAcUPuU
 stRGov0K6a2vygZFModcncrlBt50gQViHr7/GoiEJH8uk+IcKZvJCWNZ6Ymdjp3GshFs
 81169pb45kL6/T8xZ44fE3DiIKHk9wav4iP78AiCZ5Glj91i3bhDxqYlMI4fjDI+d0NB
 0ffA==
X-Gm-Message-State: APuU4Z80wyldF1hDlxP4mz/sz/pnDNTS0tGi93laCbsgSEQqvJajjABm
 74b/G6qzjqp1wMlXQxYx7CoIuV/tPsAgFWxxBV9ypokUD/Au0bqXqz0jiABJ9A==
X-Gm-Gg: AZFdTZeTxDu554xFIj066/r41RMXbHbRM2TwAV7cb5LoD5LitYPjfoti/9oue+cRV1+
 b2/w4VvEuChVJEP9F5xHflCfuoh9S8NRtTVdxxR2dSbl84y7umjJq4uenOXFdt6vi1z4xe9sP8/
 6dGicVkJYVaPmiUJC1gh54UL+Z+YZZzSqnahpSJo7lxvpTz+ylKDP6STgL9JELU3YMFkmtNHXC9
 qQvzTx3BZlLUzTy+2oJb7CWShFLsoShq39NGHzJ/HvhMKLWy/EctN8RX50Hd3RJrpVSXKL7Cnwr
 /HSQ1kAUyfif179dRgkqRhYdbhCIa0ZQx7+df28F3G9DucjLocoRye7gsY4W1C5v7g7/BsBhVKc
 j5EnCPCH3JZh5RcYCCfeAPO/kOHnbtPNYT5MCNiOb1efUI2pNRDltO1iDOexqZf9hzDSTL9JvZZ
 gX4eqbq98MXRjjY4RzY7KoRekn03pzty2d7xK5VPxYCaW8I4of6FbRAkolemGj/KRbLKNrTYx1f
 biT4wYQ2BrHmQ2hpUUOhygZmR2/U/SzgjxZeTUwZ7A3sk8HT+1XvaMxBKPf1EF+6K+he2rNEPqV
 x5zHm1DilscHsB2ombDpZqAYGHJoKHu4A49Noz7Q09NdBqvZSJuzKrcuAzjICtGcy7OVLS0Aqdi
 VmtIztaDR
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c51cbded0bbmr1135659766b.17.1796040238512; 
 Mon, 30 Nov 2026 04:03:58 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea8063sm1140139566b.45.2026.11.30.04.03.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:03:58 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 13:03:53 +0100
Message-Id: <20261130120355.2640326-3-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130120355.2640326-1-yegorslists@googlemail.com>
References: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/4] package/mtd: fix mkfs.ubifs/fsck.ubifs
 build on noMMU
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd-utils 2.3.x links the UBIFS utils with -rdynamic, which configure
sets unconditionally. Toolchains producing FLAT binaries for noMMU
targets don't support it, so the build fails:

  arm-linux-gcc.br_real: error: unrecognized command-line option '-rdynamic'

Add a patch, sent upstream, that only uses -rdynamic if the linker
accepts it. As it modifies configure.ac, autoreconf the package.

This issue has been present since commit 1124bc4b836a ("package/mtd:
bump to version 2.3.1"), as 2.2.1 did not use -rdynamic. It therefore
affects 2026.05 and later, and the 2026.05.x and 2026.08.x branches.

Fixes: 1124bc4b836a0f16ce46088f0dd7e595a4d1b2ab ("package/mtd: bump to version 2.3.1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- Sent as part of this series, no changes.

 ...-link-with-rdynamic-if-the-linker-su.patch | 54 +++++++++++++++++++
 package/mtd/mtd.mk                            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 package/mtd/0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch

diff --git a/package/mtd/0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch b/package/mtd/0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch
new file mode 100644
index 0000000000..cabc83c397
--- /dev/null
+++ b/package/mtd/0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch
@@ -0,0 +1,54 @@
+From b574b706fe04b877b9b943127c7b1dbba89955c2 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 30 Nov 2026 10:45:41 +0100
+Subject: [PATCH] ubifs-utils: only link with -rdynamic if the linker
+ supports it
+
+configure unconditionally sets DUMP_STACK_LD to -rdynamic when building
+the UBIFS utils. Not all toolchains support it, e.g. the ones for noMMU
+targets producing FLAT binaries, so the build of mkfs.ubifs and
+fsck.ubifs fails there:
+
+  arm-linux-gcc: error: unrecognized command-line option '-rdynamic'
+
+It also overrides a DUMP_STACK_LD value passed by the user, although it
+is declared as a precious variable.
+
+Keep a DUMP_STACK_LD value set by the user, and otherwise only use
+-rdynamic if a test program links with it. Without it, dump_stack()
+still prints the addresses, just without symbol names.
+
+Fixes: 24f4d8abd9fc ("ubifs-utils: Add implementations for linux kernel printing functions")
+Upstream: https://lists.infradead.org/pipermail/linux-mtd/2026-November/117812.html
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ configure.ac | 12 +++++++++++-
+ 1 file changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index 09f2191..ca70b8c 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -140,7 +140,17 @@ AC_ARG_VAR([DUMP_STACK_LD], [linker flags for rdynamic])
+ AS_IF([test "x$with_ubifs" = "xyes"], [
+ 	need_uuid="yes"
+ 	need_getrandom="yes"
+-	DUMP_STACK_LD="-rdynamic"
++	AS_IF([test "x${DUMP_STACK_LD+set}" != "xset"], [
++		AC_MSG_CHECKING([whether the linker accepts -rdynamic])
++		save_LDFLAGS="$LDFLAGS"
++		LDFLAGS="$LDFLAGS -rdynamic"
++		AC_LINK_IFELSE([AC_LANG_PROGRAM([], [])],
++			[DUMP_STACK_LD="-rdynamic"
++			 AC_MSG_RESULT([yes])],
++			[DUMP_STACK_LD=""
++			 AC_MSG_RESULT([no])])
++		LDFLAGS="$save_LDFLAGS"
++	])
+ ])
+ 
+ AS_IF([test "x$with_zlib" != "xno"], [
+-- 
+2.34.1
+
diff --git a/package/mtd/mtd.mk b/package/mtd/mtd.mk
index 2a625fccce..0f43327163 100644
--- a/package/mtd/mtd.mk
+++ b/package/mtd/mtd.mk
@@ -12,6 +12,8 @@ MTD_LICENSE_FILES = COPYING
 MTD_CPE_ID_VENDOR = mtd-utils_project
 MTD_CPE_ID_PRODUCT = mtd-utils
 MTD_INSTALL_STAGING = YES
+# 0003-ubifs-utils-only-link-with-rdynamic-if-the-linker-su.patch
+MTD_AUTORECONF = YES
 MTD_DEPENDENCIES = host-pkgconf
 
 MTD_LDFLAGS = $(TARGET_LDFLAGS)
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
