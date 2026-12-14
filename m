Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F88F606A32C
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 18:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sLG8lo/v;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=FrxjrL1s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7375C80E9B;
	Mon, 14 Dec 2026 18:09:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id erUQYRFZleuB; Mon, 14 Dec 2026 18:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 626B880E01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797271749;
	b=jbuqsPLZoj1QSrvf7WxKrzwqb2yb2WiLWmWEDaOk7twmz8jTZCOaDsWi02OqMdBfnqGs
	 LEbW580hbuMoD6LDXFM6wPScOaiZ/TC+54jxoblgG0elScBR34RNek1ZUw4gluroET/w8
	 ZDqicEKCe7u9herdbCuC5Wr/GxtygiAbtqThylub+pPduAprrqq9ctO9cNYHz4LzcT7k6
	 EHgVcrGo7srV8aMO9VcHl+XwZuZ6YtBxmlMtzW80Yom7oDRI1topaVuYg1zA0vBWHpO1v
	 ZdO/T95NHNog9KlJ1zSD9Ca3/kzxGk4vlHR/O3xKulTBvTF4ulJQvPnUdhFpM+Qp9EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797271749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UZgE88ytpFopF8eCG1xcsc2K+kL3PcxPr6UAETGRCpg=;
	b=QBl+GtuERB0Od8IhTI8jtSJZDCeuu6Dgo61Jq7bD+b4Mhq5upy1y2yIy15mnmOKD9O1w
	 y+Aa5EA4BDL5k+Vprdm2B7CiUOLUdOZlMzMx6wL3b3INibJJ0dh3m9KDi0fu68Ldps0em
	 TiQkITKiSqasH3WHuiSoZyW+SC9eJ4tvH5Py8qMyvuPKC8x8gB+d3zcqX0YroaHpnGczC
	 mbzvHxjxEKOzZc6xxaUc7qxxcrVSLcac4I/c0XdPaUm5Zf9s08j/v8oZgNGcdPZ/fAx2e
	 L6ifTXzyeFRUA8ug7sYYOsQzl3I1HlcecNbu7aasS+k+TUQyJ4nHvJt3MDfLLK8lAig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797271749;
	bh=UZgE88ytpFopF8eCG1xcsc2K+kL3PcxPr6UAETGRCpg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sLG8lo/vVpBZ/bPSo5EzNBRle09G8wjgcYfSjdR6yHUG6VYV0XeZ2vzhE90Ebyugm
	 8l3pobqwTEjkPVFHVHONkSVaPFSl9XAcOOdsvZjKFLAfUhuLseTeuulnRyLp7+BlTG
	 A3gll7b0FZyHMcZx9kc9opKciS9IysknhILDRdbJzi2yOvbMdAmELC1Cuke8HguZeh
	 Qqz6iiy+LuM1JFtEg6vwE8ZlweWhcPACB9KFOZgfrmGVCmKtDbBZ0gY0tav4Nt4atS
	 O0vgNXnwDTNZPXsW3VpIUm95QA7z0NVu642Q6ZU5X4uQdE9fUFn6vwP80eRd7ef43z
	 IK/j6FRFEH0jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 626B880E01;
	Mon, 14 Dec 2026 18:09:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E7DBC4AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:09:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CE09E60678
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 84QrXpSimFQB for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 18:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CB346065C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=FrxjrL1s
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CB346065C
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:09:06 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso29793655e9.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797271744; x=1797876544;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZJ5ies0Ak2H8PTXUbyJ6TeAKQS7y1nk7Puk3cvi8pic=;
 b=FrxjrL1sS7OTbOO+nc/QKoViisJFRvvvVJZXiOzlCH1CNBvfoBc6kbWF11zSsfsTNK
 K7bm0umBB4sWqlUqf2N6hTmlM/TdanzwOnn0BCiosseSG2zZkh2+ATnyfWS8j3+oOKZr
 eO9Lp+gQYlbqJzkK0PYFQojgeaScBhCKZI8sc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797271744; x=1797876544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZJ5ies0Ak2H8PTXUbyJ6TeAKQS7y1nk7Puk3cvi8pic=;
 b=sDLQswOjyKRPojWGYeakcpmT8DOQyNwfV9Qh3a9xuCE36ATWx/aeajOiFd2gWNlSN2
 xB96i6G820rWo4HTVDovAzCfDhnbfsYa1ifBvDssOAn9HuDlKAP4WkY1+fIGwVxUc7WZ
 xTfmD3jaNQDYTKzxpFy/BdXZ2vGmCefPs/cdVnEQyC8OvI2qR9wm5+VqhFd49yj8S46q
 VOPQOF02lvYmfXFFFKzMcaxMVaMdeKTdfCAawal66vxpWEmVpUve8qteJRQ5g99KnKd5
 PC3T/LuvoiapaJCCgsalBVbtAcwtpx8KKjMYKf+WWebSzbuLFd2DwxAb7PKroRrsxIW/
 uSow==
X-Gm-Message-State: APuU4Z9irzcSSa8JvIoPPQ2p0MK8yU6Vdxx7ES8jHyQWgJoPfQNqFv0d
 qHIhoC9KWSdNvPBfgOaFIEer5KhCZHhdemerlL70mvE2hvdkwtw10GzxfCf3psl7u13toZ7m3ds
 IhrYi
