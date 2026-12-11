Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613E9606A690
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 09:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UxKpBJmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=kuUlILaP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34837406B2;
	Fri, 11 Dec 2026 09:41:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h1C8bbcyABFS; Fri, 11 Dec 2026 09:41:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D13E406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796982115;
	b=o3OihTDZo6Etq76HnaAv7Ywe60k5+In04bwh+Z8YJIKk3YQ58LN34v9j1+ouy6fqMEF4
	 alXl7c+sr4bauPczJUSC9aK/CFVBcTABelPWFX2T7FJifkd8uyI3JlEQnehlM4CIvn3Vr
	 5gkiJ5Hf5G3m45tNHJlmxgj42XXuAYBcfHurALL1wWWxUliO7ms1U0fOerPvZfhCsHNlD
	 lwf2VszEn6T9klsFDhnBLKYL/+UAmhHcafbWpAqV/cC7mjv4nhqmx2HDaix8naa1O7RLC
	 KbCzhsMPmvYuzvhNvWLSLS2Jn2MuCHW2TMr4WqZqHHdI3KxN6Bazu1ZGd8TqRJQoY+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4hEgoI6lbMDj+hu8xYoZSDaJ/+lI8YYNQEcgr8iD+SE=;
	b=Wtig/AHWyNWf6IWALj/0IINmZJVEPRsRgWtH7xiYp0vFwHnlgMqL6TdUQZd2r4A0B32W
	 WG7/WvMPNOjUZ9l5U/xSp3qMieDaZMqxjhQ21Fv/w4BJtoYhgr1bFd5To3IsEzvF52e7f
	 ZtXTj/bs1Dbt3VTOB2fFKl3yUCL1zgQWXmjRrSDau19Znzhtz7fzPNypovk4I4+EH9K7K
	 bSXkE4DNVQUWasRA+bDHJH6h8dCxp6rIe0BaeQE3TMK+vxVeKIcoXMY6WHbDZGeWrHgUi
	 NMxtlddgtMFVKYIiMY+LqtEi/Ka2jaH8dpgJuhGp8DaNm6cZrlW2ISFzRgxG9nUJFZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796982115;
	bh=4hEgoI6lbMDj+hu8xYoZSDaJ/+lI8YYNQEcgr8iD+SE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UxKpBJmgWNSJbM6jDG9irdObzdtY+7xvWjjY/oTJUYtwYgvBthAp77lkZny0TXVCy
	 rItv11+XbDg8MlJ37OPU/YrBWEZwm69nMyMt5TH6i7N4A59VwZEJZQSF0CBuPgSdmA
	 g1if7W+eTy5kWsWIkA+/Tc9DrcN/9UuehmhrdfKOx5oymabmOTiugYIC9+iJhP9iZo
	 OdNzwi7OEaZLTyNZP4Fz5SJS7AHg9ulckyZpRxSe8zINLVQpLxR53jKXJOvNs+bAVM
	 ena36RPstQJEtfq4wqb0uGDQXvhQEKDR/VFREM2r9Rx6JpNWxm6L/Hq3O9oPPWR++T
	 6hogpx1llrYdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D13E406CF;
	Fri, 11 Dec 2026 09:41:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD9841BF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:41:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF45480A76
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:41:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQtvV2a2Logy for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 09:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FE9B80965
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kuUlILaP
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FE9B80965
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:41:51 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c516a192844so75920466b.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 01:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796982109; x=1797586909; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=568OlbOVy6spQMICuRH83nyanNRS3v6RpMcfNtDBLyQ=;
 b=kuUlILaP+sGAN1msZPHCnD8HyBBidSXJ/9LTb3qNVdGlNLn+G2QCBLMgbhKCly32k9
 vH+ySJFk6o3iJQNKoAglGXR9q5KPWBD+2Hp/T4yITGA7XYeWg+t+1byvC04qXCJsZcOM
 jGPfS5jyh1rO7+fisVm98XCjHZqCzZ0V/t9DjrFdNMel7QyHyGh8QBGaY90mLFPpjxjK
 Qu4ACcSE6IeCaaMmmghTxraT1anG2L6CGGh24E+pu62iCwZofu84Q0MrD0PHpkIZzryK
 TaqOPhj86eEM31UWwV60nYONNPssLeZ4d2Bd0TDFCCK/pE1yLjpPhw7PVmhEBgVY8Cqj
 +k0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796982109; x=1797586909;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=568OlbOVy6spQMICuRH83nyanNRS3v6RpMcfNtDBLyQ=;
 b=T8SzM+p5RX+V98Rr5kbW6l+nuOfVvw/mX92a+XSReLzEJSYME836BHWeEnjc21ovQo
 XNRTz/AL9Jykl48y1e+ajMxKRYNMUl+audmXUohd7ZGlP8Ca+OkDoc/DKeCNPV/tesCc
 aqNGqTNhfSbhk2nvLRj0siegdSM0E7WTUuvqLD9KPLHz6uiNr8uT+qx6wjBy83PIXZD3
 dhibuRmKbVXJquOu63WIQ8lVy4r5w8/jQ6NI/t7Q4pKeNe3e47SLh8knCcU5X9pz/Jij
 3ePOMjNTaicuHTRZyQ8V0pZBzzCASmLDjTWwY7nHzfqN9v/6acSgTrHhyr0WIbFsYeAT
 sPJw==
