Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEFB606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 06:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sxwNHqb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zKvcHlQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B5F940619;
	Wed, 23 Dec 2026 06:35:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hJHsH0nvVVXl; Wed, 23 Dec 2026 06:35:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7087409E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798007757;
	b=W8CSPCmbiMgnNBI/+i+YNbV0m6gsoRWGhBfT5tE4Ckn17iOT50Msj1aK3l7GtU2zetUU
	 fR38sXdP3IRzVBntMal+WQ742A9iebByP9i3DsmFqbQNIEzR4+gYL2x0AsRbyeKcYzq9R
	 xqHbR1yqZSL512rQA+C7Y2NXbCJinQ982IKRjyaeXheaWKLMhuGf8jw1JyM77g9qYaoDr
	 zd/wvEcVyPI6ALDr8c2n1r0tkSTosfPxPg9DtFTYpz/gIdKB4axX2AhNfpivl4wrKT3px
	 7MtiEruZB1IScQHJ4HPgjpkJBSCuChDVuaedCw7+XdXHuI6y6vIyfMWeNPR/Snn9OuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798007757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=muo6RW3BSlE+NXaMUetgV+/2FUkYzzJzKQs8WV5EIOc=;
	b=mcU/FVbBDfaDkP/Sa0PdDy/enXgq85YbFut026TyrZ+C5VQXzBkeJl/EnmInC7W/b0oa
	 nl60e4QgpiZSu8k4BTU7TusDMPjQdfqdGifBp5EzKbBkgncH+o7MToQmXihYuO82fCoB9
	 7iRB3cpJXxDUtH/Ezgzlt40um99GAtjrd3BzsW5i8XxqBQ4o7GW7diSMJqtnktrZP2N7w
	 qgT69Sj8xPvNVA8zK+00FfXnYZjQr98Kv6nQRQnCTwwzx3tMHd1Ns3AEP6qHXBm+CPxri
	 B2jUua19BtDtL5g60CL1cbsiLX2hLaAmAlofA3/WqaX6CTrHHk4N73IPHZL3C74Rimg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zKvcHlQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798007756;
	bh=muo6RW3BSlE+NXaMUetgV+/2FUkYzzJzKQs8WV5EIOc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sxwNHqb3AINcouNXua4cR67Bk35gvZMMBPonAyBavtE0ox0Qcy/lUDpbgnwNskvUG
	 TuR4nirXSXPHoIvFJWhcqy7Roo4FXEb3vkdfONklX70ZhhfkR/K4BnJQFlJeufQyXM
	 xEaTnIr8g7eUTwfSDI5g+oUFeOeWXnYB3AYbRXpxwUk3yNXkAAVh5l7JJ1hshCbxsh
	 +hhKR/ML2a0nHV6H6LmgeTxTSglvSeW/nxKmCr/r5zu39i8D1yv5Nug53kG/uSAyka
	 ZC1ZT31gESi7jZc0GG8DHjoimVXBS/qg0cJMlXcqjcX8DU6/sRBHlg+xYU865YVz0w
	 Y16Ezq5YsxtRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7087409E2;
	Wed, 23 Dec 2026 06:35:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AC7FC105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:35:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9D003409E2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:35:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oaDNcUJoZSPw for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 06:35:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CBFF40619
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0zKvcHlQ
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6CBFF40619
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:35:53 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so780158b3a.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798007753; x=1798612553; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OfUB/Th41WFYmmP23gW1vasNAHn4byNI3Z3+OmxpB3s=;
 b=0zKvcHlQQLjZX4Al8TRnkzyfzQyP7bVq3AOHWApZdwb0KkmJv1U2A7+AW7htvLxDCS
 h6UuhvbA7w5E7YlkpgAk7F2b842jRFPmPNrNBw9fKX6fNF4PU5r64x1U/bKr9Ctn7RRd
 12gEvBPNWSvBo98bCQmzJWQ4j3kLdtjAWaIbnGi9O5Nj48FiLYvlBZL4v7nv/2YLF8oW
 9QcLvf/TwYibt1yAuqBEm1FlOZhysw4CSwzpVHdnUQtzr4xWXHDdcAflaG17YFZQN73w
 Gyq9GMkCptzaTBF/kQVMBUJ27V3VRNgab4I4B2svQrZX7DeYRdZdIzPkNUykUlpwzM2t
 RU5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798007753; x=1798612553;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OfUB/Th41WFYmmP23gW1vasNAHn4byNI3Z3+OmxpB3s=;
 b=jrCfHdAfVdRLyqmJn2yFvNBlwB1+Cu6Z+rV8byg3haUmrEwmYjqqAWwLgAMCw6qejK
 P7fRJ6oZ1YbNQGdEz7Phyj4x8JtCyfoULiFQaj8L2uueAtSTz4ck8oz11AxpdfCI7pu1
 I0LVZOVzAkrG3FZdGvLytA98VoMEPBSj9ips4ubdcRFtsUjvzml3QUY0wi5xa3rT+n7s
 VByCwjc+Rl/GwJaHxO9oFQL0v9h20Lgr5df2Eo6oC/HPmbuGzvmbSHVdh9CTYPn1PfyM
 LSYm/7+JihADXxFHlIJ3PHethMjKqudIR+QFJPMQU5ETfhu8LhpE9nvO9MF6kCSaC+0z
 69zg==
