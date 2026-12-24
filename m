Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE87606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yw6dZHZw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c2fZhDkI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DE35807BE;
	Thu, 24 Dec 2026 06:57:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZtKYf2FcXDeW; Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9F43980839
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095468;
	b=Aku+/TD2mo40NyBT8Ifa/s8c29TVlRB1s5p/dxgBN06/oT+PuKV28TYOOyrRgnFP2yfT
	 F1nlq63spYuRfciYJUGUdu9/1EyVhRJPwZFfFOpoNZKv1YT7ryphHLb7h11CcomDFj+Nw
	 zhT+wuzSm6xUBTLu/dXdaPSvob5Kl8iiZzAPoshVXUbPg2BC2mUYHzgojL6/rTPN7FWas
	 ie0LNS/u7vHgRxQyp9N+0j/t02zHddQXTmgrnrBDw8ATvUHGFSqSqNo67h5H0Yjw2Z8S9
	 4zaLA6ONGASLRsX+O9+HDniZauWjx57EpLVvIy55L9XmwBFKgZMvP9TC5XorWZXd61Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dS8wrVwL3jrkDQlung4CUXTornDZSmdGUaO0GM50Klk=;
	b=V/0apmlhWT3NvaP6rodPOqwmIrGNg7Il5TeRbItP1e35SLdNVqzZAmTSRBxVLEKclaN1
	 R8vWH/wzRVymzfVJSVaQ8Oagv0v29/wt8g7uDQyhBi0ReqbppphkTqkv90v7jSjvVOk+8
	 IJE61RaWiPZynix5NJJmJicLhxeptwpsX8JfRfVXp2aFmWWeolZTRqSx5ifUtwXPZGrK1
	 i5rIVyxgA+MekpEXtTgiRbbS1TUDBJPTcKCboEi1bVjUfZhapLUXqqg1ArXbn1+tb9115
	 LzbS5ZQoKSebwWBgv5DK1rgcyr1mTGaFfAhj/acBkVcOJn4AO+Q7bVK2bBmn38Mc5RQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095468;
	bh=dS8wrVwL3jrkDQlung4CUXTornDZSmdGUaO0GM50Klk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yw6dZHZwayfkaKkiIt8LsGvtrfcvldoIVE5VqBDbBTlL+ySCotaghy88AkKVagq96
	 2XpEnll7fH6NDEXI/ztpJsj4tNm5QeftArFInbBNwc5nvQXzqV6Vbvu49ZiO7SM+cf
	 iCKl2nTNnICSVRVtx5xTAUOL0FGh9V8NYwDYzjZ5BCbFPUcAYtVgBMFhKw3t+T0wZF
	 BHHsfd8au/nzprtkxcriK20yhWUjcl4GI/dGq1NLaFDoKxqzE6hF846vQoZXtMIpQ7
	 iXAh9ulLK9jIrASEnSYNjJu/Cdrje1caknTusF+xjsR5LOFe1eXcU7vA2kurlWO7P6
	 xq6hqw1XEj6/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F43980839;
	Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 86F1D2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7873640CDE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUmXmv7jfPmk for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 63CE540CD7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=c2fZhDkI
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 63CE540CD7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcllxIOnOiOfWgclmx6MG3; Thu, 24 Dec 2026 07:57:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095466; bh=6S+LJjdfOmhP+29TQhDfIrT3w8XlCvz+BFVpdsF5abg=;
 h=From:To:Subject:Date:MIME-Version;
 b=c2fZhDkIbmcwrKZCUZz0+M6RWTNp3xGDSKv+K+1DKjgdtLANAeF5p/PZ8R4W2tr5p
 ZXA2kGwBRRj/CV2J6VeuZdj2RDe9XBcOVzcITWkVejP7JFjWgFwP+Nl2wgeioRy1Ct
 LPnjClcu8ubFmZ8JSyO8nud4oYKSlwreW/J/l0FlKNxJ2dXn4HYUXTlfGk6xkcwOq+
 drQkojT0ptOgxZefQ3KD7m+kwI8aQ+izUOU6FML2jQvcKEIs8QoTR4gD8BmnYZmNIm
 ZNFplcTj3u18MGl7MHtL68XJBbL5iqvdeh+tjnx6o7tbiTAupNRZ8VQQQAcTC8ShiY
 5WGphvs9T+kiQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:57:38 +0100
Message-ID: <672214ea5018cd009bcc38f4099e97ada6c83df3.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIKSwbH73kN77t5+sW2Y0YJdRMwu65syVwGxbzurIeZMo6GvzoA4MsUKXVIA51Cd13DrqifMu2nCovxk1OFWArM/ZdcGLBgDSpRXanQxYqYflwN2D+an
 oo/CZ9xnH8XVycJe2xFhLLvn4K8TFvGPhiaEgdGzyV8rBVv8AR0Ea1PA+cTlMt5F/mNWljFMfR970fM57sONwWQiWAImP6XF5D3pHhcF/U47XOeS6qeOfdzh
 qZpvpUifZK2jksuReH9w2UcHzmCNgHQ4a+uP+1RCwsc=
