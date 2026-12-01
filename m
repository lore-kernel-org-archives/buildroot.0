Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CF6606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 21:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C6Rd0W9B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGUi+VDI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B7BF81E52;
	Tue,  1 Dec 2026 21:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zq61MM_dj9cX; Tue,  1 Dec 2026 21:54:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 113CC81E91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796162097;
	b=nz05muALiXBwN6q07Yd6OSyDId2wE4x2rZBxHtZFI5Ml8tjDR3Qwp3CUpPDeWlb2+l7t
	 jtVC5XxZjjag1e43dcV6e10etTgBkqTng0/Brko6i5qW4vDr46UYHsT1RbYGTSjCGfWQn
	 o8txpdAqOfVcFJheQfSGwoGD22BE8+uSnxX4e1+HwmGA+djISZYtC5aYkkgkWXIcV2ON0
	 U3TJ5k7gawivuB8s+T89VKIoLKZcQqGtRM4BFFIHtMKwSd834ThREAsmLocWo/0ut2tkJ
	 AVIftcjOc8yf4TE4hd0VnXmpVeU0hC705fYI2JEC/Cd0ZAjQ32K4sjGGe9fW+5hvhVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796162097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JVzRR6jTMZO/XrKCoS0h4PzX1GVrJYFxtBWkdK2aCGU=;
	b=VUhQkkzJR7JmagjcedNIEeqHKXFnh3wvXm8BR0i7enLbVv8k0W7cNfcCWvyu8wSgxCSE
	 CdjFkLLASG6bng1dzz8ttO6xnNnQpf673N2joEalOhUttkd2IL0zYi5Y2BQr7hfDn5k0v
	 vO7Z8aD1+Uoijj5O2uWEfnCx5uUkBam0PnLRMtFq8LtWbBcABJ3KVkknaSx5myIqQl6gv
	 wU7ARAyu8BoFm0X2uGRwbNuCU75ixmnEMOjjKqmplXjYk3zQG/C8hNBIfEalydKj1ocry
	 yig2nB8CCiG5suy1+8UoDBLUTIf9CVvrdDlH/U81C93ZC/hXofkRvoniJ+wmsYlaU8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796162097;
	bh=JVzRR6jTMZO/XrKCoS0h4PzX1GVrJYFxtBWkdK2aCGU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C6Rd0W9B6pBTNM6cbENLpJzdHNFsEDc8mW00P3JjOqQfB6nxXoZzT2/AT3JE84IZl
	 6UiUtzog0jGefO5b6B0xIDurHR82zBNn1kJVmszrK91TrZWMVfDPi5i1As2fLL5oZk
	 7P9zI5o/gpIShrz0Csb3PC5NAmhVFphVqDFhJ2iriBXR1yTl7uIA4ZfKlIj9KK2XFQ
	 8fPkvBr56SakYsy3uGdXtQVNZABCNIa+B+4PiNOC5sqxcElmtiRmZ2erQUkhmYXdQ7
	 do+fcV0/kbV5a6gxxpqj9PLWA0UHwL7Hf3u6+wUddLzheyzUlNZMog8TaOO9mn2K8F
	 15b8YYA1rWcOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 113CC81E91;
	Tue,  1 Dec 2026 21:54:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BAD64AFC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A0A5C608BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id At8JngIN4iJd for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 21:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74C376089F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=mr.zoltan.gyarmati@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DGUi+VDI
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74C376089F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 21:54:54 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so95761605e9.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 13:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796162092; x=1796766892; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fOuMmX0eLZbMOav3RK+6YCqVw7siRpVoKL2V5cAGZJ4=;
 b=DGUi+VDI4zC+FVHaaKTU2mI6p34O5MKU9kgYquvbSBMedlaSQp4k56q9w8HN2i30+B
 24wXiheOlLQmXnXga0hZ/+/xUx7QuMELXN0krSMv8cXM6QBiZTTHReBd7P3ftXNAOpYx
 3Ta5krw4eMU37gwh8Cj+Te6TBsF5ClBdeywGTaE3ZXlDoMchvL3LdJc+axZL4ZNu/LjL
 DAKqDBOjDbA/VJq8MWSUI335B7jgvleAkvHkQT4p7jmrC/kbKLHCJPkg4HGSZ/1S271T
 49e8PZqKCX84J9+p1hdmMy2Acyv9W9N4y2X2b4+xiSzogOVaL4P0qVP7RiVdhx8rcrL7
 dYvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796162092; x=1796766892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fOuMmX0eLZbMOav3RK+6YCqVw7siRpVoKL2V5cAGZJ4=;
 b=mxL/xpmiry5sy6hRYltntVhUOqAkWV+p2VOtj55AWC+hil1JrzRWojNTBvpdVkCY+y
 3iLLfTrq6vlGrm0Ko9JmnklWR+0Tee7AdEV33InB3cTpca5PnHTQkszcCoSs6VfgiQ7P
 C+ZQ/KfsnjbSPxtL/nEtcgyiR47CHwzxz4pukmTrHYSqnOYepnOWPCre1C+z/TeO71Yd
 OUuFAnSN2TdjHYtZ2Hzpd+TZM/2ZUIMLCogbGbsAsbZTGVt9cNifAyXX75qxdzWymKoE
 s/gm0zATLAVg6sUjFXk03e5kGEMtdXvW+tMN7GQR2AcSx0RCJtU+stgLN1hiXCAyTw4j
 wUKw==
