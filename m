Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDD4606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=liuGeSK2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LVUbrHLP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 396B680F26;
	Sun,  6 Dec 2026 17:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9EFnBU6tyFbv; Sun,  6 Dec 2026 17:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED45880F2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577042;
	b=YY+dvIWbhSJBiOmH5wIfXdH5OyJhYV/QcW4oHRasQgAhtqaCFVPFhBiFOiN8xyHMJXI0
	 fAOS32Ska/NqxGInuDDMNQUzoY8CUdhjtjoRFQAzBwxG0z25+qy9w2RhCl/jOH/V80jc9
	 y9K+f6JVSgeboxKm0lVvwleGk3xfVVcmtIg0cLEJHqUd+WFUlcvXnxvVeLZWM6JAlShlm
	 LXIcF82pTW+rp02nBrwr9dv7NnBaA5O84AfIA9TOpkH5/cxl/ZFKR1AlVXAW8hHGQeaPH
	 nHXNXHdvsNO6WtVsi1xCoo5o8x+1DeIpGKUFsjeBxNiucS/EV61FApa76utjxmctfig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=cs4PSWBCZ89+lkMF3sE1tEgARkOkr+o7pXjEUOlJO44=;
	b=gyTS7aCgI6P/kOqVLX549DnJru0LkvLPsWq5OqzoSvYu+wgvoO1ckqn9hF1AqdRGvSpb
	 V42FOhbUTYN1ZgpD4zy74lgxf5p0m5KgakPaP5nlGcUQkwwUMTsgbamWDOaYV9oy7KiSi
	 r5AuaKcY887foIk5H9eKwby0zf9rJPw7G2F1Bygx2EfLeaQNA4LSrFPVXUQRD/+oSoqqx
	 VPEqr+41/i/XutuFgQuXi8l1iVBsalOPmcy/UAMh38bqZhjuvvZBsvlvRXFQ3ioUQUCdV
	 oXLAowWr5UifynBFXxHk0EXGxsDAtSto0weXNEE+1rfypstL2AY1rS+8alaLuuo55xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LVUbrHLP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577042;
	bh=cs4PSWBCZ89+lkMF3sE1tEgARkOkr+o7pXjEUOlJO44=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=liuGeSK2Okj5pUlwi5JwEFJ2T35rEifJbxNcufpGko6BeglGuSKGr8jUD0erdLRqa
	 M6v8HnIBdeap7KJ821FjP3m0DW02xzd7df4sRtsUBaS8lyD4+m8xuVBxNDfdvZ6ipo
	 ZYTccMdc55agKYcmReUuUs551EkzT7LyhzVlUYGn9C2cq8CaSU2mw+VmuLwe4XvcL1
	 1AuPRtUa5BY9M1kAiIE7mAK0kAoyT6XwLf/JECrMMGqDZ3CSV4zxf+Hw7017dOnxu6
	 3os51dfqo88d9Fewz5DjfxLT8wSJ9xrBc7H94+NHaehH66OWiIfGJqact8USB6XGu5
	 UflErCXHjmCLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED45880F2C;
	Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 06CF92C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC54580F5E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e38mmNVuJ66b for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D7A480F42
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LVUbrHLP
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D7A480F42
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:38 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkyx3lj7W41baFkyx6ppb; Sun, 06 Dec 2026 18:10:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577036; bh=YOyoOJk+12wTSX2d05S9AW3KUkGz7+IjHpJFM47xbLk=;
 h=From:To:Subject:Date:MIME-Version;
 b=LVUbrHLPVVLq5ckr7Wpq1sASEbjbTS52N0jcZXLY8sezxj6ikPCzuIu+cAq2LOfPQ
 4R2oOGEoTdSyqCeNjXnQD/GlBrbO4pkg2AaLFS0GZEgm1DZtrtCcx8fsTbwFvE4uJO
 4Ig8AYAyd6+Ap2F3M3UHidjExn7ioOe88f9Ub7jqlWJmT48HxtEzerEN5pyCmv3oI+
 qqfKM6XKQFE34v831hygTQwjwsDuYN5QLdoLqCv2wuEVAt6RqsOCpdBNFrObxF3mx0
 8deleBZ2vPKf+dl2F+JjNQ8wju1ot/SMPAbGkYHqbSC3RX9P0XeJPoC2Q2x50v40nD
 duGQUmN7nuP3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:34 +0100
