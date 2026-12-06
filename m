Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5804F606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mF+sYewl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cWEXfOIR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 351EC80F26;
	Sun,  6 Dec 2026 17:11:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WTejdj11DLPW; Sun,  6 Dec 2026 17:11:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 415AD80F2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577060;
	b=SVV3rtuYKD3HAXHbAKOyYtybuhMdglzcilk57oJcpN7p7F9vwn3yrw5bSYMDRMr29XsD
	 xWJpiF10TVN66nc176owmLUGWAusJbo86vGek/R9a/VImLHWV+1XZKygZJ/ZwdZA8IgSo
	 AnlI6XhzkwGbtE6/e0nFEBA1jCc/D8K9mZUsUwSVOmsl5hMfI8JQIiuMhonKr94IjeVqa
	 aqI0CVD8sHg915BQnLKbQkOMubb2AJ+HTJlxkwr9U7F47KjW5Zt42umhuYpDiTGk0PWiI
	 QTzbEdH7/zCrgo43FxmcMIihVqfNNPypT+t+bo2eHM8yTtxhrGIP/j1eN9R0mPyxGsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M0rriIaCLaog9Xn3iPFYO+ZRevgXgLlb/gvQxcgaUGM=;
	b=kV90b09lSxQc6rtRgWESMegxjxREfqGiy7XiYBNajHb2rXZYrcYXm/j2DiKn3qypVw8t
	 ++TWdF/48U448fqAv+K5AHUpEhFoJLFxQGk+jAUWNiUkbTkVOtFCuXhC5bqwRKrg0VoeJ
	 AJgA6T/EcY2/BLh7rc2IC0E4+XtQ7PPn5OyhoxH3zlnEx3ffB/EONzLfVBy58WYGmSPpu
	 dAohazKPewNC8rdz0IT+OBMysXCqxgTnw1oEhmVza77cB4Gr57Bk6JnYmHJc9QSn/Hy4/
	 HaQrkAaz0Kw4f4RhQu/8PathkOAdMu2r4JvBmUhJPwoZSaWrek6NN2gIwcp6qwdJ2KQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577060;
	bh=M0rriIaCLaog9Xn3iPFYO+ZRevgXgLlb/gvQxcgaUGM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mF+sYewl2SGp2tpSic2MG5FWLntGNpSze0XSr3NWj0twOsbOVuzQ/JouEPRlzp/ao
	 VAO6pDxeoBkr/P/k0qZOGFckyUeGGAxATLpl33aYHpsnbvFxApBxCrwuKbVUnVrqnY
	 4ekukwXBZgvOsQDf173tt5xmNGV29yuFPnQqwitYsmKp/pvnbXMtKc9MzVVizLCgEr
	 c4QhWoUS1FIpLCfThtTXUWnCHa6HEY0aLpvLs+u+BMwkKVs84ddtgfZU42iMeqOjhl
	 zntDrpuhuc32R0aS2JTr8HkjjZRW9zWENk+GtT5TlFv9jz6//ujpTOIa03Y7Qfat0L
	 s/8gw24WAI8KA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 415AD80F2C;
	Sun,  6 Dec 2026 17:11:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B2252C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4D874406C6
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NDQC7R6FwHdF for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C225406C3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cWEXfOIR
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C225406C3
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:58 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFlJx3luzW41baFlJx6pss; Sun, 06 Dec 2026 18:10:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577057; bh=EoYzfAhMAOeA3nTIoDCBcUu/gM8Kqj80079WZpv23IA=;
 h=From:To:Subject:Date:MIME-Version;
 b=cWEXfOIR2q8Ao5obQSpGH/tJKPK2OuTsxyrkUkfQ2a2KSb6nOyJRdm3mwS/7Ngr2i
 5wib+wMKktfDscL4kZDK+/lmYFRHOaDO7vMUf5kIBi0GZce5FP0ZeaWdTFW1BMP0XY
 uZ5dtm4IaMFKM2GvMEUQwR7AqxM5WaNEJPs0mgM7a8sB9VKV1HfbtSP7OA6QNI4B4s
 7RXbw8C3VoIzL430ovL3s170tQ2pqP7PjirA5LAEgv+olbsE9hBGAlh9QM/tDPycHz
 4GaGQK5lLxwaDVbEM2Pzuw+4sUjrCSisLiu+/VXihxhII+LTRvA/3Mo7X8Yzgg0ZQY
 uxfaPbFveINrQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:57 +0100
Message-ID: <20261206171057.2068838-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171057.2068838-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
 <20261206171057.2068838-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCxws+Al6ECnZ0X00nlt0EMieEV7RlMoMgtBcWmpBmb6LKHamAfYJrGgIVnmDiKmAHj8ZeSWOsxmy/uRku22YTbyvCh9hyN8oBKxn7HXwsV23t4uoLi1
 KuWVVw6IgLC5Vd/JrHql5YIpCLBTVfuwqKTHgKExrse8VMZ7f5JkZj13r3MGZDgnwbpO6hx6f0qiXe5TZK3a2+g3Vls+60bgzt2D6ugwwwGi0+i+TgoQZXfX
 5U0HKykMfddkZ3QxasBOVJKKt28bUYIy/FxgIL5icEcaBcBqVPG4oyIZLm09AHyQC6zNdds4NefT/PwTD3vdvLWIodyfxSrLdVJdR6BuOG0=
Subject: [Buildroot] [PATCH v6 11/11] support/testing:
 test_aspnetcore_runtime: add source variants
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the ASP.NET Core runtime built from source, on top of the .NET
runtime also built from source, here without its LTTng tracing
support, also on riscv64 and loongarch64.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../tests/package/test_aspnetcore_runtime.py  | 142 ++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/support/testing/tests/package/test_aspnetcore_runtime.py b/support/testing/tests/package/test_aspnetcore_runtime.py
index b1588f839b..578c5c83e3 100644
--- a/support/testing/tests/package/test_aspnetcore_runtime.py
+++ b/support/testing/tests/package/test_aspnetcore_runtime.py
@@ -4,6 +4,8 @@ import infra
 from tests.package.test_dotnet_runtime import (
     TestDotnetRuntimeAarch64,
     TestDotnetRuntimeArm,
+    TestDotnetRuntimeLoongarch64,
+    TestDotnetRuntimeRiscv64,
     TestDotnetRuntimeX8664,
 )
 
@@ -120,3 +122,143 @@ class TestAspnetcoreRuntimeBinX8664Musl(AspnetcoreRuntimeBase, TestDotnetRuntime
 
     def test_run(self):
         self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcArmGlibc(AspnetcoreRuntimeBase, TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcArmMusl(AspnetcoreRuntimeBase, TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcAarch64Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcAarch64Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcX8664Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcX8664Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcRiscv64Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcRiscv64Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcLoongarch64Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_GLIBC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+# gitlab-runner: large
+class TestAspnetcoreRuntimeSrcLoongarch64Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_MUSL=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