X-Gm-Message-State: APuU4Z/kvg2LXxy9BsFUE6TIoQ/EJQmgNh6eC1fUGm4DDEjMvbmWcVHZ
 IaftA6EJHgsRvqqaHWDzsdd6Iku5hIjDTxcSD3rkIE5RtCMY+2of2qPDFJcTrQ==
X-Gm-Gg: AZFdTZcod2j5Zp34sOiNh6ca2pVNnIADl0GTvz+sWHefAvjgAg8AYjlmuMCvm0aUGdy
 gTUGAH6S5ZVIuL1mOu4tXT49lnM0nMkzTwRZh5udeMXBHCDnE4+aagnUnZOPOLlh1rDYStfg4bK
 32KNb6fmbZetTvzEm6kpcuXerXfiahvl8Kgi2OcBwGws9SlDocrZ/pGZE3W0ah9xFNTYMDWjIKD
 jmZCybkDs193KPPw3heEQ1ujcKlAFhyMbILONwX+DYUwGSd9D3m5cmLOt74AROEVYzH/tUwAAm0
 3a67t8ZXLPqyW5gXrl2xHN37svSmRC8yKjRErON+xUVlWvaXqLvbp5kyI97qozuFNA93JNMoZcg
 14uZvjG3ZrHOCtUl5IGZPAnFvVslhU582x9gH+u52TYJ3lkGephHF3/QVoXk6jLIbfYwTQ+jzm0
 RcUGgwIRvgrvwlnFTKIT/hMOu3b0/srV0uwxOJMhuMRHwItY4ypWnPfkpYkY4jbIVQ9P7ap4USX
 tn+r6wb7P0LdEMLUf+sDm7orpfxGVadw3/8hYtx7yzJYNbHatuNy1DE0BohJNY4a5iBkOad1W+P
 fr/E1fwfqN33Fqzv6VTyIXEiRZ8EnOU8UVEVDBXaWicgBebqBU0EM39sOiHAPZ+0pKMw0AoRiWV
 Yb3g2
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bb88922a67mr726580045e9.31.1796162092195; 
 Tue, 01 Dec 2026 13:54:52 -0800 (PST)
Received: from PECS-93BMLD4.foss.net (254C2389.nat.pool.telekom.hu.
 [37.76.35.137]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm383641865e9.4.2026.12.01.13.54.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:54:51 -0800 (PST)
From: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Tue,  1 Dec 2026 22:54:46 +0100
Message-ID: <20261201215447.1344966-2-mr.zoltan.gyarmati@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201215447.1344966-1-mr.zoltan.gyarmati@gmail.com>
References: <20261201215447.1344966-1-mr.zoltan.gyarmati@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH next 2/2] support/testing: add spi-tools runtime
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Also adopting the package and its test in DEVELOPERS

Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
---
 DEVELOPERS                                    |  3 +
 .../testing/tests/package/test_spi_tools.py   | 89 +++++++++++++++++++
 .../test_spi_tools/linux-spidev.fragment      |  2 +
 3 files changed, 94 insertions(+)
 create mode 100644 support/testing/tests/package/test_spi_tools.py
 create mode 100644 support/testing/tests/package/test_spi_tools/linux-spidev.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 9462f8e5f0..0b06ccb63f 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3688,7 +3688,10 @@ F:	package/qt6/qt6core5compat/
 F:	package/quazip/
 F:	package/shapelib/
 F:	package/simple-mail/
+F:	package/spi-tools/
 F:	package/tinc/
 F:	support/testing/tests/package/test_libusb_compat.py
 F:	support/testing/tests/package/test_libusb_compat/
 F:	support/testing/tests/package/test_quazip.py