Message-ID: <20261206171036.2047267-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
 <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKb4vvq6OOOHXSBdnz3TDEX70owMfGOTCV6TFsx61fiW9x84XHN2ABDEt2MJZB6Szg4N/5D0/uEs09f2zB/+d0Yf0r8zcrod0EOQst4+nPDop9iz02hY
 5FROcZxkm/VxJQvInLXmM5670a9bnFLZ9oOH5oxCmywz1nQqN6aRGaL2K50x6nCx3g02eq7MHuxTwpBLZ2u0XuzoKvApSsgdPFXvs7x2eygKm5gLpEO21GaG
 PHOnziLdb5bqDnzZ0rBG+OS6gcuJ94hbNcMVV+jGQeMMaXvLQiIYcGSLC+MTNmAvXUn2+DzyXcxrObGIeCuvjLhZZvKxC5qbL+hmBkoZW20=
Subject: [Buildroot] [PATCH v6 07/11] support/testing: test_dotnet_runtime:
 add source variants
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

Also check the .NET runtime built from source, with the same version,
architectures and C libraries as the pre-built one, and on riscv64 and
loongarch64, that only have the variant built from source, also with
glibc and musl.

There is no Bootlin toolchain for loongarch64, so the Buildroot
toolchain is used there, and there is no system QEMU for these two
architectures in the reference Docker image, so host-qemu is built.

The LTTng tracing support is enabled in these tests, so that the
runtime loads its tracing provider and lttng-libust: the test checks
that the provider is installed, and the application then runs with it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v5 -> v6:
- also test riscv64 and loongarch64
- the application added to the test is also run
- enable the new LTTng tracing support option, and check that the
  tracing provider is installed
---
 .../tests/package/test_dotnet_runtime.py      | 220 +++++++++++++++++-
 1 file changed, 214 insertions(+), 6 deletions(-)

diff --git a/support/testing/tests/package/test_dotnet_runtime.py b/support/testing/tests/package/test_dotnet_runtime.py
index ad5bdf8054..3872c2b787 100644
--- a/support/testing/tests/package/test_dotnet_runtime.py
+++ b/support/testing/tests/package/test_dotnet_runtime.py
@@ -8,8 +8,6 @@ class TestDotnetRuntimeBase(infra.basetest.BRTest):
     br2_external = [infra.filepath("tests/package/br2-external/dotnet-runtime")]
     config = \
         """
-        BR2_TOOLCHAIN_EXTERNAL=y
-        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
         BR2_PACKAGE_DOTNET_RUNTIME=y
         BR2_PACKAGE_DOTNET_RUNTIME_ICU=y
         BR2_PACKAGE_DOTNET_RUNTIME_OPENSSL=y
@@ -19,6 +17,12 @@ class TestDotnetRuntimeBase(infra.basetest.BRTest):
         # BR2_TARGET_ROOTFS_TAR is not set
         """
 
+    bootlin_config = \
+        """
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        """
+
     def check_runtime(self, version):
         self.login()
 
@@ -34,16 +38,17 @@ class TestDotnetRuntimeBase(infra.basetest.BRTest):
 
         # createdump and the debugger libraries are only installed
         # with BR2_ENABLE_RUNTIME_DEBUG, and the LTTng tracing provider
-        # is not installed.
+        # with the LTTng option.
         fw = f"/usr/share/dotnet/shared/Microsoft.NETCore.App/{version}"
-        for f in ["createdump", "libmscordaccore.so", "libmscordbi.so",
-                  "libcoreclrtraceptprovider.so"]:
+        for f in ["createdump", "libmscordaccore.so", "libmscordbi.so"]:
             self.assertRunOk(f"test ! -e {fw}/{f}")
+        lttng = "" if "_RUNTIME_LTTNG=y" in self.config else "! "
+        self.assertRunOk(f"test {lttng}-e {fw}/libcoreclrtraceptprovider.so")
 
         # The host must report the RID of the target, including the C
         # library, that it uses to find the native assets of the
         # applications.