X-Gm-Message-State: AB4q+uEGoXoIbSRvAGTEmBLXqZPJkqIIGmwBriu/lp/Pz2sgMjEmDOPy
 k1Qfrlah413bh9pagi5q68IIWbaEpAHCwuW0dPKmz7VvMHcByXTdhuLR1vcR7A==
X-Gm-Gg: AZFdTZegpkLwwuIRZcXeTlg/Xyps8vysvnCIW4spkIusX78IeuioJUT3l7hu4H+am2g
 VTXDhpoTqNxgbhMdy9gC+WYD7cBLP6KeYVRrouK2jqvJYI/S28blKv003Q5dd8eJ+plwDGoFAnU
 RewXmHMPqwBJYHeLMYTsDuBNqLbWcocSLsc7ZBbA15QZCDVQ4qkMREupAnjbpFAXpG1UAsdPPhY
 xQfvg5w2pIGfR5Q8xWvYVOwCVd/XhAA8Iq92NG9NWU/oGk0otfgImmwJTc/vJSFuXwdZzk6lqQ3
 nLv9G4LT+5bnMO6x5ZET4ohaES008iddCkzfqKpiku+Hqe/ptMRqFiLAQfIMQDL6pRZT+B9W+Wl
 deBZvd/lfRD5GC4MvR8i9bfo8efu/eAJt8GH/QHfGphn/FYdKaqqYkRFHTrTSTIRxi1GQB6NKD9
 Yo5/tUcH2sapjOO2VJOtpsuzvYTGCQdQAARbxFUsfeA2SYlSth3RsWWvBRfNE4huk/wriKNqKUg
 /+pVbLw95VkikXv1u1VpamRIkcPaIxVRa+3DbWu+7MDDxlRsrkDxpA0F6kO6C+VUNQYxQ58GN2T
 wkqLB9dJ1LWfFMTG4Lf9ef5mZyW+kHaslyLn43NSCxkPIowEWG7yDJmyCu657/fmBravK7xip3s
 6lksiWbi2
X-Received: by 2002:a17:907:8e95:b0:c29:f5d5:5a9c with SMTP id
 a640c23a62f3a-c55d12083c0mr121363766b.38.1796982109242; 
 Fri, 11 Dec 2026 01:41:49 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc2d73sm62241166b.68.2026.12.11.01.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:41:48 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:41:48 +0100
Message-Id: <20261211094148.319487-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libical: security bump to version 4.0.9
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

4.0.8 fixes several security issues, among others:
- an out-of-bounds write when decoding a vCalendar BASE64 value with
  more than two padding characters;
- a path traversal through a crafted VTIMEZONE TZID when resolving
  timezones from the on-disk zoneinfo, which Buildroot uses
  (LIBICAL_ENABLE_BUILTIN_TZDATA=OFF);
- property injection through CR/LF in values written without
  escaping;
- out-of-bounds reads, unbounded recursion and endless loops found by
  fuzzing.

4.0.9 makes icalfileset_commit() create its backup file with the
permissions of the calendar file instead of following a symlink at
the backup path, and fixes more parser and recurrence bugs.

