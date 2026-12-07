Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01C3606A691
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 20:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T8vDXtVW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ONHFTjuk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D31F80C38;
	Mon,  7 Dec 2026 20:40:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lUx0BaN4rC_r; Mon,  7 Dec 2026 20:40:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BE6880C45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796676019;
	b=JqQbh5fNiv3XRPKRA4lFoQ17uhzzTpxEHt36Em1r0wJsgq59jA0zISU7uoYyYGHNi+LI
	 jexNSR+SWTprA/b+q6ceOfXQHueJxSyqoFUubetEArh4YfK0+9+3XZ7HxwlAjZVU6oQcM
	 fHC4l3zBStRsFAO9NXrDSVDydxRZjJE5NA83l3MTWfBJGmodKkgh3osK77RGqJQvYTSRb
	 PFK7k0WiNUwpvd0wUL1rp1ZCu/fRBdKZ7sC1yWky+ShIMCy+ZQiRjXZ9nbJ5dEOwEC4qX
	 YqMHGsNDhKv7xxteNeFZSQ4k5RhAISx77o+Os0VpFt+vnMd7j9VvVFRmNSJFgOZZgnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796676019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YS6BXpU8LveWtdAJJ528isWIIdpz3ACjXp5dyQLbKd0=;
	b=jj1C9jla52XUJgfTmyK9iRHkIrrqsibqVASsKeCS0nA5Ij8kctD43xaDDfgvCrwQVp5N
	 MlnNkszeW3KtPEO6gLtNmxV/fM4jkfChKG8cw/58sM/GZTQ65gdVuLxl5o6GZII2PZeCi
	 02KQ8BtNWfk5PIchMI5XEjFNZUb6JYF5ihbozQZuT3pdvKYH1htIojE9H6TeKK3HFR3sY
	 IrU6PYBv4Idhzh//41m56VPGEM8MwisXgk5Y9fmCLqP8QsqBVFqmuvkGzct0+Uy2v3JzH
	 hUb9qJgaTi46pVSjKjFhSZLa/qehRj9IK8xiJGbTgIGdtnHhfJ9CxbbDqAG/ZQn4vkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796676019;
	bh=YS6BXpU8LveWtdAJJ528isWIIdpz3ACjXp5dyQLbKd0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T8vDXtVWGzML4dbule6rfEkcBqT2O0S6MkKT6CDHm3P5iGputYk+8wW/GdMfStE0P
	 DNZVYcAzrX/f9EipaGsGbJj0LP9dKdmqH6cjDUmLvCIGHlX8HmjsrT5n/6eMXgj9DR
	 KQ60qfZlQpGdG99u/hstcQrOkKhL5l1Jwfv9+WNYTwuhBKQ0nIXKAbgXH07Dp387co
	 dHeuPR0goDCBPcTs3S9he7slABDJwgjEo8QNR/8PfhRS5fHqaqFtcR1WrDBRX3HzIz
	 ZcegWIxmHb6TnSLBz5s+hlJXAcHr9nwTknSQ8CF+l/LHmpeEFWWlNcWhBVCsNKZmHU
	 q1PSv1sVZLzGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BE6880C45;
	Mon,  7 Dec 2026 20:40:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2543C25C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0AF44400F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id saeMirGi6JH5 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 20:40:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A6CE540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ONHFTjuk
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A6CE540082
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:40:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id afVMxcJYm1OaIafVMxTuca; Mon, 07 Dec 2026 21:40:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796676012; bh=VGiKhYk7s2sEjzJpnR6OuzgX9HNUKtwY8JtwAR5i1JQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=ONHFTjukUQjWSjP/aSd8q+fdoUh2HbCDp/DutHJ4gGwk9o0zl+TERuZVdcHXVJzu2
 bNP2NVrszmfDMX7pFb1CtgQsbLOGjcy6QpdiVGyW/PoShN0QT2s31A3d7E95WXmpUy
 c+YA70v3t6uI2Ie6ouCTwug/e7IaRWC682TFMiXUq+5bMUVZ3cpetry7Tm/4q/yvVU
 lppXTEc4Yd3BdwrPDI6OsjhJxS6HSZjTMJNqaiLFAcf9GzMPpTwA84M3b+Xqk5vzQK
 9p/IBhX8Rk7XNAMmB2+resZBKwZz7AWzy2HCTSYXfzJJuvAnCup+cux5PGZp29/iPL
 trmhvL4T6Pj2A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Eugene Tarassov <eugene@largest.net>, Norbert Lange <nolange79@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon,  7 Dec 2026 21:40:12 +0100
