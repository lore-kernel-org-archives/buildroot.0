Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B1D606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f2W6774T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E7564066A;
	Mon, 30 Nov 2026 09:59:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6gvi2G4sLqIw; Mon, 30 Nov 2026 09:59:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5EECC4066E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032789;
	b=L+zJViyS8KYZZVn59kcVO68+et7Si1jMwx0G2wp3ZHqlCwIP1sTZ2rwaBvevJm04oe9U
	 A3WFOXOU9zkO3gbhaFFZXKsOe1A7bEXqoKGSnnXNo2uzfVWMg3K1KMJeGeu+0pmqVcxgH
	 aY4oDhWz6lTJF+F3z4/fC2myilMtJMD7z1UiDLbfrqpObBIYeKc9VA8l3k8KbaZ8+542E
	 p8UTRsf3CvO0dqL/e6p3K69LtXXsxlmaTZyZTHEW0SzXvSpc8BFiDlXKC4eD/SMb0cfyg
	 erk9GJFoIElbSdda8U8YoFvHf3D7y2Fc5ZKyXPTJJ2tM9VML74OLswfFn+cX4LPH0fA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032789;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hydxraWHH5HnX4+8a0yHUi8DxE30Tej93ETVkJzwSlY=;
	b=km324RAOJeLWIB1Tg/5O8uSGSDgUUjKK9L4UTvc2nbJhb0JTJUjJV6QQKcwTRmKB20ge
	 TJcv4dD7+jVWO9tBXKJLekWdQ8ueUidds9A0ElqLIXfhPXQOe1RuUAC9d/h1ea+IcunFQ
	 oHdDRZ5D6//libag5egObrti+Nsz/vRwcM5o6MHmi8DFzE2qLpMtx+EgnjDHngk7pFPIY
	 eVPL8geejXNw2zmtwKzJbWom5HF9RON4srk0jG/k0hHI1Bk3UKFqbVgzzCi5Eif2b6vab
	 +/nsFy6lCTC60FvIjYoKdkrSFiuSkeJpnWI3teHwUhbnka2GL2E1jycauRLyZOJvoxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032789;
	bh=hydxraWHH5HnX4+8a0yHUi8DxE30Tej93ETVkJzwSlY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=f2W6774TO3XeMFrF/z+PsOaPvswGxix+Jw4zJ7U+RYaGpGOLZ+CPyVh8eJGPkVdI8
	 e8HHWbjr2QnMyCUIiYWSxCp6gddlqnwXXdTbHIvFZ4g+zoKj8A6ORDlVSI/lUe8kF2
	 TiUsxyVafowb/FapToiYJz4OlhArX0V7e4db8Xe/oQoNUiQY20BHkLkUSiS2wbuAEf
	 Vb8ViNuYMmx6VZOdcxVlagnDY4AfrWQO3kXWD6FIVk6GRaRgGD3Ty5YEW+R+OtEDAj
	 7Mxb/8W4nW62j3WSSVnCNFXFVCN5A2xu9UjZdBy+KsrCGAbikrNPOb0zFiiEUb8wks
	 xN6nGrw9LoncQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5EECC4066E;
	Mon, 30 Nov 2026 09:59:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DA42373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F9F340072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Worj0CmyDZur for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F343D40064
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F343D40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:23 +0000 (UTC)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso11990629a12.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 01:59:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796032762; x=1796637562;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6nznlNVnWm3Iq0c6Tr5sq6GDs1LdD2uINBzyc7WGWIg=;
 b=eilx2Xph3peiuQeMdV0MBU7MddNpWMbJ7eUAPXr80R9/ibQd1w5B8B4SeHRy8iezCY
 NnyIrQ9FDBkMryBRxchj+AFnmJIHQ/lpFF10E7XD6Azlo+UG64W+CSrnLhcegpCHqS0P
 dwtdFyR60VlHibRXC3YL19+P70OK4bEIenKqKqLqSIsDqsMXEmNYHFkucFNxHVY3fr2/
 ki07A6UvCaqG+abnm+w/cZAhqSX+FcmJUAVPjylz8dpwzU+If2MH3utgOxTkTUUqmsTR
 +P3Ro3sxbMLtttb5BBCM8/7oYWLPAWP45CFttAIIgcPAuCVQThCvxkksCumW296uV+qR
 ytFg==
X-Gm-Message-State: APuU4Z/q66Fycku4fhzzjsRMCJ8KBGNK0R1vYhMW18u4RrQmDMREVxHV
 zdMl5+I6ubrFa9i2ToFlkVhN+XXNpOvjebmN0k0erHqtn6z3A2FHHQv2A0gCeQ==
X-Gm-Gg: AZFdTZdmSQZ30hzKzCbw2Y5uQWQshZC11T5cMXPj5fJpU0r15tvvbrrLGlHX7uq6Pu6
 gErWiOFfj819tMsQAvsgSOUOdHp8Sx7eKtG1BCvK5krTsHjzpvuU/xtU51d4Zda/V53tSVknI61
 Xj+kqKHOcM1DPeIo3MS1Cy0B8t1MVc/arSmYgdnX0I7Wy+9XefjDPXg8aGLDb08z6fAQL4e4o1z
 qcH2nwo8eKT9LT45TiA/EYQC3/C9U/HXITDZEETiRn9aSj9KRnOGcevrQ+MP1lFL9zIP02h13wh
 ZXG1OaNgAYEvvJZX9JgXDaMqGGnob8OushsSGT4SVHMOgH5klogkxcz/K23z+YcLKMgVLH1ge3j
 kAeJAu+O+5H2mPhnDMT3GcWBVIuAasyK9vDGNj0oCIU/e5Fw/wUMKfRHfD0sISXboGCfcirJ0C3
 FR0zqdV+TxC2JIOictHKIxKNHpQzHHLzbEzgN/zbSiyECcgvgxXCWv+iJ1f3JwKWnzfBkr88sqg
 b4T4OHvpJGhQlkyAcPf6N8X3p2k4QpAosdhvWuKqo7DoEub3ZDHHg22CaxrsMdcyf10mF9Eefdg
 WFW49mLhypwufNnuraFn40gS5cliFg/nIQBA4rN1bWjBXodWPAJwo4ZCQPHAPfUUalLdjpz2S06
 iCM/mS2aT
X-Received: by 2002:a05:6402:1d4d:b0:6ba:d1e3:17a9 with SMTP id
 4fb4d7f45d1cf-6bad1e31cf4mr17245610a12.22.1796032761478; 
 Mon, 30 Nov 2026 01:59:21 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bb1b93a8efsm7176045a12.7.2026.11.30.01.59.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:59:20 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 10:59:20 +0100
Message-Id: <20261130095920.2077210-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/mtd: fix mkfs.ubifs/fsck.ubifs build on
 noMMU
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
This applies on top of "package/mtd: fix mkfs.ubifs/fsck.ubifs build
with uClibc-ng" [1], which is needed to get that far on uClibc-ng.

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261130093020.1798951-1-yegorslists@googlemail.com/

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