Drop patch 0001, merged upstream as commit aa1dc36d0876 ("openssf -
check that -fstack-protector-strong links") and included since 4.0.8.

Release notes:
https://github.com/libical/libical/releases/tag/v4.0.8
https://github.com/libical/libical/releases/tag/v4.0.9

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
This patch applies on top of "package/libical: fix build with toolchains
without SSP" (still pending), which is needed for 2026.11.x:
https://patchwork.buildroot.org/project/buildroot/patch/20261028113423.3132059-1-yegorslists@googlemail.com/

 ...k-that-fstack-protector-strong-links.patch | 61 -------------------
 package/libical/libical.hash                  |  2 +-
 package/libical/libical.mk                    |  2 +-
 3 files changed, 2 insertions(+), 63 deletions(-)
 delete mode 100644 package/libical/0001-openssf-check-that-fstack-protector-strong-links.patch

diff --git a/package/libical/0001-openssf-check-that-fstack-protector-strong-links.patch b/package/libical/0001-openssf-check-that-fstack-protector-strong-links.patch
deleted file mode 100644
index 03f085a052..0000000000
--- a/package/libical/0001-openssf-check-that-fstack-protector-strong-links.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 83314b5b234e8775e787aef0e6f713dc8b105ded Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Wed, 28 Oct 2026 06:07:44 +0100
-Subject: [PATCH] openssf - check that -fstack-protector-strong links
-
-check_compiler_flag() only compiles the test program with the given
-flag. However, GCC also adds -lssp_nonshared -lssp when linking with
--fstack-protector-strong if the C library doesn't provide the stack
-protector itself, e.g. uClibc-ng built without SSP support. In that
-case the check succeeds, but linking libical fails:
-
-  ld: cannot find -lssp_nonshared: No such file or directory
-  ld: cannot find -lssp: No such file or directory
-
-All the checks following it fail as well, as their test programs are
-now linked with -fstack-protector-strong.
-
-Also check the flag with check_linker_flag(), so that it is only used
-if linking with it works.
-
-Assisted-by: Claude:claude-opus-5-5
-Upstream: https://github.com/libical/libical/pull/1472
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- cmake/modules/openssf-c.cmake   | 4 +++-
- cmake/modules/openssf-cpp.cmake | 4 +++-
- 2 files changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/cmake/modules/openssf-c.cmake b/cmake/modules/openssf-c.cmake
-index 7f30d5b4..c701d078 100644
---- a/cmake/modules/openssf-c.cmake
-+++ b/cmake/modules/openssf-c.cmake
-@@ -89,7 +89,9 @@ if(C_SUPPORTS_FSTACK_CLASH_PROTECTION)
-   set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fstack-clash-protection")
- endif()
- check_compiler_flag(C "-fstack-protector-strong" C_SUPPORTS_FSTACK_PROTECTOR_STRONG)
--if(C_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-+# the stack protector may need libssp at link time, which is not always available
-+check_linker_flag(C "-fstack-protector-strong" C_LINKER_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-+if(C_SUPPORTS_FSTACK_PROTECTOR_STRONG AND C_LINKER_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-   set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fstack-protector-strong")
- endif()
- check_compiler_flag(C "-fcf-protection=full" C_SUPPORTS_FCF_PROTECTION_FULL)
-diff --git a/cmake/modules/openssf-cpp.cmake b/cmake/modules/openssf-cpp.cmake
-index f6cc7975..c38dd6c8 100644
---- a/cmake/modules/openssf-cpp.cmake
-+++ b/cmake/modules/openssf-cpp.cmake
-@@ -89,7 +89,9 @@ if(CXX_SUPPORTS_FSTACK_CLASH_PROTECTION)
-   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fstack-clash-protection")
- endif()
- check_compiler_flag(CXX "-fstack-protector-strong" CXX_SUPPORTS_FSTACK_PROTECTOR_STRONG)
--if(CXX_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-+# the stack protector may need libssp at link time, which is not always available
-+check_linker_flag(CXX "-fstack-protector-strong" CXX_LINKER_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-+if(CXX_SUPPORTS_FSTACK_PROTECTOR_STRONG AND CXX_LINKER_SUPPORTS_FSTACK_PROTECTOR_STRONG)
-   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fstack-protector-strong")
- endif()
- check_compiler_flag(CXX "-fcf-protection=full" CXX_SUPPORTS_FCF_PROTECTION_FULL)
--- 
-2.34.1
-
diff --git a/package/libical/libical.hash b/package/libical/libical.hash
index 40063dece3..1f7a8023e1 100644
--- a/package/libical/libical.hash
+++ b/package/libical/libical.hash
@@ -1,5 +1,5 @@
 # Locally computed:
-sha256  47c05bc96e41416578cf1803bb2ba3f8d292cb17d5ac2fca539dee922bae8a94  libical-4.0.7.tar.gz
+sha256  7f3769bc420694630b81bd0a49a7031efabaca78d6b797afd276ab8f045b1e58  libical-4.0.9.tar.gz
 sha256  fe5ebb1ff742efb28112295d0f021c7b0171dbb3cbe27cd1dd1a628fefd3b4bd  LICENSE.txt
 sha256  3f3d9e0024b1921b067d6f7f88deb4a60cbe7a78e76c64e3f1d7fc3b779b9d04  LICENSES/MPL-2.0.txt
 sha256  fa6f36630bb1e0c571d34b2bbdf188d08495c9dbf58f28cac112f303fc1f58fb  LICENSES/LGPL-2.1-only.txt
diff --git a/package/libical/libical.mk b/package/libical/libical.mk
index a8e6418352..099d20e510 100644
--- a/package/libical/libical.mk
+++ b/package/libical/libical.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBICAL_VERSION = 4.0.7
+LIBICAL_VERSION = 4.0.9
 LIBICAL_SITE = https://github.com/libical/libical/releases/download/v$(LIBICAL_VERSION)
 LIBICAL_INSTALL_STAGING = YES
 LIBICAL_LICENSE = MPL-2.0 or LGPL-2.1, BSD-3-Clause (icaldate), MIT-like (libicalvcal)
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