X-Gm-Gg: AZFdTZcbqGzRlKCFcFlC6plWRum4FfkybEo2b0EEeV61zST9LD8pVnYtPzEJ90VBaqF
 j8nBzdKDget29XV/xOw4jBmGbUyZBAb8WTjBYH9yvX8zll+jk/eZq9/EUQsJh52GsvjISsRFGYd
 wGTAml0kJXqsEm6BroOXbF7FOnvBda8+J/N+LLzP387FVRk64OnjVRc72p3+8ErWGgf1Jv3PTXN
 VRIhjonyQ8G/5aEe7rpYN2wKUYTWRpqtoWbzgDUh3QyvSMjXCFhH0A1H++hAwGFJUI5WZC1nWq0
 3MW7nVeX+2ZxP3FjpJU0u9WHAdROTBNAwDbiEBBrh1E7FpNcBI1JDFsWClnnlSjrD0ps1MeIMc6
 c4tM1eT97e0D2cbkzJluPkbbcKqCTGfke89XsFIiA7YcPC5hV6fnk49ANvKobISIYYzvFi6XRFH
 k5MhoF6FIw9c5P2n3ciCIY8ZVm0WymAucdwwqAKeF1cFUoAfGlgnJarALLPvDjJ61YJ9LChOMno
 VmRd1ev972YOmkNfgF2WaOq4TDu5qKIwZCFJe4N0TKHZLjGDH3LdjjF41C7RGC+oug5AWOUt3oQ
 c87N8JzSgBCOuc6p2rKSton65shFRtIUs6I2MkxEMEOL0bPclMq64JqKjz2wk6Wyg6CXYKkPN9p
 solyMBKnLbolhvYyzcWaSAR3TVmWrGAShtOkBN+pPtTLFgpi11TCaX9AbKV/Qp4cYu5NVu7PSyH
 rdoEXjGdBTT0lw2yYTctki64sPf2Us
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bc88d50af8mr108970415e9.17.1797271744177; 
 Mon, 14 Dec 2026 10:09:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm333971695e9.1.2026.12.14.10.09.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:09:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 linux-amarula@amarulasolutions.com
Date: Mon, 14 Dec 2026 19:08:58 +0100
Message-ID: <20261214180858.812011-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/atf: bump to version 0.27.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop the patch, since the release tarball now ships the missing
file [1].

Release notes:
https://github.com/freebsd/atf/releases/tag/atf-0.27.1

[1] https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 ...ubs.subr-missing-from-release-tarbal.patch | 48 -------------------
 package/atf/atf.hash                          |  2 +-
 package/atf/atf.mk                            |  2 +-
 3 files changed, 2 insertions(+), 50 deletions(-)
 delete mode 100644 package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch

diff --git a/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch b/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch
deleted file mode 100644
index d12e6d40c07b..000000000000
--- a/package/atf/0001-atf-sh-add-os_stubs.subr-missing-from-release-tarbal.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From d923218ab43fc1a95799ae7355f9538911ca292e Mon Sep 17 00:00:00 2001
-From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
-Date: Mon, 7 Dec 2026 14:20:25 +0100
-Subject: [PATCH] atf-sh: add os_stubs.subr missing from release tarball
-
-The 0.27.0 release tarball was generated on FreeBSD and ships only
-FreeBSD.subr, so the build fails on any other platform.
-
-  make[3]: *** No rule to make target 'atf-sh/libatf-sh/os_stubs.subr', needed by 'atf-sh/libatf-sh.subr'.  Stop.
-
-Add the file as found in the upstream repository at tag atf-0.27.0.
-Release tarballs will ship it starting from commit [1].
-
-[1] https://github.com/freebsd/atf/commit/bffebd59578e5faafcd111c31ccebdfaef622924
-
-Upstream: N/A, the file is already in the upstream repository
-Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
----
- atf-sh/libatf-sh/os_stubs.subr | 20 ++++++++++++++++++++
- 1 file changed, 20 insertions(+)
- create mode 100644 atf-sh/libatf-sh/os_stubs.subr
-
-diff --git a/atf-sh/libatf-sh/os_stubs.subr b/atf-sh/libatf-sh/os_stubs.subr
-new file mode 100644
-index 000000000000..201aeead6f33
---- /dev/null
-+++ b/atf-sh/libatf-sh/os_stubs.subr
-@@ -0,0 +1,20 @@
-+# BEGIN `os_stubs.subr`.
-+#
-+# Copyright (c) 2026 Enji Cooper <ngie@FreeBSD.org>.
-+# All rights reserved.
-+#
-+# SPDX-License-Identifier: BSD-2-Clause
-+
-+atf_require_kmod_supported()
-+{
-+    false
-+}
-+
-+atf_require_kmod()
-+{
-+    _atf_error 128 "The current OS ($(uname -s)) does not support atf_require_kmod."
-+}
-+
-+# END `os_stubs.subr`.
-+
-+# vim: syntax=sh:expandtab:shiftwidth=4:softtabstop=4
diff --git a/package/atf/atf.hash b/package/atf/atf.hash
index 5dff37a81a44..cc65b0a927b9 100644
--- a/package/atf/atf.hash
+++ b/package/atf/atf.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  6c3b7f21ed3a21703616c00594ba26ef4376ceccccced8f297776555f5526c92  atf-0.27.0.tar.gz
+sha256  21b65b788f504eed3b19bcd3f8eefc972d67b274c4a367f2524ffe158f3986ac  atf-0.27.1.tar.gz
 sha256  5e11ace1a775f6a11fa471b87d898712c25a427016ff8f895b734114d1c7f2ce  COPYING
diff --git a/package/atf/atf.mk b/package/atf/atf.mk
index 13dbc449dfb7..e25f60a3ca04 100644
--- a/package/atf/atf.mk
+++ b/package/atf/atf.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ATF_VERSION = 0.27.0
+ATF_VERSION = 0.27.1
 ATF_SITE = https://github.com/freebsd/atf/releases/download/atf-$(ATF_VERSION)
 ATF_INSTALL_STAGING = YES
 ATF_LICENSE = BSD-2-Clause, BSD-3-Clause
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
