Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7354E606A338
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KRCL0MJy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AmEz0Gdj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 545176063F;
	Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 15YDmjBnbvGg; Sun, 13 Dec 2026 22:03:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFA946068D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199425;
	b=o0gLk3+ON+pt+Bw1VEh6BEnhVLFfMiXi3UKPd/4TOaSQSnGNoQlwHeva2y3PX7gjgQPV
	 Vw26TSPotcxAJ3MRqYKYQQAh/pfMNkHJX6XGWJsrxgl1vOWsWc1P1lpPSjXsYU6sM4e1V
	 iIpcLrf5r+KwjOiAjeAoN21FOuhbU8EpCx7J2jnlx5s96HzVNIEH7Ui5kD7SJm48FSxCw
	 3jCy1K7r5KD0ffKs720sdcn0cY5iUT/lpQIyE+6U6ytp9hIk4LgDoI3A0xoSToqbuYu55
	 J9sJdM/3W8YYqk3iMcPCe4B3Mc/KsvIc4+z4n5800xBOVxTu+RB5GZC003w1cbLzH5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1VWNhGSWEDNjyFqo2GwN+z93PM5e9TKm/B/IYo4hwKU=;
	b=Ynn7Ptb6TDmLnMnyJ02yow1fptas1xBgWIipAx8WpiNCeBjPICM8FTIXc+mHyNdw0qPV
	 57GHxvJHoihLXC9C/g/dosL0YkTYXbpCSHHZK7ExIBLsm6i5Lywi9gIjeccQMIwRybSZN
	 M6MN3LQ2Bb4ZGT4Fw4ssRx4neOZS9RFa1IXCT2whzLfAAI6RwF7DhjwtXcsERcHm10ciz
	 ifchyExH1tvd2P9MfuvEfUrervlHaTb14AZTMs8F8TGZaq/rg5cleYrx1+jX+aq2FK7pL
	 vOIve5jeAflgy6rrJdHocsqzYw8eKXYxV75BsO+pNWTvu/aOC0rvG4muDwDJRpRyMCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199425;
	bh=1VWNhGSWEDNjyFqo2GwN+z93PM5e9TKm/B/IYo4hwKU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KRCL0MJytnXGIfl2LBdGQdFNC+wd/p0Bi+q0GAWAWRQPTWBcl0Wota5D0uQebv0Ph
	 2RnShccbc3/8CQiI2Ya+7f5npaaRn3MLmzNsARCJrKFh5kOlo2YZSnP9ew/tjySN++
	 dLM146bOtdEOeuhFWQ2Kptmg4HChSa4E7qFf9xfoMOsYAn/ChiieDlQIVugwU2kBYH
	 9so1Nc/LYCcjQ50KbqqQetbIV9rwtYUc6+Uo4jlZdALuXnktQHQpLvhkHvdtDph9r7
	 ypAZwyuej5UzccnC5UCU+m/wsg9DJWzcU/rr6qteLqh7hZB7gar/12R2Y9t2gplLQc
	 mEkiHOiYXTzMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFA946068D;
	Sun, 13 Dec 2026 22:03:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D344F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8EC6A40087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uN-jHgMaT-ui for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 03240400BB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AmEz0Gdj
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 03240400BB
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfNxqTtSyeI3crfNxOxfC; Sun, 13 Dec 2026 23:03:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199418; bh=4aJZRxEWDp8KLlhp+LklvnlilKB4M6tz33/P0Ybg0LU=;
 h=From:To:Subject:Date:MIME-Version;
 b=AmEz0GdjG9SaR4J+LlgN5vaXedE14mCSsQTb4za2YpfY3Vh1KsDxzGR2pXaAiqnXG
 6YexU71PmNZnIFqUw6qXNyal0XukslyVRusj/n/UyOsBk7s6BULRzv85OXR5VB1A56
 8Bzn7IjF1ckTE0/jMB7IDgHfadAAj4ZKPRxY8BjfELtDSrGfCy/EWweYAq09DCGLOW
 jdwwf4FhktJiA0Xz2dQxW8UJZOaJ9rKE7NzEdCuo0n73rPzy+YaekX/Y+e54aQSnB9
 tpYhmbuzQTTRgrkrKHUSubNgwZ/TwfCezoFHsl52Si+QS5uDveo6O4cvpTHMm3N7NK
 NOdBYu+i86WVA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:35 +0100
