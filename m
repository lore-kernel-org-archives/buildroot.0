Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CD2606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 14:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gtjT+8wI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A9ggqBSO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93EF880F2B;
	Mon,  7 Dec 2026 14:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id US-lwBLhE_7V; Mon,  7 Dec 2026 14:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03DF480CEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796652194;
	b=AHiJyFK3JSPuyQImRNLhP5yFsmDnu81cShEN20aPkf2Dcl6XIbnXfmei6IIZ/K3CuCJ8
	 WndXhsLDv/2eI4YrRcaA0ZW2xKVddnaR9OCEeCb0OUGjT0PZ3Xp7d7s6Y56G0Zar+5TBY
	 ACkhsDSGwnYGmvwUngGBnkfHTJosyhbxN2eGpuI/+Uf50AvMH8ZUhdXWv/4+iUMDy8vHV
	 7RFXXrvHuLsc4dvcFsM2lWi53JYArw50GCv97x1wwHD2D8W7d9+iZg4wPupHaC+pkuUCH
	 UnDtHt0Zzql2xAWjyi1x7SXtKLsESrEd31LQv76lCxz1pGsNW4D/Tar0MbBTlV/dINQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796652194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mPqyyDQcZszGlKUsqqW3z1ctwDkitHGer3SgbYzk0mE=;
	b=FmvrLqxItRmx0zjjPpCKZTKKZUEloRSEhYG/MePKQjDgp2OkvNCMtcRBgajZtBH9aqq+
	 fTn/WIiv7ilXZ5vzXV3jCrXxtm2mfpBf+5YrRgSBhoeHdjxgdmZfV5Jro6+vRe+BRmrxu
	 A3tDMqsWgYU0q6qb7ud65v2w5tAnCULRkXTfnXG1Vk9GaAvSX6uq8XWiUAm+y9y/Kf8f/
	 5g9fLF/dCiXy47tsgBGOzUDKJRuhY+iEmFnFLtY0/VLIW6epi7WRmexrgOj7btygf8sn3
	 apj6CEJ+QZtRCDwI15C1FBIlvzHlsejuU962Tr6YyssUenkdt16iG0DW4tFaWc1v3EA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796652194;
	bh=mPqyyDQcZszGlKUsqqW3z1ctwDkitHGer3SgbYzk0mE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gtjT+8wI/tSjyOukKI2KSllmADQYJtyYP3acbAWO4LXz6wUIshf57N4anMBJ9AUAr
	 DmrED3d4cKt5UOLQmq3UqwyhWW2FGDbkqsESPttqTRw08unDZRJSAs5E/k5DQJ0w7w
	 cmUuAdBSmvKJXlkf9jMwlWDO2jh55WtkQP4SEHj+/licuK0By5W9olKnepdSRHITDd
	 j1Ysj2aCOrF0TJcTJtAu2HQq8r68XPeKIoprW08i/DO0k9tDhiNk2P2hsDgDzuWucv
	 7QABTTQCwx1KdCkqfwcJmotEpr2WZUbd2R18gYq9SXoz9DepOnTB5c8n8NJ4PGwGK2
	 DB9aumKTmZjEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03DF480CEE;
	Mon,  7 Dec 2026 14:03:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B78F6372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:03:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 94D4740683
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5W68SpwOGQRD for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 14:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38FA84064C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=A9ggqBSO
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 38FA84064C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:03:10 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so23224405e9.2
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 06:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796652188; x=1797256988;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f9Ff66XCudUb2unNVwpNU5EZQCkAEQ7xekWuKQvAj2Q=;
 b=A9ggqBSODRHYd1PopZRHkhpKQPd2hCFPmFYA1Mj0GVWXx30xtBizSUvAe5Vlurs7Oo
 1aLM3+ewQh0lDLZJKFW4DIj/WX603cpzielZLFoiYCqpEmfDzS8EDmQ4MI1QpI+Vh3fM
 LZaCzpk1kJWdz2x6FOPOBtfhF1A/o297vr3z8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796652189; x=1797256989;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f9Ff66XCudUb2unNVwpNU5EZQCkAEQ7xekWuKQvAj2Q=;
 b=WwKwnUiBXpfsPfUAz/JUag6DsJfeO6T6tT8vaqZIguJckv+5eeiBRjebszoTFmKrdd
 /U4LllWIHV58fEN/Vuim88Gj5CqzMcGHzdVbQPMdGrPdRm5mYPt9vq2s7qczR81hSPSy
 n0f/so3hDjzZ+0+fjVvPGCAPjXptR2qF5VXegWQTM3GyRD+8bEDUCXj6Yslb/I5EDPm+
 FnfsiymhX9W09N/xa1t6I9fSlnByz9Gn3F1OkUDQDbliBcrWZ8AqvclshgwUf12Zb/zv
 bMHSy6zCweyvSyG8r3RYwFPT/fjm8YwPyf82Ex9+8MUskTyg3uuA/l6gDqtWa10re3jh
 4LSw==