+F:	support/testing/tests/package/test_spi_tools.py
+F:	support/testing/tests/package/test_spi_tools/
diff --git a/support/testing/tests/package/test_spi_tools.py b/support/testing/tests/package/test_spi_tools.py
new file mode 100644
index 0000000000..d0eda8f080
--- /dev/null
+++ b/support/testing/tests/package/test_spi_tools.py
@@ -0,0 +1,89 @@
+import os
+
+import infra.basetest
+
+
+class TestSpiTools(infra.basetest.BRTest):
+    # The Qemu sabrelite machine emulates an i.MX6 with a SST25VF016B
+    # SPI flash connected to the first ECSPI controller, which is
+    # also described in the Kernel device tree. We rebind this device
+    # to spidev to test the spi-tools against a real SPI slave. The
+    # i.MX SPI driver needs the SDMA driver, which is built as a
+    # module in imx_v6_v7_defconfig, so we build it in the Kernel.
+    linux_fragment = \
+        infra.filepath("tests/package/test_spi_tools/linux-spidev.fragment")
+    config = \
+        f"""
+        BR2_arm=y
+        BR2_cortex_a9=y
+        BR2_ARM_ENABLE_VFP=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttymxc0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.7"
+        BR2_LINUX_KERNEL_DEFCONFIG="imx_v6_v7"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{linux_fragment}"
+        BR2_LINUX_KERNEL_DTS_SUPPORT=y
+        BR2_LINUX_KERNEL_INTREE_DTS_NAME="nxp/imx/imx6q-sabrelite"
+        BR2_PACKAGE_SPI_TOOLS=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        BR2_TARGET_ROOTFS_CPIO_GZIP=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    spidev = "/dev/spidev0.0"
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "zImage")
+        dtb = os.path.join(self.builddir, "images", "imx6q-sabrelite.dtb")
+        # The emulator always uses "-serial stdio" first, which is
+        # connected to the first UART (ttymxc0).
+        self.emulator.boot(arch="armv7",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttymxc0"],
+                           options=["-M", "sabrelite", "-smp", "4", "-m", "1G",
+                                    "-dtb", dtb, "-initrd", img,
+                                    "-display", "none"])
+        self.emulator.login()
+
+        # Check the programs can execute.
+        self.assertRunOk("spi-config --version")
+        self.assertRunOk("spi-pipe --version")
+
+        # At boot, the flash is bound to the spi-nor driver. Rebind
+        # it to spidev.
+        dev = "/sys/bus/spi/devices/spi0.0"
+        self.assertRunOk(f"echo spi0.0 > {dev}/driver/unbind")
+        self.assertRunOk(f"echo spidev > {dev}/driver_override")
+        self.assertRunOk("echo spi0.0 > /sys/bus/spi/drivers/spidev/bind")
+        self.assertRunOk(f"test -c {self.spidev}")
+
+        # Query the current configuration.
+        output, exit_code = self.emulator.run(f"spi-config -d {self.spidev} -q")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("mode=0", output[0])
+
+        # Change the SPI mode, and check it is applied.
+        self.assertRunOk(f"spi-config -d {self.spidev} -m 3")
+        output, exit_code = self.emulator.run(f"spi-config -d {self.spidev} -q")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("mode=3", output[0])
+        self.assertRunOk(f"spi-config -d {self.spidev} -m 0")
+
+        # Querying and setting options at the same time is not
+        # allowed.
+        _, exit_code = self.emulator.run(f"spi-config -d {self.spidev} -q -m 0")
+        self.assertNotEqual(exit_code, 0)
+
+        # Send the JEDEC "Read Identification" command (0x9f) to the
+        # flash, and check its answer. The SST25VF016B has the
+        # manufacturer ID 0xbf, and the device ID 0x2541.
+        cmd = "printf '\\237\\000\\000\\000'"
+        cmd += f" | spi-pipe -d {self.spidev} -b 4 -n 1 > /tmp/jedec-id"
+        self.assertRunOk(cmd)
+        output, exit_code = self.emulator.run("od -An -tx1 /tmp/jedec-id")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("bf 25 41", output[0])
diff --git a/support/testing/tests/package/test_spi_tools/linux-spidev.fragment b/support/testing/tests/package/test_spi_tools/linux-spidev.fragment
new file mode 100644
index 0000000000..579f3e3aed
--- /dev/null
+++ b/support/testing/tests/package/test_spi_tools/linux-spidev.fragment
@@ -0,0 +1,2 @@
+CONFIG_IMX_SDMA=y
+CONFIG_SPI_SPIDEV=y
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
