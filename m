Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB32606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ol1W2jVc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eHkCNXAm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1729F40D09;
	Thu, 24 Dec 2026 06:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c8OW2eDiub5X; Thu, 24 Dec 2026 06:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD77F40CD7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095448;
	b=AMWoiF/hTa7eF1MlBKZAVuR0KrYaWCQ6WWlPXUKt6dmSEob2b1ZWJo7L/aXUxsGLHRAM
	 XCuTUpYJPbS3tuazcq8YB4mgLkWQqeLVzbEWg/n4tnRYk+KCmIKMDzb2gjwBAmdt/VxJk
	 evxE0+DTZ5XXT+5eq4iQ2c2hfe1RU5ErZ7De47xoxIiDi4w04H2luno1BNeFFmMjJUX3F
	 uH2sRfn761yLGIM7lSPGt2t7D/WeCzHltPo9b3gngYJPH2wqx5G0MsEkQhIi42AsZatN6
	 7M4pvPQBL7bCjKna6/Il3Abh7q5kbPcgfn41wm7r85uMpt2pywT311WuhoUz46Fy03w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=rvZOQ/g0rQfXZDRGR55CRqmarXYaKBxRnoSKNeA/YlA=;
	b=Lv/2Pwkv0TCMu0DZWjcG3+F89VQIhGka5TS9KwigWUh2uIYcW6RgeUBFno+8r+sK+NTz
	 PfpL6qdIvJxufCZu+dONjOonNTKPn0LfrkUc1XdQmPZYqfSir1u4h3Isd639jQUQAUZjt
	 Hfbtm9by7dV/2CMB/Xl7/1YQNIuj5Q1xwPhQC5JC9KE+XpRy5HtBeZkt+RCUAZ6+omAfh
	 Ql/fK7K2KyR0Kl8tS9aCkqpmUQCBhUe+QZMEcNr7FSYaJg7Gm53nUc9C9Evasm9REoUc0
	 AOOh7/p8bZ6uH8pETHee+MYLm1zgpuYV3oBuzqJ3ya58yS3wuE7hJRRIixcj8akca1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eHkCNXAm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095447;
	bh=rvZOQ/g0rQfXZDRGR55CRqmarXYaKBxRnoSKNeA/YlA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ol1W2jVc7rEScLM13OP5umUQ6GrrZAR+cCTmab4EugLOdwuLEtzGW6vrfM5j7go34
	 bOU8MjtOw4NIRYGx1s8tQRb7ehQDsbI1aeaB2g+JHot2u6bL+dypGOLMhTGV2D+dMQ
	 kTNu1r0Bqpj1wTgPz6KoIURuyi2kkl0QK2c+1mur3tb9Ggd6PXVpjrsCJHEbA/aqQq
	 oKdYv1QENKE6MKorDqg3djNb9/VXIfkJ7gDeAx6+YQvGSHniJ5XKFOcSnWqP1s/hhQ
	 Ds4rQQZ3a4sCbC2iMQlOlVoQx/thskIC98r5pUkIH5CCjEy79U80YrnZFcz3xO4BSt
	 Gmbfqptb/VgYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD77F40CD7;
	Thu, 24 Dec 2026 06:57:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA1CC3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CA7B240D18
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B4-FvdW5voai for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B227240CE3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eHkCNXAm
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B227240CE3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gclLxIOKGiOfWgclNx6M1J; Thu, 24 Dec 2026 07:57:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095441; bh=o0LvICOELNC6oBzn5tIDBgeg8NIlqA56YTvo/gfikDc=;
 h=From:To:Subject:Date:MIME-Version;
 b=eHkCNXAmwjuxSSJrcD+9/0eJ92IZ/iA3/YrA3U8XjenU3cgFR1lFmN99soH/tHsMQ
 hEoNSuPgFXy6ARa3wPXrwx8m6XEdowx7kIdpg7ngPDyyzOoMx09VOiRIp24asj19lC
 SaG0QxeDPgvZwfDREwm8Vbmhdtwh70pg4pN8pVTQzH61smUMYwb0UziBSo8dCmg3Me
 iNMcyQAv4xRggqW1+eN/T623jAk5qhcFNPKxv21NXZt/PLbJafvXzkIpDZGXlm/+PG
 EvtP23n3+2QWuomHTWUS5tIRuPfv9nRl+AJE3pYn3heg5zOuhVX7Pamv//DJgac6SU
 XJrok9DMjJT7w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:57:15 +0100