X-Gm-Message-State: AB4q+uG3/s/4+EO1BxPcGPkdTgfanH22lV5czRhPqfnUG7D7c9MblplR
 tq37sEGv90SCVkj/I1UJP4tVDCA7EgMABrPbJLU7aCJN0hapTNqJPZn/fGTosQ==
X-Gm-Gg: AZFdTZe6NlLxLuNwmd4x4E5jo5kHeSV+NiCD5yWiZOZB2Q4m+fcpWyP5/sGC1+D5o51
 LILlFGijGalFlIElE56seAHsj+iAviPh2TqjSKbL7dfmPHrcdZrYrbfnYYeOorst5YQSeaeHTeM
 69KadHT9XgLc+4LCnWnUgp+2X6x8yLgz1T8vt1hLbcBQRnFxz1m5UGsRfRfhmSngnUbZFj00O0K
 avbZzZjizB19V+ITx/eOC/B9Dw1IvFubf1cEXetuMG5H/b4Ndh9agO+sd8kzzPD8BRGNI3xn2lQ
 qWSOemUEbAMRI5f5MH0yxqTVl1TFqkAVsbn/DW7EamJdx8get8m39RMu0hqS54MCkkCTDSPGy5L
 BoJgwnS5oY3KjtRZd0hfyySypFiglZktR6FkSxNDxn4yB66yGEm8xhbpY5QILyPpdV5oNMNWtFV
 5SfDzSlg+WCMTSIHKOunmyEuuMZg6sb4Z0Z+Ni34rfJQl8VhjVcivCw8RdPZx+jfH1sayL6Gtsb
 skM2XK3KzGIULxKe+w2rAH/cNQ+5iTpFs0a828R5a+xqS6wE3loSb+RYlnBHx/sKytLH17T+fln
 f1tcosY3g5pEdDMpQcvSztJLH7aKLw8ZB9vPYtLUkSlmshYWx6xpk6vzYPdcsTGf1WHRbWKic9/
 PGjMWgfNl
X-Received: by 2002:a17:90b:48c1:b0:3b9:b5df:640d with SMTP id
 98e67ed59e1d1-3bbbbbc6592mr3796258a91.58.1798007752891; 
 Tue, 22 Dec 2026 22:35:52 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246098690sm10017169b3a.2.2026.12.22.22.35.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:35:52 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 12:05:47 +0530
Message-ID: <20261223063548.990019-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260412190039.117660-1-chakrabortyshubham66@gmail.com>
References: <20260412190039.117660-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/binwalk: new package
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Added Binwalk 3.1.0 (the Rust rewrite), a firmware analysis tool
for scanning binary images, extracting embedded files, and running
entropy analysis.

Added both target and host packages using cargo-package and
host-cargo-package. Restricted target and host configs to 64-bit
architectures since src/structures/common.rs fails compilation on
32-bit targets. Disabled crt-static via BINWALK_CARGO_ENV on shared
musl builds so ld links shared liblzma, libfontconfig, and
libfreetype.

https://github.com/ReFirmLabs/binwalk

Tested using:
 utils/test-pkg -p binwalk
 (Result: 6 builds, 4 skipped, 0 build failed)
 make binwalk-source host-binwalk-source host-binwalk
 (Both source targets verified cargo6 hash; host/bin/binwalk built)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Regenerated binwalk.hash for binwalk-3.1.0-cargo6.tar.gz (was
    cargo4) and verified both binwalk-source and host-binwalk-source.
  - Dropped select BR2_PACKAGE_HOST_PKGCONF from
    package/binwalk/Config.in since host-pkgconf is already listed in
    BINWALK_DEPENDENCIES and HOST_BINWALK_DEPENDENCIES.
  - Added depends on BR2_ARCH_IS_64 to package/binwalk/Config.in and
    restricted package/binwalk/Config.in.host to 64-bit BR2_HOSTARCH
    values because binwalk 3.1.0 rejects 32-bit targets.
  - Disabled crt-static via BINWALK_CARGO_ENV on shared musl builds
    so ld does not require static liblzma/libfontconfig/libfreetype.
  - Folded package/binwalk/ into my existing single DEVELOPERS entry
    in alphabetical order.
  - Changed "# Locally computed" to "# Locally calculated" in
    binwalk.hash, removed the inaccurate libmagic mention from the
    commit message, and added build test results.
