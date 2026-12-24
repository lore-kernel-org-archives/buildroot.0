Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E28606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZEQ1tLjB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XIQ7lNIq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2657640CF2;
	Thu, 24 Dec 2026 06:57:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6FGA57Jf9TjC; Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B966740D15
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095443;
	b=nXh91Q/BiKB5iK0Z4XB+K8LlcRz/kijQ/uSdW0j8Imw/0CSG9lCeyuBrIyKpwB51K+ms
	 nro9X+yMVtUugtesZum8/+wNRLJZOJhdK99wz9DdAdwmii1Q6qgOcW1DFm9Q7Lb7apkGc
	 y/WBLIYDhOOMM+3gzab4OOOS1rv4c9G2xTtRA4skj+4zuREIp5cwY58ayhPu5Q+7OvaN3
	 pMXpAYTtL2PUEn9Vj9vSsD4H77vxHvPO7/RhSVFV7FEpdkKIQjHgho4uE1/AZIFvAg3an
	 JOj6uqGx6bgjkhqSV8J/3qd+1cZJusdUTC+sm7JMlikLtfLqykbrSq8s352XzuyrhEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=90BwlKk6ur5KRrRYcL43n6M4xit1tlp1P6m3y4MY1fY=;
	b=Qpq0oWsLTOZteRTECcnhMjyiR8zI/5FhdhJfVI6K/Ioi2UQeNdr+lw1MiY7t8hkAnQWp
	 myJBXTEc1sIkCAsuTdYmatgwkkbzq0tEKUXKEtiM9QH0FEOC6J8gDFKpRREfx45v0BMS7
	 FX3aen+A2GqGVVGJFXOJ3+Q05P657cgFy0KpCirjxhwjLsW5amClYknliuPVa7nocl/9u
	 M3HQHHW8U5kGp2ODy3wvvc1yzrzIAAq4Z+W0mz7oRg/cS0ljnrdGpstcYSBplfkWfAz0E
	 pBZuBd1eEKKntmlPgZLre+Rw9NObrVk/VXVevMRsF40aNxShFc+uwLpyaiyibVR2RwQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095443;
	bh=90BwlKk6ur5KRrRYcL43n6M4xit1tlp1P6m3y4MY1fY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZEQ1tLjBVJKLrJrHuG10cfrN3GLoY0DvBj3SjEMR5hZcEP4BuSePAGZYjqcirA12c
	 XwQqH4M70av51xZ4vG6FXhoyVk98NpqbVFhkMBFxAveKeXemw1ZSqnHPC7WWOE4B1f
	 O+FYNQ38q/wtztjpGE1krNSQmu2dP0uGl4Avr46mPi9xWKGOXDJcTqbQ+ynR7qhBSU
	 NZtdFoqUlE3st8EwJqR7Na1lZK5CaVCLmHz1nRSe+NAJw1O26VEs65VIiOSeK4ge5K
	 jy0AY77AC03tgiA8uQN17Zc/zbDo+dikbETz4qFQxrHWX77kIeoSr5ORTgCh0v+NYJ
	 HBWPwaaF6j0UA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B966740D15;
	Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11B963A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F4D68071B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wHTJmV4xi-yd for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 611D780772
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XIQ7lNIq
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 611D780772
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gclLxIOKGiOfWgclLx6M0O; Thu, 24 Dec 2026 07:57:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095440; bh=IUmwep/ytqwdU9bAtPnmRHnKIqSCYTYDVam6goAtaDg=;
 h=From:To:Subject:Date:MIME-Version;
 b=XIQ7lNIqeroHlxPif+V1cm57sFvUdW2ZzTDx6AvUxBps+fj4nCrQp2H+V5BrIhfXp
 /b5y0oEXKddV3Hz7V86PeduQebYqhdfZZfPuGaexQCaWseX6yJUGAK/RbXYD3RgCTR
 bV6rIQyX5Ot3UwO3ncKYLtzwBMdVmvAyvU3WWGlsZqoYN0jALFQmONcZPk7zo/t6cS
 wiPGx/HZKr86OU5eztNpRr7mIE25MJPdRCQxDAHW5PyHjnVVyQJ6HpKE2G2j8dlW0R
 PlZm5Iwe7Z0KnOlIq3VeeSi68ZPiCCBXhZkddpdwDSzgbtpleWrB9c1e/PU5IGyjYX
 1zOEdp89NF0Sg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:57:13 +0100