Message-ID: <20261207204012.3374819-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHuy9y6g5OTzgNOvB1X9joMJJivNj5VzI6cPk9oEYZSUkUM+uMQ+hmeSZf0T42wxRh0na+6KUvlOPEZgA6f5RbNmf6GIZB1iIuc+2xX/sXOOIO76BwuB
 uFo+R0ZKEfbewzX3BYOQ95fJ/R6yxx4n/H6agnmDwnnup71jiMYTgOZK5rmp8iyDJ7FsgTv0Sr2EFMryePHlPEX+zL0uiPsuR9ca/Avtgn3VaQrK71lyTMTS
 nb9QS/a/2AXz+QFsu/JFXUT5VVL4U3MDBN+Q3S8scvzB77Bp1v6R1njJBX9uYfdRCKbo5LOK3HfFql4QC8Pbcz51OiV7jX1yV1kAFlyQeIw=
Subject: [Buildroot] [PATCH] package/tcf-agent: bump to version 1.11.2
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop patch 0001, the STT_ARM_16BIT definition is now provided by
agent/tcf/services/tcf_elf.h since upstream commit:
https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/512896b9

Drop patch 0003 that is now upstream:
https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/f50d121c

Rename the remaining uClibc-ng patch to 0001.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...tcf-services-tcf_elf.c-fix-x86-build.patch | 60 -------------------
 ...patch => 0001-fix-uClibc-ng-compile.patch} |  0
 ...pdate-CMake-minimum-required-version.patch | 39 ------------
 package/tcf-agent/tcf-agent.hash              |  2 +-
 package/tcf-agent/tcf-agent.mk                |  2 +-
 5 files changed, 2 insertions(+), 101 deletions(-)
 delete mode 100644 package/tcf-agent/0001-agent-tcf-services-tcf_elf.c-fix-x86-build.patch
 rename package/tcf-agent/{0002-fix-uClibc-ng-compile.patch => 0001-fix-uClibc-ng-compile.patch} (100%)
 delete mode 100644 package/tcf-agent/0003-CMakeLists.txt-update-CMake-minimum-required-version.patch