Message-ID: <822d9230304cc1c53320348942ee1b723ca9dfef.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDincbFvq2RXxQqI/a6FUECYp5Uc/gFtiJ1t51YgkRmaby/IoYYlxBCZ0kKNlFfV6epcDuitVkGbOoi9etv1H1dfxzHISZTXoLYCDyQ1dwZu2heTukxa
 y6JPQyctb4g4//wv/gmsjFGu9jUGXcAOUEwIJQLfuRW4e18tWaHFdDmastkBA5iFeFRx3WSDty/8qy+cwOT+c0hik+ifHKtCy1KPv3jiLIZqWUMWwRdHQ/Iz
 HeiejBKV7fFZYgBW8BZ/Mur0awbbScLIWiJC0IUCHzFwo9DTN2UGgrOwiyI3MucCmTYLJz2ILfNDmCKas54VGREmExzO64CTO/nIq2G4Ex0=
Subject: [Buildroot] [PATCH v7 07/17] support/testing: test_dotnet_runtime:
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
The compressed EFI image of the loongarch64 kernel is disabled, as it
needs hexdump, which the reference Docker image doesn't have, and the
test boots vmlinux.

The LTTng tracing support is enabled in these tests, so that the
runtime loads its tracing provider and lttng-libust: the test checks
that the provider is installed, and the application then runs with it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- check for 11.0.1
- disable CONFIG_EFI_ZBOOT in the loongarch64 kernel, whose compressed
  EFI image needs hexdump, not in the reference Docker image

Changes v5 -> v6:
- also test riscv64 and loongarch64
- the application added to the test is also run
- enable the new LTTng tracing support option, and check that the
  tracing provider is installed
---
 DEVELOPERS                                    |   1 +
 .../tests/package/test_dotnet_runtime.py      | 227 +++++++++++++++++-
 .../linux-loongarch64.fragment                |   3 +
 3 files changed, 225 insertions(+), 6 deletions(-)
 create mode 100644 support/testing/tests/package/test_dotnet_runtime/linux-loongarch64.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 956bcaf730..fde7da33fb 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1393,6 +1393,7 @@ F:	package/wireshark/
 F:	package/zlib-ng/
 F:	support/testing/tests/package/br2-external/dotnet-runtime/
 F:	support/testing/tests/package/test_dotnet_runtime.py
+F:	support/testing/tests/package/test_dotnet_runtime/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_dotnet_runtime.py b/support/testing/tests/package/test_dotnet_runtime.py
index 4c6b452850..d0382bb521 100644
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
@@ -149,6 +157,83 @@ class TestDotnetRuntimeX8664(TestDotnetRuntimeBase):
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
+    base_config = TestDotnetRuntimeBase.config + \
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
+    # Apart, for the tests that need more kernel configuration fragments
+    linux_fragment = infra.filepath("tests/package/test_dotnet_runtime/linux-loongarch64.fragment")
+    kernel_config = \
+        f"""
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{linux_fragment}"
+        """
+    config = base_config + kernel_config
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
@@ -207,3 +292,133 @@ class TestDotnetRuntimeBinX8664Musl(TestDotnetRuntimeX8664):
 
     def test_run(self):
         self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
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
+        self.check_runtime("11.0.1")
diff --git a/support/testing/tests/package/test_dotnet_runtime/linux-loongarch64.fragment b/support/testing/tests/package/test_dotnet_runtime/linux-loongarch64.fragment
new file mode 100644
index 0000000000..8a73a36a33
--- /dev/null
+++ b/support/testing/tests/package/test_dotnet_runtime/linux-loongarch64.fragment
@@ -0,0 +1,3 @@
+# The default configuration builds a compressed EFI image, which needs
+# hexdump on the build machine, and the test boots vmlinux anyway.
+# CONFIG_EFI_ZBOOT is not set
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