-        libc = "musl-" if "_MUSL_STABLE=y" in self.config else ""
+        libc = "musl-" if "_MUSL" in self.config else ""
         out, ret = self.emulator.run("dotnet --info", timeout=60)
         self.assertEqual(ret, 0)
         rids = [line.split()[1] for line in out
@@ -78,6 +83,7 @@ class TestDotnetRuntimeArm(TestDotnetRuntimeBase):
     # The .NET runtime needs ARMv7-A with the hard-float ABI on ARM,
     # so infra.basetest.BASIC_TOOLCHAIN_CONFIG can't be used.
     config = TestDotnetRuntimeBase.config + \
+        TestDotnetRuntimeBase.bootlin_config + \
         """
         BR2_arm=y
         BR2_cortex_a9=y
@@ -98,6 +104,7 @@ class TestDotnetRuntimeAarch64(TestDotnetRuntimeBase):
     rid_arch = "arm64"
 
     config = TestDotnetRuntimeBase.config + \
+        TestDotnetRuntimeBase.bootlin_config + \
         """
         BR2_aarch64=y
         BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
@@ -124,6 +131,7 @@ class TestDotnetRuntimeX8664(TestDotnetRuntimeBase):
     rid_arch = "x64"
 
     config = TestDotnetRuntimeBase.config + \
+        TestDotnetRuntimeBase.bootlin_config + \
         """
         BR2_x86_64=y
         BR2_x86_corei7=y
@@ -149,6 +157,76 @@ class TestDotnetRuntimeX8664(TestDotnetRuntimeBase):
         self.emulator.login()
 
 
+class TestDotnetRuntimeRiscv64(TestDotnetRuntimeBase):
+    rid_arch = "riscv64"
+
+    # The .NET runtime needs RV64GC. There is no system QEMU for this
+    # architecture in the reference Docker image.
+    config = TestDotnetRuntimeBase.config + \
+        TestDotnetRuntimeBase.bootlin_config + \
+        """
+        BR2_riscv=y
+        BR2_RISCV_ISA_RVC=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+        BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+        BR2_TARGET_OPENSBI=y
+        BR2_TARGET_OPENSBI_CUSTOM_VERSION=y
+        BR2_TARGET_OPENSBI_CUSTOM_VERSION_VALUE="1.6"
+        BR2_TARGET_OPENSBI_PLAT="generic"
+        BR2_PACKAGE_HOST_QEMU=y
+        BR2_PACKAGE_HOST_QEMU_SYSTEM_MODE=y
+        """
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        kernel = os.path.join(self.builddir, "images", "Image")
+        bios = os.path.join(self.builddir, "images", "fw_jump.bin")
+        self.emulator.boot(arch="riscv64",
+                           kernel=kernel,
+                           kernel_cmdline=["console=ttyS0"],
+                           options=["-M", "virt", "-bios", bios,
+                                    "-m", "1G", "-initrd", img])
+        self.emulator.login()
+
+
+class TestDotnetRuntimeLoongarch64(TestDotnetRuntimeBase):
+    rid_arch = "loongarch64"
+
+    # There is neither a Bootlin toolchain nor a system QEMU in the
+    # reference Docker image for this architecture.
+    config = TestDotnetRuntimeBase.config + \
+        """
+        BR2_loongarch64=y
+        BR2_TOOLCHAIN_BUILDROOT_CXX=y
+        BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_18=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+        BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+        BR2_LINUX_KERNEL_VMLINUX=y
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_LINUX_KERNEL_NEEDS_HOST_LIBELF=y
+        BR2_PACKAGE_ZSTD=y
+        BR2_PACKAGE_HOST_KMOD_ZSTD=y
+        BR2_PACKAGE_HOST_QEMU=y
+        BR2_PACKAGE_HOST_QEMU_SYSTEM_MODE=y
+        """
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        kernel = os.path.join(self.builddir, "images", "vmlinux")
+        self.emulator.boot(arch="loongarch64",
+                           kernel=kernel,
+                           kernel_cmdline=["console=ttyS0"],
+                           options=["-M", "virt", "-m", "1G",
+                                    "-initrd", img])
+        self.emulator.login()
+
+
 class TestDotnetRuntimeBinArmGlibc(TestDotnetRuntimeArm):
     config = TestDotnetRuntimeArm.config + \
         """
@@ -207,3 +285,133 @@ class TestDotnetRuntimeBinX8664Musl(TestDotnetRuntimeX8664):
 
     def test_run(self):
         self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcArmGlibc(TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcArmMusl(TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcAarch64Glibc(TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcAarch64Musl(TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcX8664Glibc(TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcX8664Musl(TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcRiscv64Glibc(TestDotnetRuntimeRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcRiscv64Musl(TestDotnetRuntimeRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcLoongarch64Glibc(TestDotnetRuntimeLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_GLIBC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
+
+
+# gitlab-runner: large
+class TestDotnetRuntimeSrcLoongarch64Musl(TestDotnetRuntimeLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_MUSL=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_LTTNG=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.0")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