---
 DEVELOPERS                     |  1 +
 package/Config.in              |  1 +
 package/Config.in.host         |  1 +
 package/binwalk/Config.in      | 13 +++++++++++++
 package/binwalk/Config.in.host | 12 ++++++++++++
 package/binwalk/binwalk.hash   |  3 +++
 package/binwalk/binwalk.mk     | 22 ++++++++++++++++++++++
 7 files changed, 53 insertions(+)
 create mode 100644 package/binwalk/Config.in
 create mode 100644 package/binwalk/Config.in.host
 create mode 100644 package/binwalk/binwalk.hash
 create mode 100644 package/binwalk/binwalk.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..426b3eb9e3 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3140,6 +3140,7 @@ F:	package/wolfssl/
 
 N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
 F:	package/bash-completion/
+F:	package/binwalk/
 F:	package/ccache/
 F:	package/dos2unix/
 F:	package/font-awesome/
diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..8fdc2745e1 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -210,6 +210,7 @@ endmenu
 menu "Filesystem and flash utilities"
 	source "package/abootimg/Config.in"
 	source "package/autofs/Config.in"
+	source "package/binwalk/Config.in"
 	source "package/bmap-tools/Config.in"
 	source "package/bmap-writer/Config.in"
 	source "package/btrfs-progs/Config.in"
diff --git a/package/Config.in.host b/package/Config.in.host
index 595caf9e7f..a780f2d3a5 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -10,6 +10,7 @@ menu "Host utilities"
 	source "package/arm-gnu-toolchain/Config.in.host"
 	source "package/asn1c/Config.in.host"
 	source "package/babeltrace2/Config.in.host"
+	source "package/binwalk/Config.in.host"
 	source "package/bmap-tools/Config.in.host"
 	source "package/bmap-writer/Config.in.host"
 	source "package/bootgen/Config.in.host"
diff --git a/package/binwalk/Config.in b/package/binwalk/Config.in
new file mode 100644
index 0000000000..41f3b30d9e
--- /dev/null
+++ b/package/binwalk/Config.in
@@ -0,0 +1,13 @@
+config BR2_PACKAGE_BINWALK
+	bool "binwalk"
+	depends on BR2_ARCH_IS_64
+	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS
+	select BR2_PACKAGE_BZIP2
+	select BR2_PACKAGE_FONTCONFIG
+	select BR2_PACKAGE_HOST_RUSTC
+	select BR2_PACKAGE_XZ
+	help
+	  Binwalk is a firmware analysis tool for scanning binary images
+	  and identifying embedded files and data.
+
+	  https://github.com/ReFirmLabs/binwalk
diff --git a/package/binwalk/Config.in.host b/package/binwalk/Config.in.host
new file mode 100644
index 0000000000..dd17211ca9
--- /dev/null
+++ b/package/binwalk/Config.in.host
@@ -0,0 +1,12 @@
+config BR2_PACKAGE_HOST_BINWALK
+	bool "host binwalk"
+	depends on BR2_PACKAGE_HOST_RUSTC_ARCH_SUPPORTS
+	depends on BR2_HOSTARCH = "aarch64" || BR2_HOSTARCH = "powerpc64" || \
+		BR2_HOSTARCH = "powerpc64le" || BR2_HOSTARCH = "riscv64" || \
+		BR2_HOSTARCH = "s390x" || BR2_HOSTARCH = "x86_64"
+	select BR2_PACKAGE_HOST_RUSTC
+	help
+	  Binwalk is a firmware analysis tool for scanning binary images
+	  and identifying embedded files and data.
+
+	  https://github.com/ReFirmLabs/binwalk
diff --git a/package/binwalk/binwalk.hash b/package/binwalk/binwalk.hash
new file mode 100644
index 0000000000..a31219d72a
--- /dev/null
+++ b/package/binwalk/binwalk.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  4821069b06905991d13be16ed87b2437b3232d445ae9fbe7db49b64d2800a885  binwalk-3.1.0-cargo6.tar.gz
+sha256  479efc8ae5488a8fa1c6718fe37713d0641f04d4069f37d4a09e727ed6febf3a  LICENSE
diff --git a/package/binwalk/binwalk.mk b/package/binwalk/binwalk.mk
new file mode 100644
index 0000000000..29314de4e6
--- /dev/null
+++ b/package/binwalk/binwalk.mk
@@ -0,0 +1,22 @@
+################################################################################
+#
+# binwalk
+#
+################################################################################
+
+BINWALK_VERSION = 3.1.0
+BINWALK_SITE = $(call github,ReFirmLabs,binwalk,v$(BINWALK_VERSION))
+BINWALK_LICENSE = MIT
+BINWALK_LICENSE_FILES = LICENSE
+BINWALK_DEPENDENCIES = bzip2 fontconfig host-pkgconf xz
+HOST_BINWALK_DEPENDENCIES = host-bzip2 host-fontconfig host-pkgconf host-xz
+
+# Rust enables crt-static by default on musl targets, which makes ld
+# demand static .a archives for liblzma, libfontconfig, and libfreetype.
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL):$(BR2_SHARED_LIBS),y:y)
+BINWALK_CARGO_ENV += \
+	CARGO_TARGET_$(call UPPERCASE,$(RUSTC_TARGET_NAME))_RUSTFLAGS="-C target-feature=-crt-static"
+endif
+
+$(eval $(cargo-package))
+$(eval $(host-cargo-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