X-Gm-Message-State: APuU4Z9Ugs+XeLn8ab+XDzW6NpcK+aIFZwRym0m50UkLcnZHLCULkjet
 25JsRLlp7wI0eOzoioYl8PJDdHtr+5hcBbu2REbntY9L2p455w6onjhAR45PK2ZNVC9ONwbKeSb
 eS6nW
X-Gm-Gg: AZFdTZeb8NTBRWLfwHJN7QDQwBTGJ9Uy+boK0JJOyiDZO5P3Ytk7z0sj+A3UhTGhuCj
 +stoxnjnD5BGJPMBkpbRGBNOgOqOqsskHXLfYhE5AALEzz8xdzFStPndgccyTBBsygWBm7B7uCx
 7F3U3HtY40icYiQS9AOVOtq60A2DgbOYSom85QgcNY196VCjgC2cp40zn6RUwWmbdWjktuVyhOH
 byEXgx7VHYc9eEvNVd7lwBf9SEUvaPVAYTLMjeIVMCLRODd94ERfETRqPydtVHeg2/7drN+vk6P
 FGWHv/oUWzToWLNtcL+tbpkeeooEpXBxAjEfgVF9QyTqic2Z9ArWwF4LqdzlHt8On5E52LaPIOa
 McZHWUd1eUShaBC98s/0b1zP98zlSSW0EwCaK3INSE93RnAlRyLJy/a1Eh0OKxPiNi/0jiEubot
 4STBj2FTarQMvIjBl3xKvGXaydk/NBPtk7ADAbjUZcR7Vh15hXQe7Mx65JoKG2LN44LTmOv7FEf
 axqi8ZhWO127+FcZ4nrK/e4x7Iks9kRZXF12ItdC0xr/7nXrCpxmGtyu4RqB1xU0VIAL2QVCZ0X
 IN3cYGrzjJgOnRjFnS9x5jAwACKRVOZGKQryce1iOoytXcdcpE9Kx9xXsvR3BoQfW9GAt3SwaHV
 5dKJLQz2pDFa8uPjo4yUKtnSWCsrFHB7bGuG/WvmGL65FDkplui5wo3is+mEF5x+OlfsOz4jz9R
 b33c7j6HOUnH0MlbdUSE41ZBv9Fg==
X-Received: by 2002:a05:600d:12:b0:4a5:26b8:4507 with SMTP id
 5b1f17b1804b1-4bbeb8d54c8mr167994095e9.21.1796652188488; 
 Mon, 07 Dec 2026 06:03:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm414910425e9.5.2026.12.07.06.03.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:03:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon,  7 Dec 2026 15:03:02 +0100
Message-ID: <20261207140302.352381-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/atf: bump to version 0.27.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The release tarball was generated on FreeBSD and misses a file
required to build on any other platform, so add a patch providing
it. The fix [1] will be part of the next release.