Subject: [Buildroot] [PATCH 15/21] support/testing: add sunxi-mali-utgard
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

There is no Mali GPU in QEMU, so the libraries cannot render anything,
but most of what can go wrong with a binary blob can still be checked:
a missing library, an unresolved symbol or a glibc symbol version newer
than the one of the toolchain.

So boot the system and load libMali.so, and the EGL, GLESv1_CM, GLESv2
(and in the wayland case gbm and wayland-egl) libraries pointing to it,
through the dynamic loader with LD_WARN=yes and LD_BIND_NOW=1, which is
what "ldd -r" does, and fail if anything is reported as not found or
undefined.

Test every library the package can install: r6p2 fbdev, r6p2 wayland
and r8p1 fbdev, on aarch64 (qemu virt) and armv7 (vexpress).

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   1 +
 .../tests/package/test_sunxi_mali_utgard.py   | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 support/testing/tests/package/test_sunxi_mali_utgard.py

diff --git a/DEVELOPERS b/DEVELOPERS
index da9edb62de..d0278985b0 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1405,6 +1405,7 @@ F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_rockchip_mali.py
 F:	support/testing/tests/package/test_sunxi_mali.py
+F:	support/testing/tests/package/test_sunxi_mali_utgard.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_sunxi_mali_utgard.py b/support/testing/tests/package/test_sunxi_mali_utgard.py
new file mode 100644
index 0000000000..14b63ed466
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_mali_utgard.py
@@ -0,0 +1,146 @@
+import os
+
+import infra.basetest
+
+# There is no Mali GPU in QEMU, so nothing can be rendered. These tests
+# check what can go wrong without the hardware: that the blob is
+# installed with its symlinks, that every library it needs is there and
+# that all its symbols, glibc symbol versions included, resolve
+# (LD_BIND_NOW makes the dynamic loader bind them all at load time).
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
+    BR2_PACKAGE_SUNXI_MALI_UTGARD=y
+    """
+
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
+    BR2_PACKAGE_SUNXI_MALI_UTGARD=y
+    """
+
+R6P2_FBDEV_CONFIG = \
+    """
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_R6P2=y
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_FBDEV=y
+    """
+
+R6P2_WAYLAND_CONFIG = \
+    """
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_R6P2=y
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_WAYLAND=y
+    """
+
+R8P1_FBDEV_CONFIG = \
+    """
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_R8P1=y
+    BR2_PACKAGE_SUNXI_MALI_UTGARD_FBDEV=y
+    """
+
+FBDEV_LIBS = ["libMali.so", "libEGL.so.1", "libGLESv1_CM.so.1",
+              "libGLESv2.so.2"]
+WAYLAND_LIBS = FBDEV_LIBS + ["libgbm.so.1", "libwayland-egl.so"]
+
+
+class TestSunxiMaliUtgardBase(infra.basetest.BRTest):
+    __test__ = False
+    config = AARCH64_CONFIG
+    arch = None
+    libs = FBDEV_LIBS
+
+    def login(self):
+        if self.arch == "aarch64":
+            img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+            kern = os.path.join(self.builddir, "images", "Image")
+            self.emulator.boot(arch="aarch64",
+                               kernel=kern,
+                               kernel_cmdline=["console=ttyAMA0"],
+                               options=["-M", "virt", "-cpu", "cortex-a53",
+                                        "-m", "512M", "-initrd", img])
+        else:
+            img = os.path.join(self.builddir, "images", "rootfs.cpio")
+            self.emulator.boot(arch="armv7",
+                               kernel="builtin",
+                               options=["-initrd", img])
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
+    def test_run(self):
+        self.login()
+        for lib in self.libs:
+            self.check_lib("/usr/lib/" + lib)
+
+
+class TestSunxiMaliUtgardR6p2FbdevAarch64(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "aarch64"
+    config = AARCH64_CONFIG + R6P2_FBDEV_CONFIG
+
+
+class TestSunxiMaliUtgardR6p2WaylandAarch64(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "aarch64"
+    libs = WAYLAND_LIBS
+    config = AARCH64_CONFIG + R6P2_WAYLAND_CONFIG
+
+
+class TestSunxiMaliUtgardR8p1FbdevAarch64(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "aarch64"
+    config = AARCH64_CONFIG + R8P1_FBDEV_CONFIG
+
+
+class TestSunxiMaliUtgardR6p2FbdevArmv7(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "armv7"
+    config = ARMV7_CONFIG + R6P2_FBDEV_CONFIG
+
+
+class TestSunxiMaliUtgardR6p2WaylandArmv7(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "armv7"
+    libs = WAYLAND_LIBS
+    config = ARMV7_CONFIG + R6P2_WAYLAND_CONFIG
+
+
+class TestSunxiMaliUtgardR8p1FbdevArmv7(TestSunxiMaliUtgardBase):
+    __test__ = True
+    arch = "armv7"
+    config = ARMV7_CONFIG + R8P1_FBDEV_CONFIG
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