Message-ID: <2a4120f4066942305f8e93a449a80aef668e83d5.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL0gTyMPb23p1VLsfRfXW59s9JVql3FVTUQaf8QSe2dhVpupXRv+Vr6YWumDnkl3P+ssnnrDm0l2PFOqHreb7TQgXT8f0Hk7Xq//7oyj8NdYl02Ldu2g
 e4wYu382jk0YS+wf4EuJEgrzMH5h09ul1NezR/KLRt2MXRBtMKVkWXIaa1WlpQs/ahxYTPJ2QiR2O4j6KL3oj5I5NRIanjF495C0dL/vt+yKamVfZJG8GfJo
 pI2bx06ssnKEo5dcdjOS8Xe6gP6Hk1B3XEpH2npTSJQ=
Subject: [Buildroot] [PATCH 13/21] support/testing: add sunxi-mali runtime
 test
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

There is no Mali GPU in QEMU, so the libraries cannot render anything,
but most of what can go wrong with a binary blob can still be checked:
a missing library, an unresolved symbol or a glibc symbol version newer
than the one of the toolchain.

So boot the system and load libmali.so, and each of the symlinks to it,
through the dynamic loader with LD_WARN=yes and LD_BIND_NOW=1, which is
what "ldd -r" does, and fail if anything is reported as not found or
undefined. Also check that the Vulkan ICD manifest is installed.

Test every library the package can install but the soft-float Mali-400
one: Mali-400 on armv7 (vexpress), Mali-G31 for fbdev and Wayland and
Mali-G57 for fbdev, GBM, Wayland and X11 on aarch64 (qemu virt), where
mali-bifrost-driver is built too: also check that its module loads,
which it does without a GPU.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   1 +
 .../testing/tests/package/test_sunxi_mali.py  | 198 ++++++++++++++++++
 2 files changed, 199 insertions(+)
 create mode 100644 support/testing/tests/package/test_sunxi_mali.py