Message-ID: <78c15c734ff24cd27fa8806627b9da50f25b688c.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPbyDBAG5FbB0FR8isz4OSj3fraLwvOwiOIL69P5cFNZ9931vUU6bKvpWsed7HqwAeWrrdYfaBn4Yg1kPSle6+hmcvMmt+WQYh16u9vnl9PgUlraOUj6
 G476lpvjd5DEY3F0U2Ele/KlGnbeXDow74ZY9cXbfOadoKvdi21RCljubrVjN3CH1T8i7kANN64FzPdKTs4JWDUUaonWRMc9lg4+pzmM0grkqRTnXbPui66w
 RohsnNaKU6rNBCsMT78C+50+VqwLoerkOsKOdV9Em7U=
Subject: [Buildroot] [PATCH 11/21] support/testing: add rockchip-mali
 runtime test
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

Add a runtime test for every GPU and library version provided by the
rockchip-mali package, on aarch64 and, where the library exists for
it, on arm (QEMU virt with an ARMv8 CPU in AArch32 state for Bifrost
and Valhall, vexpress-a9 for Utgard and Midgard).

As there is no Mali GPU in QEMU, the test checks that all the symbols
of libmali.so.1 and of the libEGL.so.1, libGLESv1_CM.so.1,
libGLESv2.so.2 and libgbm.so.1 symlinks resolve with LD_BIND_NOW and,
when the library provides what kmscube needs, that kmscube gets as far
as looking for a DRM device. It also checks that the library of the
expected window system is installed and, for the libraries that
provide a Vulkan driver, that the ICD manifest is installed.

Where a kernel is built, so is the kernel driver that the library
needs: also check that its module loads, which it does without a GPU.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   1 +
 .../tests/package/test_rockchip_mali.py       | 538 ++++++++++++++++++
 2 files changed, 539 insertions(+)
 create mode 100644 support/testing/tests/package/test_rockchip_mali.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 52261d08e3..0e90d6a14e 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1402,6 +1402,7 @@ F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
