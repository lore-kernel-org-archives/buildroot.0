Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C49606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pCFiH5rq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lq/7wNq1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAA4580B88;
	Sat, 26 Dec 2026 13:46:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hq0tvOA-AByF; Sat, 26 Dec 2026 13:46:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EA78A80ADE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798292763;
	b=J0tOHMbt0z/FXei1WqI1cqN23k52/pW5brs37+23lCw/9Q0gCEox6D0Cfak+Dc+hGJhG
	 /JJKIG0eB2NA2rWtpquuNLf4Nemu/KNR3tWlTJn4N0JZ7MGoXkorJpDFYzjmNuO50h7wZ
	 hvOumJ/Ga+E9pawG3fJ3mUjxC3HicWu0JD3uwgcf0QTWbnHfwXF6xevQ7DxpaUXofe9zz
	 YmDx9OOMZycDnNh352apPhZfy/7i3/dHXZ4nQ9+WTFVnP132iOCCXGAKeKLo+b3Nzyad/
	 XG4NafNcL18hD7Gk1kD8PPoXl08/5enwbKYcLzLfHdsMQg2w+lXBFH5pRpsi6/NiDOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292763;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vl2qvNZRUPDgYd5RHS3SZLVEueR5vx8uHNHo/UUjPtA=;
	b=T7jywqx28fNpSujaz0vDYaXahbo15Qvyt6nI0pclcYE4gxX/OmRRLS64ZtILYh4hXdC8
	 Rz4xJsIWgBCA+uqyoJUbOAxYKZIoVrbdxM8UO0Qs6RFSI9eG0WamHCDo/rflOz8UAJBli
	 V5JFqZXjpMj2xgv1TOVrcZkvUBz2jS601R4pO4XCkZBBDj8uJptytn/rihnI57Eref+H8
	 1Iyxb/8SpqKq2846xvv0LgL0zDmjkapXvo0clZZUlQjJi41o6FBCJkxoeLRTjqW14KurX
	 hl2mBU0CnlORVbsIDgdG3bBEB66HPHe8m7nf+VMPGBk1W615NkA+NQZ5xZrtR4GpRPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798292763;
	bh=Vl2qvNZRUPDgYd5RHS3SZLVEueR5vx8uHNHo/UUjPtA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pCFiH5rqZ9DyuFpvROWw/L0sj93Lh7yqO6lM8EmaYG5cGvTuAKvIUg3tmunYMZ4d8
	 +W89/ftPVdVIZnqjSkbTNak/dr3HJV+OrUt6QoNYzSOmOUDdlvqV24d0IrvBSmtXw7
	 yI0rOACY3ye4VI4faC8u7FGMMeNEibbztCit5DmGExWsBkMOCrGGTJsjr9R2vPQpXd
	 yrmKPhrtNgmrp2t4HZCGia+mt8bQMcMOEW8XI8256uAJ/Fi1LGVyb38FGAZl/BX5G0
	 85fKNTVwEV/KJ9+QWiCMGNJaknXoKq4iG+vETucdAEi18U2LtsuWunBRRUKWPBH0eV
	 FJusirLraLvXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA78A80ADE;
	Sat, 26 Dec 2026 13:46:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C7C1D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:46:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 425A1400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:46:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQpddXqaOWTO for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:46:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 138A540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lq/7wNq1
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 138A540082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:45:58 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f1506ad89cso848042f8f.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 05:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798292757; x=1798897557; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4uRh+zDE9nR/qGxESlUXiKhd+FBCqawa9wgUhJSPUO4=;
 b=lq/7wNq14MZzT7+MPv0HCYEZNqZXD526MRQ3XTUi6ykexYxNz9v9CRSt5ytwVbTK4/
 UFaSkjXyVhOVJt8ZXLo0bIvrUu/MaqCiSfmM9Z0VYN39RZH2BXzdGADI6UnTNQmTOGjM
 j3hnUcKfFW3/idsMXOltoXdXHubIRJY0vhkxifT2MkoxwyP6vQpxPD7IuLb7zUptxK4r
 7Jnchc3n6B8lSwDbuArkUIC4xcLcaHwPHpn6TpVgwL6z+nfcu0J4FPe8nLsuE32rfOC5
 KXtLxXM46g/muD//+aWWdcSpPnn21PcZJ4eSp8qrNhzFQP8yBhYLXg+YM78yXyqYCfVR
 4daw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292757; x=1798897557;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4uRh+zDE9nR/qGxESlUXiKhd+FBCqawa9wgUhJSPUO4=;
 b=t8uIA8TQ25GC/VwZBNF47vVeSPwu2Aw85ZO38f2yDDlrA6iP9uwo/pF3GniA5Qc5Qr
 Y3dJrLHOi1SlfzLNk2Y/7DH+PKvQqTlLA1mB1xdn80t7wMZEIPrLIDywVLMoDGZWyCnh
 aQFzGWpIO3AaTE3Lw323SECIbkKE1mn9TvkdMkIDG+iIAYp4yZmW2j821aV3wLdOxq7G
 lS+pnS9Y0HuTqIQV22bMjs4ZMmnEklIFxS+rARDk3cnj6KlpLpR6mO/NAmrM514trVnn
 C+3mVYCn/3jT7EC1oSoBPbe42d8wCd3GUPH907PUDwP7gp3k/NDu56s4zjYQJJE8IEKL
 2nIQ==