diff --git a/DEVELOPERS b/DEVELOPERS
index cd40f18f07..da9edb62de 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1404,6 +1404,7 @@ F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_rockchip_mali.py
+F:	support/testing/tests/package/test_sunxi_mali.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_sunxi_mali.py b/support/testing/tests/package/test_sunxi_mali.py
new file mode 100644
index 0000000000..5d5d4529c5
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_mali.py
@@ -0,0 +1,198 @@
+import os
+
+import infra.basetest
+
+# There is no Mali GPU in QEMU, so nothing can be rendered. These tests
+# check what can go wrong without the hardware: that the blob is
+# installed with its symlinks, that every library it needs is there and
+# that all its symbols, glibc symbol versions included, resolve
+# (LD_BIND_NOW makes the dynamic loader bind them all at load time).
+#
+# Where a kernel is built, so is the kernel driver that the library
+# needs: check that its module loads, which it does without a GPU.
+#
+# There is one test per library that the package can install.
+
+AARCH64_CONFIG = \
+    """
+    BR2_aarch64=y
+    BR2_TOOLCHAIN_EXTERNAL=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+    BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+    BR2_LINUX_KERNEL=y
+    BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+    BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+    BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+    BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+    BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+    BR2_TARGET_ROOTFS_CPIO=y
+    BR2_TARGET_ROOTFS_CPIO_GZIP=y
+    # BR2_TARGET_ROOTFS_TAR is not set
+    BR2_PACKAGE_SUNXI_MALI=y
+    """
+
+# armv7 with the builtin kernel, so without the Mali kernel driver
+ARMV7_CONFIG = \
+    """
+    BR2_arm=y
+    BR2_cortex_a9=y
+    BR2_ARM_ENABLE_NEON=y
+    BR2_ARM_ENABLE_VFP=y
+    BR2_TOOLCHAIN_EXTERNAL=y
+    BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+    BR2_TARGET_ROOTFS_CPIO=y
+    # BR2_TARGET_ROOTFS_TAR is not set
+    BR2_PACKAGE_SUNXI_MALI=y
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_400=y
+    """
+
+G31_CONFIG = AARCH64_CONFIG + \
+    """
+    BR2_PACKAGE_SUNXI_MALI_BIFROST_G31=y
+    """
+
+G57_CONFIG = AARCH64_CONFIG + \
+    """
+    BR2_PACKAGE_SUNXI_MALI_VALHALL_G57=y
+    BR2_PACKAGE_SUNXI_MALI_OPENCL=y
+    """
+
+VULKAN_CONFIG = \
+    """
+    BR2_PACKAGE_VULKAN_LOADER=y
+    BR2_PACKAGE_SUNXI_MALI_VULKAN=y
+    """
+
+GLES_LIBS = ["libmali.so", "libEGL.so.1", "libGLESv1_CM.so.1",
+             "libGLESv2.so.2"]
+KBASE_LIBS = GLES_LIBS + ["libmali.so.0"]
+
+
+class TestSunxiMaliBase(infra.basetest.BRTest):
+    __test__ = False
+    config = AARCH64_CONFIG
+    libs = KBASE_LIBS
+    # Kernel module of the driver, if a kernel is built
+    module = "bifrost_kbase"
+    vulkan = False
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a53",
+                                    "-m", "512M", "-initrd", img])
+        self.emulator.login()
+
+    ldso = "/lib/ld-linux-aarch64.so.1"
+
+    def check_lib(self, lib):
+        # This is what "ldd -r" does: LD_WARN reports every symbol, or
+        # symbol version, that cannot be resolved.
+        cmd = "LD_WARN=yes LD_BIND_NOW=1 {} --list {} 2>&1".format(
+            self.ldso, lib)
+        output, exit_code = self.emulator.run(cmd, 60)
+        self.assertEqual(exit_code, 0, output)
+        for line in output:
+            self.assertNotIn("not found", line, output)
+            self.assertNotIn("undefined symbol", line, output)
+
+    def test_run(self):
+        self.login()
+        for lib in self.libs:
+            self.check_lib("/usr/lib/" + lib)
+
+        if self.module:
+            self.assertRunOk("modprobe " + self.module)
+            self.assertRunOk("grep '^{} ' /proc/modules".format(self.module))
+
+        if self.vulkan:
+            icd = "/usr/share/vulkan/icd.d/mali.json"
+            output, exit_code = self.emulator.run("cat " + icd)
+            self.assertEqual(exit_code, 0, output)
+            self.assertIn("libmali.so.0", "\n".join(output))
+
+
+class TestSunxiMaliUtgard400Base(TestSunxiMaliBase):
+    __test__ = False
+    libs = GLES_LIBS
+    module = None
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-initrd", img])
+        self.emulator.login()
+
+
+class TestSunxiMaliUtgard400Eabihf(TestSunxiMaliUtgard400Base):
+    __test__ = True
+    ldso = "/lib/ld-linux-armhf.so.3"
+    config = ARMV7_CONFIG + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        """
+
+
+class TestSunxiMaliBifrostG31Fbdev(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libOpenCL.so.1"]
+    config = G31_CONFIG + \
+        """
+        BR2_PACKAGE_SUNXI_MALI_FBDEV=y
+        BR2_PACKAGE_SUNXI_MALI_OPENCL=y
+        """
+
+
+class TestSunxiMaliBifrostG31Wayland(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libgbm.so.1"]
+    config = G31_CONFIG + \
+        """
+        BR2_PACKAGE_SUNXI_MALI_WAYLAND=y
+        """
+
+
+class TestSunxiMaliValhallG57Fbdev(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libOpenCL.so.1"]
+    config = G57_CONFIG + \
+        """
+        BR2_PACKAGE_SUNXI_MALI_FBDEV=y
+        """
+
+
+class TestSunxiMaliValhallG57Gbm(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libOpenCL.so.1", "libgbm.so.1"]
+    vulkan = True
+    config = G57_CONFIG + VULKAN_CONFIG + \
+        """
+        BR2_PACKAGE_SUNXI_MALI_GBM=y
+        """
+
+
+class TestSunxiMaliValhallG57Wayland(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libOpenCL.so.1", "libgbm.so.1",
+                         "libwayland-egl.so.1"]
+    vulkan = True
+    config = G57_CONFIG + VULKAN_CONFIG + \
+        """
+        BR2_PACKAGE_SUNXI_MALI_WAYLAND=y
+        """
+
+
+class TestSunxiMaliValhallG57X11(TestSunxiMaliBase):
+    __test__ = True
+    libs = KBASE_LIBS + ["libOpenCL.so.1", "libgbm.so.1"]
+    vulkan = True
+    config = G57_CONFIG + VULKAN_CONFIG + \
+        """
+        BR2_PACKAGE_XORG7=y
+        BR2_PACKAGE_SUNXI_MALI_X11=y
+        """
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