diff --git a/package/tcf-agent/0001-agent-tcf-services-tcf_elf.c-fix-x86-build.patch b/package/tcf-agent/0001-agent-tcf-services-tcf_elf.c-fix-x86-build.patch
deleted file mode 100644
index 5f08fa485e..0000000000
--- a/package/tcf-agent/0001-agent-tcf-services-tcf_elf.c-fix-x86-build.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-From 0a847ca035113540ee44d17f364bf4701fe78355 Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Fri, 1 Mar 2024 22:31:05 +0100
-Subject: [PATCH] agent/tcf/services/tcf_elf.c: fix x86 build
-
-Fix the following x86 build failure raised since version 1.8.0 and
-https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/8df5540c53b862d516ac25f908c2fff4a547b4a6:
-
-/home/buildroot/autobuild/run/instance-1/output-1/build/tcf-agent-1.8.0/agent/tcf/services/tcf_elf.c: In function 'unpack_elf_symbol_info':
-/home/buildroot/autobuild/run/instance-1/output-1/build/tcf-agent-1.8.0/agent/tcf/services/tcf_elf.c:2079:27: error: 'STT_ARM_16BIT' undeclared (first use in this function)
- 2079 |         if (info->type == STT_ARM_16BIT) {
-      |                           ^~~~~~~~~~~~~
-/home/buildroot/autobuild/run/instance-1/output-1/build/tcf-agent-1.8.0/agent/tcf/services/tcf_elf.c:2079:27: note: each undeclared identifier is reported only once for each function it appears in
-/home/buildroot/autobuild/run/instance-1/output-1/build/tcf-agent-1.8.0/agent/tcf/services/tcf_elf.c: In function 'create_symbol_addr_search_index':
-/home/buildroot/autobuild/run/instance-1/output-1/build/tcf-agent-1.8.0/agent/tcf/services/tcf_elf.c:2228:78: error: 'STT_ARM_16BIT' undeclared (first use in this function)
- 2228 |                     if (type == STT_FUNC || type == STT_ARM_TFUNC || type == STT_ARM_16BIT) {
-      |                                                                              ^~~~~~~~~~~~~
-
-Fixes:
- - http://autobuild.buildroot.org/results/8388acf59689ed7e621bdf158483e3df1cf9bef7
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Upstream: https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/merge_requests/1
----
- agent/tcf/services/tcf_elf.c | 8 +++++++-
- 1 file changed, 7 insertions(+), 1 deletion(-)
-
-diff --git a/agent/tcf/services/tcf_elf.c b/agent/tcf/services/tcf_elf.c
-index 1b3900ec..b0b948e4 100644
---- a/agent/tcf/services/tcf_elf.c
-+++ b/agent/tcf/services/tcf_elf.c
-@@ -2076,10 +2076,12 @@ void unpack_elf_symbol_info(ELF_Section * sym_sec, U4_T index, ELF_SymbolInfo *
-     }
- 
-     if (file->machine == EM_ARM) {
-+#ifdef STT_ARM_16BIT
-         if (info->type == STT_ARM_16BIT) {
-             info->type = STT_OBJECT;
-             info->type16bit = 1;
-         }
-+#endif
-         if (info->type == STT_ARM_TFUNC) {
-             info->type = STT_FUNC;
-             info->type16bit = 1;
-@@ -2225,7 +2227,11 @@ static void create_symbol_addr_search_index(ELF_Section * sec) {
-                 }
-                 add = add && type != STT_GNU_IFUNC;
-                 if (add && file->machine == EM_ARM) {
--                    if (type == STT_FUNC || type == STT_ARM_TFUNC || type == STT_ARM_16BIT) {
-+                    if (type == STT_FUNC || type == STT_ARM_TFUNC
-+#ifdef STT_ARM_16BIT
-+                     || type == STT_ARM_16BIT
-+#endif
-+                     ) {
-                         addr = addr & ~(U8_T)1;
-                     }
-                 }
--- 
-2.43.0
-
diff --git a/package/tcf-agent/0002-fix-uClibc-ng-compile.patch b/package/tcf-agent/0001-fix-uClibc-ng-compile.patch
similarity index 100%
rename from package/tcf-agent/0002-fix-uClibc-ng-compile.patch
rename to package/tcf-agent/0001-fix-uClibc-ng-compile.patch
diff --git a/package/tcf-agent/0003-CMakeLists.txt-update-CMake-minimum-required-version.patch b/package/tcf-agent/0003-CMakeLists.txt-update-CMake-minimum-required-version.patch
deleted file mode 100644
index f4cf1a510f..0000000000
--- a/package/tcf-agent/0003-CMakeLists.txt-update-CMake-minimum-required-version.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From db29f70205479f26b557d68db1a74fd0c7342b95 Mon Sep 17 00:00:00 2001
-From: Bernd Kuhls <bernd@kuhls.net>
-Date: Tue, 3 Feb 2026 18:36:42 +0100
-Subject: [PATCH] CMakeLists.txt: update CMake minimum required version
-
-Building with CMake >= 4.x requires the cmake_minimum_required()
-version to be at least 3.5, so let's update to that to fix:
-
-CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
-  Compatibility with CMake < 3.5 has been removed from CMake.
-
-  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
-  to tell CMake that the project requires at least <min> but has been updated
-  to work with policies introduced by <max> or earlier.
-
-  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
-
-Upstream: https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/merge_requests/13
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- agent/CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/agent/CMakeLists.txt b/agent/CMakeLists.txt
-index d5fa5396..aebf2cb5 100644
---- a/agent/CMakeLists.txt
-+++ b/agent/CMakeLists.txt
-@@ -1,6 +1,6 @@
- # -*- cmake -*-
- 
--cmake_minimum_required(VERSION 3.1)
-+cmake_minimum_required(VERSION 3.5)
- project(tcfagent C)
- include(GNUInstallDirs)
- 
--- 
-2.47.3
-
diff --git a/package/tcf-agent/tcf-agent.hash b/package/tcf-agent/tcf-agent.hash
index 910969dd27..2cf94107c3 100644
--- a/package/tcf-agent/tcf-agent.hash
+++ b/package/tcf-agent/tcf-agent.hash
@@ -1,5 +1,5 @@
 # Locally computed:
-sha256  8993a467b80f407d3fdfcacd6ed6dca55e4ba075c986b60874c1a2cba373545a  tcf.agent-1.8.0.tar.bz2
+sha256  43152e7892d0ac62e5ff07cbe54aa6ffa451d409efac79d23abc4c0e38442c86  tcf.agent-1.11.2.tar.bz2
 
 # Hash for license files:
 sha256  f82d01b74a513bd3504d08136026a5ac2a7e6ff62ebcde391fa74aa222d11ce0  agent/edl-v10.html
diff --git a/package/tcf-agent/tcf-agent.mk b/package/tcf-agent/tcf-agent.mk
index 96545004f0..4a7bdb778f 100644
--- a/package/tcf-agent/tcf-agent.mk
+++ b/package/tcf-agent/tcf-agent.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TCF_AGENT_VERSION = 1.8.0
+TCF_AGENT_VERSION = 1.11.2
 TCF_AGENT_SOURCE = tcf.agent-$(TCF_AGENT_VERSION).tar.bz2
 TCF_AGENT_SITE = https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/archive/$(TCF_AGENT_VERSION)
 # see https://wiki.spdx.org/view/Legal_Team/License_List/Licenses_Under_Consideration
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
