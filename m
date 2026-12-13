Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A771F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ATcIRtzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PSef5OW9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 879C3605DA;
	Sun, 13 Dec 2026 22:04:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H_BlC7i8a3nF; Sun, 13 Dec 2026 22:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 920CB60699
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199445;
	b=eUf+9JHlqRy+4ivHiMBsMf/ZpoL6J2BbUgVCXqHoh6m+YRUukCs38UF4eMz6AyBjxafI
	 AbsnIzcucbw43EWl5ndU358+10ubD0y4BFpldZZDnDd6rvjmFmXI034AxfEXHjtsqi1DZ
	 vwpPqzhNs10/KDHCDSz4zpgDYhnJMX0LXQh74UGigKdUShZkFXzLcoi90gsZczZNYKgvB
	 5kMjSO8BXD/EoEPX1GB6H3ba7J40HVxt+N6bnv6bkEDHwdMKb07LYJ2Mi8s/uEzJZHEbg
	 AKbhrZsvsB95h7QkA2WBiLXQIS3aA49h7SgoOfVjmBkLThrB49FHZt1J4pU8h01Dsng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZSBuhptI2bGq1uvubk1de5Rln4gKcd5EGGaLJDurq+M=;
	b=bZ+PtE1M63leYFfpeJBel2qPZjN0iM6P8hviY2wPcIam/eFBbwHbFBdiN1trmKimnDVd
	 UkOFkHqrq4NNn6weSEq45hEFjcE+TbXwQ5hE1oHgRl78CLTqKGf1Wub4C4fzXF5kgVvgQ
	 Pr0wrIVUe7VGN7L8Q5WgOgx2mTx16i8D5zAol5NlybbWrnRK1sZCoxZqO1OXE3d06Ger0
	 UlcHZIxsEKuCIN+fW4usSBqhUNgCx/e3JRrH0lxJESHIRYTn2tMjWE4QYLqdRxbwUB5Sb
	 9WfuUq+OAoFPIht8QVwFyvn0L+EZLcc21GZquzl9IErXvXVYvCAvf3V91/g9mUiNegQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PSef5OW9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199445;
	bh=ZSBuhptI2bGq1uvubk1de5Rln4gKcd5EGGaLJDurq+M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ATcIRtzW8GPnRzbDYavurR5yVwyEcnIvlbf4kAF+sHjtZSvn4fuzw8iF5pviXmbTD
	 8NxTTfFgZkNtcpW9QTs8wN+B0n3TgAcsveV2lnfPdigVDo98WqXnlvC0Lf0NUdi8rl
	 V5Vtg+NEyrbgIYwbQfE8w5z1xxC0cCdf2ntMx+3bIackubOGrN3ZMK1s5i27C3uI9h
	 mudJfyXMEZBLIofu1SLHvqOojXzrbytGcm0ewC2Bx6jwlZeLP2HhKt9GAJpOJ3L4ay
	 wFWQzVZKnk3nnBDxCmUAu/5z8kIrL0xsrKHnQritCCmTieJNSASDlA7qjl/BBChjsW
	 3Ria8CWWZrYdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 920CB60699;
	Sun, 13 Dec 2026 22:04:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5A018F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBD6D606BD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cXdqYHszgkxR for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9DBFE605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PSef5OW9
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DBFE605DA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:00 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfixYDUsW41bcrfixfQgA; Sun, 13 Dec 2026 23:03:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199439; bh=t55oMbANVo0VMyP4QfMrI0k7R/ePf1ozUKythGxCM2E=;
 h=From:To:Subject:Date:MIME-Version;
 b=PSef5OW9twy9Q/iiHDnOjtdWqle1HGtPobktfJ45VLTVTjTuuR0FN2HkSg+uwgX7U
 t2yHjkJ8DcfnLfAjZJB9qO0I96Pz8IYpBZ9tXf+gjgq/cq2k2S8i4GPuxbpyYjgQOy
 O9a1aj85rXj61Ff57lBWmX9npQtvU34CfvE2nuQN9mXd0cFkoDtVhM5Wq8UOdfWCoq
 P/9iydiCR2U8ZVW2krqI4Tq39oKsOrLEPVMvpWVDYYjPk0GsMpJXJ+xMb2+wt9JezN
 luQhUyxORlOYTSgBDbOLmTamFxpMUTjPBthjkUJQmbsVuGuRoEEVaeXzolxQ9F0Spo
 TtlIfNI4QDLtg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:55 +0100
Message-ID: <ae3697fc7e6846bf1adf3b1cb2e04cdbac8557e9.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH/q6bIgJtWtflaS0mNOUg4ZVkchpsaSaS3K+wnR9LZz2vyc59C/fVrMcEYAYtWdthA6nxUeM46O4M/UC9Fzu3ajlzulM+nVljoBeyyhYYo0XQZM1uWs
 bxq/XpjQsQt5fM3jQbkOByR0BxhOhkyF76ecFXDZ7j3K+y8wgf+9aOd8MfMm6X4NXmzBRtXifkZYvTX/EmKvUKwhcfW+WB/hVXZoBaQEv2UuoGHKAjiTztc0
 ByHeRYrEY9/WPs8mucyFHstKbuiFaxzCRHRm37KoVOJ8ZB6DW9MDcip+34/cbbC6f61g0KEBM50rT8aH5DfDV7whLVQ9+uSSVCGSCEXKUFU=
Subject: [Buildroot] [PATCH v7 11/17] support/testing:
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the ASP.NET Core runtime built from source, on top of the .NET
runtime also built from source, here without its LTTng tracing
support, also on riscv64 and loongarch64.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- check for 11.0.1
---
 .../tests/package/test_aspnetcore_runtime.py  | 142 ++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/support/testing/tests/package/test_aspnetcore_runtime.py b/support/testing/tests/package/test_aspnetcore_runtime.py
index e13c9de8b0..40d35acb06 100644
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
         self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