The hash of COPYING changed due to the conversion of the file to
markdown, the update of the copyright years, the addition of The
FreeBSD Foundation as copyright holder and the update of the list
of relicensed code. The license terms are unchanged.

Release notes:
https://github.com/freebsd/atf/releases/tag/atf-0.27.0
https://github.com/freebsd/atf/releases/tag/atf-0.26.1

[1] https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 ...ubs.subr-missing-from-release-tarbal.patch | 48 +++++++++++++++++++
 package/atf/atf.hash                          |  4 +-
 package/atf/atf.mk                            |  2 +-
 3 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch

diff --git a/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch b/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch
new file mode 100644
index 000000000000..d12e6d40c07b
--- /dev/null
+++ b/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch
@@ -0,0 +1,48 @@
+From d923218ab43fc1a95799ae7355f9538911ca292e Mon Sep 17 00:00:00 2001
+From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
+Date: Mon, 7 Dec 2026 14:20:25 +0100
+Subject: [PATCH] atf-sh: add os_stubs.subr missing from release tarball
+
+The 0.27.0 release tarball was generated on FreeBSD and ships only
+FreeBSD.subr, so the build fails on any other platform.
+
+  make[3]: *** No rule to make target 'atf-sh/libatf-sh/os_stubs.subr', needed by 'atf-sh/libatf-sh.subr'.  Stop.
+
+Add the file as found in the upstream repository at tag atf-0.27.0.
+Release tarballs will ship it starting from commit [1].
+
+[1] https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924
+
+Upstream: N/A, the file is already in the upstream repository
+Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
+---
+ atf-sh/libatf-sh/os_stubs.subr | 20 ++++++++++++++++++++
+ 1 file changed, 20 insertions(+)
+ create mode 100644 atf-sh/libatf-sh/os_stubs.subr
+
+diff --git a/atf-sh/libatf-sh/os_stubs.subr b/atf-sh/libatf-sh/os_stubs.subr
+new file mode 100644
+index 000000000000..201aeead6f33
+--- /dev/null
++++ b/atf-sh/libatf-sh/os_stubs.subr
+@@ -0,0 +1,20 @@
++# BEGIN `os_stubs.subr`.
++#
++# Copyright (c) 2026 Enji Cooper <ngie@FreeBSD.org>.
++# All rights reserved.
++#
++# SPDX-License-Identifier: BSD-2-Clause
++
++atf_require_kmod_supported()
++{
++    false
++}
++
++atf_require_kmod()
++{
++    _atf_error 128 "The current OS ($(uname -s)) does not support atf_require_kmod."
++}
++
++# END `os_stubs.subr`.
++
++# vim: syntax=sh:expandtab:shiftwidth=4:softtabstop=4
diff --git a/package/atf/atf.hash b/package/atf/atf.hash
index ac6fbcd3b1b9..5dff37a81a44 100644
--- a/package/atf/atf.hash
+++ b/package/atf/atf.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  bae70930bef565faacb95b10e5673601df0d7f25db720cc735060d115c92ee73  atf-0.26.tar.gz
-sha256  2a15172ddf6386297734c9800c899e6e8dc16c5a03931dcf95a9ab321a24cfe4  COPYING
+sha256  6c3b7f21ed3a21703616c00594ba26ef4376ceccccced8f297776555f5526c92  atf-0.27.0.tar.gz
+sha256  5e11ace1a775f6a11fa471b87d898712c25a427016ff8f895b734114d1c7f2ce  COPYING
diff --git a/package/atf/atf.mk b/package/atf/atf.mk
index 8db1f92d5904..13dbc449dfb7 100644
--- a/package/atf/atf.mk
+++ b/package/atf/atf.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ATF_VERSION = 0.26
+ATF_VERSION = 0.27.0
 ATF_SITE = https://github.com/freebsd/atf/releases/download/atf-$(ATF_VERSION)
 ATF_INSTALL_STAGING = YES
 ATF_LICENSE = BSD-2-Clause, BSD-3-Clause
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