X-Gm-Message-State: AB4q+uF50pBVbwAq2EmaDfCeNY4jrFfccT8tMMk/P2PAdE7I9kQVzwl3
 0VCHLiKF4DyaY/yqgHhS7DpqWJy8OaFbbCdO6zvrJ1vpTd/lrvquPh8srXN7TUby
X-Gm-Gg: AZFdTZd35mInge+MwTcObsF8bfrtFgjqOToZYLrlZsKAglz/IQsrucmptvCCyfWIddP
 DxysBWTeH0VHgymEc4Iy5pbe601m7bPzKtR8gOR8QgQ8pii0dROrG4NfV78aDpL0ObhnEwYFXY2
 979Q0qX9kY13W0oJDW47IT9neaT3BzK6qFVVA3S3PpbVaAWibWqIe08c38xFxw8DESPTjKzGaKh
 tgql5yCHF+2hweAVQ1zC2kYxhOFViOwwj7woEtM67l49fgf/jPCVitgier6H/292NcnlxfEj+Ta
 X8m82znc+Y3PYd3bTfkUfX6QThhwsGHP2QEyQKnYU0+kg8CIZxhgPaZ6gHJa+cDqpFvuRm6vWwO
 LOW0gr2qA5bwza+nSLRsfQl2N1ARSo2LuSsF0cw89O9t8quK1Rk4/MIzFeSWKpozbLJ1PVzkvcb
 wGxC0aGa1kDjAvnitXjvJEZfq6qKD6wPwWuCr6WKflx3XpwrvwROzZckrALCG/wCf//zjSE3wmA
 Yd8CJxQdQpb6d1m1xzV3MhonxuAQxgsy7GRACv1iV2BZ0tF98rFIbDXmeXHN+MXuIRZ3stBoNsk
 DTBSWrgmACfAVJQiMxkilIV5uqXIJfdpYL/XkoVWyY49DliE2cCCBgC5sgmAe5nCzSjVioCm
X-Received: by 2002:a5d:4851:0:b0:4ef:e4e8:3243 with SMTP id
 ffacd0b85a97d-4f00def1008mr17074875f8f.35.1798292756940; 
 Sat, 26 Dec 2026 05:45:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm30479639f8f.33.2026.12.26.05.45.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:45:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 14:45:53 +0100
Message-ID: <20261226134554.3424071-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/libcupsfilters: backport cross
 build fix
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The build runs a target program to generate a file for the tests. We
avoided it by emptying BUILT_SOURCES.

Upstream fixed it after the 2.2.1 release: the file is now only
generated by "make check". Backport the fix and drop our workaround.

The fix changes Makefile.am, so autoreconf is needed.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 ...-generate-test_text_lorem.txt-for-ma.patch | 50 +++++++++++++++++++
 package/libcupsfilters/libcupsfilters.mk      |  8 +--
 2 files changed, 52 insertions(+), 6 deletions(-)
 create mode 100644 package/libcupsfilters/0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch

diff --git a/package/libcupsfilters/0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch b/package/libcupsfilters/0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch
new file mode 100644
index 0000000000..2f6e77d2f1
--- /dev/null
+++ b/package/libcupsfilters/0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch
@@ -0,0 +1,50 @@
+From df7e1e70993bc1a2e32316c6bebeaf3f55cea647 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sat, 14 Nov 2026 08:22:54 -0800
+Subject: [PATCH] Makefile.am: Only generate test_text_lorem.txt for make check
+
+test_text_lorem.txt is listed in BUILT_SOURCES, so a plain "make" builds
+gen-lorem-text and runs it to regenerate the file.  When cross
+compiling, gen-lorem-text is built for the target and cannot be
+executed on the build host, failing the build with:
+
+  ./gen-lorem-text > cupsfilters/test_files/test_text_lorem.txt
+  /bin/bash: line 1: ./gen-lorem-text: cannot execute: required file not found
+
+The file is only used by testfilters during "make check", so build
+gen-lorem-text as a check program and the lorem text as check_DATA,
+which automake builds before running the tests.
+
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+Upstream: https://github.com/OpenPrinting/libcupsfilters/commit/df7e1e70993bc1a2e32316c6bebeaf3f55cea647
+[Angelo: adapt the context to 2.2.1]
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ Makefile.am | 8 +++++---
+ 1 file changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/Makefile.am b/Makefile.am
+index 2689a60..4a14500 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -337,15 +337,17 @@ testfilters_LDFLAGS = \
+ 	-D_GNU_SOURCE \
+ 	-L/usr/lib
+ 
+-noinst_PROGRAMS = gen-lorem-text
++check_PROGRAMS += gen-lorem-text
+ gen_lorem_text_SOURCES = cupsfilters/gen-lorem-text.c
+ EXTRA_DIST += cupsfilters/gen-lorem-text.c
+ # Built by cupsfilters/test-pdftoraster-copy-height.sh under AddressSanitizer
+ # (not a check_PROGRAM, so it can skip when ASan is absent); named here so it
+ # ships in "make dist".
+ EXTRA_DIST += cupsfilters/test-pdftoraster-copy-height.c
+-# Generated deterministic lorem text for texttopdf tests
+-BUILT_SOURCES = cupsfilters/test_files/test_text_lorem.txt
++# Generated deterministic lorem text for texttopdf tests.  Only needed by
++# "make check"; gen-lorem-text cannot be run on the build host when cross
++# compiling.
++check_DATA = cupsfilters/test_files/test_text_lorem.txt
+ CLEANFILES   = cupsfilters/test_files/test_text_lorem.txt
+ 
+ cupsfilters/test_files/test_text_lorem.txt: gen-lorem-text
diff --git a/package/libcupsfilters/libcupsfilters.mk b/package/libcupsfilters/libcupsfilters.mk
index cd7d53cd00..1f7ebe84ae 100644
--- a/package/libcupsfilters/libcupsfilters.mk
+++ b/package/libcupsfilters/libcupsfilters.mk
@@ -11,17 +11,13 @@ LIBCUPSFILTERS_LICENSE = Apache-2.0 with GPL-2.0/LGPL-2.0 exception
 LIBCUPSFILTERS_LICENSE_FILES = LICENSE NOTICE
 LIBCUPSFILTERS_CPE_ID_VENDOR = openprinting
 LIBCUPSFILTERS_INSTALL_STAGING = YES
+# 0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch
+LIBCUPSFILTERS_AUTORECONF = YES
 LIBCUPSFILTERS_DEPENDENCIES = host-pkgconf cups lcms2 pdfio
 
 LIBCUPSFILTERS_CONF_OPTS = \
 	--with-cups-config=$(STAGING_DIR)/usr/bin/cups-config
 
-# BUILT_SOURCES is only used to generate a file for the tests, by
-# running a program built for the target.
-LIBCUPSFILTERS_MAKE_OPTS = BUILT_SOURCES=
-LIBCUPSFILTERS_INSTALL_STAGING_OPTS = DESTDIR=$(STAGING_DIR) install BUILT_SOURCES=
-LIBCUPSFILTERS_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) install BUILT_SOURCES=
-
 ifeq ($(BR2_PACKAGE_JPEG),y)
 LIBCUPSFILTERS_CONF_OPTS += --with-jpeg
 LIBCUPSFILTERS_DEPENDENCIES += jpeg
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