+F:	support/testing/tests/package/test_rockchip_mali.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_rockchip_mali.py b/support/testing/tests/package/test_rockchip_mali.py
new file mode 100644
index 0000000000..b1a3212eeb
--- /dev/null
+++ b/support/testing/tests/package/test_rockchip_mali.py
@@ -0,0 +1,538 @@
+import os
+
+import infra.basetest
+
+# There is no Mali GPU in QEMU, so nothing can be rendered. These tests
+# check what can go wrong without the hardware: that the selected blob
+# is installed with its symlinks, that every library it needs is there
+# and that all its symbols, glibc symbol versions included, resolve
+# (LD_BIND_NOW makes the dynamic loader bind them all at load time).
+# When the library provides what kmscube needs, kmscube is then started
+# with LD_BIND_NOW, which runs the library initialization code, so it
+# can only fail once it looks for a DRM device.
+#
+# Where a kernel is built, so is the kernel driver that the library
+# needs: check that its module loads, which it does without a GPU.
+#
+# There is one test per GPU and library version, and the window systems
+# are spread over them.
+
+KERNEL_CONFIG = \
+    """
+    BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+    BR2_LINUX_KERNEL=y
+    BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+    BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+    BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+    BR2_TARGET_ROOTFS_CPIO=y
+    BR2_TARGET_ROOTFS_CPIO_GZIP=y
+    # BR2_TARGET_ROOTFS_TAR is not set
+    """
+
+AARCH64_CONFIG = KERNEL_CONFIG + \
+    """
+    BR2_aarch64=y
+    BR2_TOOLCHAIN_EXTERNAL=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+    BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+    BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+    BR2_PACKAGE_ROCKCHIP_MALI=y
+    """
+
+# The arm Bifrost and Valhall libraries need an ARMv8 CPU in AArch32
+# state.
+ARMV8_CONFIG = KERNEL_CONFIG + \
+    """
+    BR2_arm=y
+    BR2_cortex_a53=y
+    BR2_TOOLCHAIN_EXTERNAL=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+    BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+    BR2_PACKAGE_ROCKCHIP_MALI=y
+    """
+
+# The Utgard and Midgard arm libraries need an ARMv7 CPU with NEON
+ARMV7_CONFIG = \
+    """
+    BR2_arm=y
+    BR2_cortex_a9=y
+    BR2_ARM_ENABLE_NEON=y
+    BR2_ARM_ENABLE_VFP=y
+    BR2_TOOLCHAIN_EXTERNAL=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+    BR2_TARGET_ROOTFS_CPIO=y
+    # BR2_TARGET_ROOTFS_TAR is not set
+    BR2_PACKAGE_ROCKCHIP_MALI=y
+    """
+
+# The window system of the library follows the ones that are enabled
+GBM = ""
+
+WAYLAND = \
+    """
+    BR2_PACKAGE_WAYLAND=y
+    """
+
+X11 = \
+    """
+    BR2_PACKAGE_XORG7=y
+    """
+
+X11_WAYLAND = WAYLAND + X11
+
+OFFSCREEN = \
+    """
+    BR2_PACKAGE_ROCKCHIP_MALI_OFFSCREEN=y
+    """
+
+OFFSCREEN_WAYLAND = WAYLAND + OFFSCREEN
+
+NO_OPENCL = \
+    """
+    BR2_PACKAGE_ROCKCHIP_MALI_NO_OPENCL=y
+    """
+
+# kmscube needs gbm_device_get_format_modifier_plane_count()
+KMSCUBE = \
+    """
+    BR2_PACKAGE_KMSCUBE=y
+    """
+
+VULKAN = \
+    """
+    BR2_PACKAGE_VULKAN_LOADER=y
+    BR2_PACKAGE_ROCKCHIP_MALI_VULKAN=y
+    """
+
+
+class TestRockchipMaliBase(infra.basetest.BRTest):
+    __test__ = False
+    config = AARCH64_CONFIG + GBM
+    # aarch64, armv8 (AArch32) or armv7
+    arch = "aarch64"
+    # The CPU of the newest SoCs is emulated with "max"
+    cpu = "cortex-a53"
+    # Window system part of the library name
+    platform = "gbm"
+    # Kernel module of the driver, if a kernel is built
+    module = None
+    kmscube = False
+    vulkan = False
+
+    def login(self):
+        if self.arch == "armv7":
+            img = os.path.join(self.builddir, "images", "rootfs.cpio")
+            self.emulator.boot(arch="armv7",
+                               kernel="builtin",
+                               options=["-initrd", img])
+        else:
+            img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+            if self.arch == "aarch64":
+                kern = os.path.join(self.builddir, "images", "Image")
+                arch, cpu = "aarch64", self.cpu
+            else:
+                kern = os.path.join(self.builddir, "images", "zImage")
+                arch, cpu = "armv7", "max"
+            self.emulator.boot(arch=arch,
+                               kernel=kern,
+                               kernel_cmdline=["console=ttyAMA0"],
+                               options=["-M", "virt", "-cpu", cpu,
+                                        "-m", "512M", "-initrd", img])
+        self.emulator.login()
+
+    def ldso(self):
+        if self.arch == "aarch64":
+            return "/lib/ld-linux-aarch64.so.1"
+        return "/lib/ld-linux-armhf.so.3"
+
+    def check_lib(self, lib):
+        # This is what "ldd -r" does: LD_WARN reports every symbol, or
+        # symbol version, that cannot be resolved.
+        cmd = "LD_WARN=yes LD_BIND_NOW=1 {} --list {} 2>&1".format(
+            self.ldso(), lib)
+        output, exit_code = self.emulator.run(cmd, 60)
+        self.assertEqual(exit_code, 0, output)
+        for line in output:
+            self.assertNotIn("not found", line, output)
+            self.assertNotIn("undefined symbol", line, output)
+
+    def check_platform(self):
+        output, exit_code = self.emulator.run("readlink /usr/lib/libmali.so.1")
+        self.assertEqual(exit_code, 0, output)
+        # libmali-<gpu>-[nocl-]<platform>.so
+        words = output[0][:-len(".so")].split("-")
+        platform = []
+        while words[-1] in ["gbm", "wayland", "x11", "dummy"]:
+            platform.insert(0, words.pop())
+        self.assertEqual("-".join(platform), self.platform, output)
+
+    def check_module(self):
+        self.assertRunOk("modprobe " + self.module)
+        self.assertRunOk("grep '^{} ' /proc/modules".format(self.module))
+
+    def test_run(self):
+        self.login()
+        self.check_platform()
+
+        if self.module:
+            self.check_module()
+
+        for lib in ["libmali.so.1", "libEGL.so.1", "libGLESv1_CM.so.1",
+                    "libGLESv2.so.2", "libgbm.so.1"]:
+            self.check_lib("/usr/lib/" + lib)
+
+        if self.kmscube:
+            cmd = "LD_BIND_NOW=1 kmscube -c 1 2>&1"
+            output, exit_code = self.emulator.run(cmd, 60)
+            # No GPU, so no DRM device: kmscube must get this far.
+            self.assertNotEqual(exit_code, 0, output)
+            self.assertIn("drm device", "\n".join(output))
+
+        if self.vulkan:
+            icd = "/usr/share/vulkan/icd.d/mali.json"
+            output, exit_code = self.emulator.run("cat " + icd)
+            self.assertEqual(exit_code, 0, output)
+            self.assertIn("libmali.so.1", "\n".join(output))
+
+
+# Utgard
+
+class TestRockchipMaliUtgard400R1p1(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-gbm"
+    arch = "armv7"
+    kmscube = True
+    config = ARMV7_CONFIG + X11 + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400=y
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R1P1=y
+        """
+
+
+class TestRockchipMaliUtgard400R3p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland-gbm"
+    arch = "armv7"
+    config = ARMV7_CONFIG + WAYLAND + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400=y
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_400_R3P0=y
+        """
+
+
+class TestRockchipMaliUtgard450Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "gbm"
+    arch = "armv7"
+    kmscube = True
+    config = ARMV7_CONFIG + GBM + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450=y
+        """
+
+
+class TestRockchipMaliUtgard450(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland-gbm"
+    module = "mali"
+    kmscube = True
+    config = AARCH64_CONFIG + WAYLAND + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_UTGARD_450=y
+        """
+
+
+# Midgard
+
+class TestRockchipMaliMidgardT76xR18p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-gbm"
+    arch = "armv7"
+    config = ARMV7_CONFIG + X11 + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R18P0=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R0P0=y
+        """
+
+
+class TestRockchipMaliMidgardT76xR14p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland"
+    arch = "armv7"
+    config = ARMV7_CONFIG + WAYLAND + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T76X_R1P0=y
+        """
+
+
+class TestRockchipMaliMidgardT86xR18p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "gbm"
+    arch = "armv7"
+    config = ARMV7_CONFIG + GBM + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R18P0=y
+        """
+
+
+class TestRockchipMaliMidgardT86xR14p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11"
+    arch = "armv7"
+    config = ARMV7_CONFIG + X11 + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0=y
+        """
+
+
+class TestRockchipMaliMidgardT86xR18p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-gbm"
+    module = "midgard_kbase"
+    config = AARCH64_CONFIG + X11 + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R18P0=y
+        """
+
+
+class TestRockchipMaliMidgardT86xR14p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland"
+    module = "midgard_kbase"
+    config = AARCH64_CONFIG + WAYLAND + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_T86X=y
+        BR2_PACKAGE_ROCKCHIP_MALI_MIDGARD_R14P0=y
+        """
+
+
+# Bifrost Mali-G31
+
+class TestRockchipMaliBifrostG31Rxp0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "gbm"
+    module = "mali_kbase"
+    config = AARCH64_CONFIG + GBM + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0=y
+        """
+
+
+class TestRockchipMaliBifrostG31Rxp0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland"
+    module = "mali_kbase"
+    arch = "armv8"
+    config = ARMV8_CONFIG + WAYLAND + NO_OPENCL + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_RXP0=y
+        """
+
+
+class TestRockchipMaliBifrostG31G2p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland"
+    module = "bifrost_kbase"
+    kmscube = True
+    config = AARCH64_CONFIG + WAYLAND + NO_OPENCL + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0=y
+        """
+
+
+class TestRockchipMaliBifrostG31G2p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11"
+    module = "bifrost_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + X11 + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G2P0=y
+        """
+
+
+class TestRockchipMaliBifrostG31G24p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-gbm"
+    module = "bifrost_kbase"
+    kmscube = True
+    config = AARCH64_CONFIG + X11 + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0=y
+        """
+
+
+class TestRockchipMaliBifrostG31G24p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland-gbm"
+    module = "bifrost_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + WAYLAND + NO_OPENCL + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G31_G24P0=y
+        """
+
+
+# Bifrost Mali-G52
+
+class TestRockchipMaliBifrostG52G24p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-wayland-gbm"
+    module = "bifrost_kbase"
+    cpu = "max"
+    kmscube = True
+    config = AARCH64_CONFIG + X11_WAYLAND + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0=y
+        """
+
+
+class TestRockchipMaliBifrostG52G24p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "dummy-gbm"
+    module = "bifrost_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + OFFSCREEN + NO_OPENCL + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G24P0=y
+        """
+
+
+class TestRockchipMaliBifrostG52G13p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "dummy-gbm"
+    module = "bifrost_kbase"
+    cpu = "max"
+    kmscube = True
+    # Only offscreen, whatever the window systems
+    config = AARCH64_CONFIG + WAYLAND + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G13P0=y
+        """
+
+
+class TestRockchipMaliBifrostG52G2p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "dummy-gbm"
+    module = "bifrost_kbase"
+    cpu = "max"
+    kmscube = True
+    config = AARCH64_CONFIG + OFFSCREEN + NO_OPENCL + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0=y
+        """
+
+
+class TestRockchipMaliBifrostG52G2p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "gbm"
+    module = "bifrost_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + GBM + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_G2P0=y
+        """
+
+
+class TestRockchipMaliBifrostG52R25p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland"
+    module = "bifrost_kbase"
+    cpu = "max"
+    kmscube = True
+    config = AARCH64_CONFIG + WAYLAND + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52=y
+        BR2_PACKAGE_ROCKCHIP_MALI_BIFROST_G52_R25P0=y
+        """
+
+
+# Valhall
+
+class TestRockchipMaliValhallG310(TestRockchipMaliBase):
+    __test__ = True
+    platform = "dummy-wayland-gbm"
+    module = "valhall_kbase"
+    cpu = "max"
+    kmscube = True
+    vulkan = True
+    config = AARCH64_CONFIG + OFFSCREEN_WAYLAND + KMSCUBE + VULKAN + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310=y
+        """
+
+
+class TestRockchipMaliValhallG310Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11-gbm"
+    module = "valhall_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + X11 + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G310=y
+        """
+
+
+class TestRockchipMaliValhallG610G24p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "wayland-gbm"
+    module = "valhall_kbase"
+    cpu = "max"
+    kmscube = True
+    vulkan = True
+    config = AARCH64_CONFIG + WAYLAND + KMSCUBE + VULKAN + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610=y
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0=y
+        """
+
+
+class TestRockchipMaliValhallG610G24p0Arm(TestRockchipMaliBase):
+    __test__ = True
+    platform = "dummy-gbm"
+    module = "valhall_kbase"
+    arch = "armv8"
+    kmscube = True
+    config = ARMV8_CONFIG + OFFSCREEN + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610=y
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G24P0=y
+        """
+
+
+class TestRockchipMaliValhallG610G6p0(TestRockchipMaliBase):
+    __test__ = True
+    platform = "x11"
+    module = "valhall_kbase"
+    cpu = "max"
+    kmscube = True
+    config = AARCH64_CONFIG + X11 + KMSCUBE + \
+        """
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610=y
+        BR2_PACKAGE_ROCKCHIP_MALI_VALHALL_G610_G6P0=y
+        """
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
