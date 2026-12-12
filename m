Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD3C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sO+4dLU2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fkTUxXc0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C67C40B2E;
	Sat, 12 Dec 2026 18:49:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyapGjvVKLzs; Sat, 12 Dec 2026 18:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71EA640B1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101387;
	b=T+ReVK7vTIJHGzjqGVfu3hBTVhI8m3AisO4iQ4peaqb94YK8bMr2f7MDSywtBHRTPmjb
	 /Mcb5jGPU4jgapPYLT3m2QwQQ/nzoCLHU4l8xi12In0tL5sWduHYnv0g0tp/mZhp49RXR
	 N/QUCECBFWyKkR4Ini+KcGLHy/81Cng3MHrEOj4+9HiSqvPwpIhreEUlO+kV0EsI2apzW
	 bOV5QbOOLj1AEy9iBFmf9OUMKgDTXaXdwlS8suUC22IoAqXoS2bHAu/td2+D+iCZsq+DI
	 XIhel0FzvGOfo1gDW+nmjcgQ8l9ycSoKBpPXyVmDAZ/ep3WwTpNIYz9n41Pwv8WBHGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101387;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Gy5ysu/FN70HcHWcF5rbZGAGLpVKZgGAN0y8toRWZGc=;
	b=Czj2GAiTj2gHmkl/thhID8lz6A0uSuIjGt+RQkC6Ru4/0fVD93AV6A7kEO/xKFvnxVe4
	 bjjZcwAhlNcbw1u2iDHkvtPe1vGqk4YzWkUdUYRpOTIoq4+tlEBarMT6w+zp828Mmc0/A
	 QHtDMhF0TLiSmfQ+QKrboSgfdmHi/CsSgtSJnoatTC+LozhgOyUJFqQkpBFSph/ogmrtx
	 BcdEfqreRHD/A8wC54El6ftdBK7KdcZt1fGO39LqF+rjmRfpmGsyztTe/5NnZyd8tZs4s
	 3fAIGjRLJE5gGM42Ly0lUBMVAwp599oZlTo45+/uLWniyE8t5MBfCgy4BxnnWsMlQ5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101387;
	bh=Gy5ysu/FN70HcHWcF5rbZGAGLpVKZgGAN0y8toRWZGc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sO+4dLU25lA7qOXVpfAfb351q0rOTrxmlN+wt+KrDs8Fy/l9GpU1VSvy+XWwt0vZs
	 QL9ryPMuzMgCh1PAjBsz7U5vZ2fCod1pK73a3BiVXkJnMUOeqq/3VVtHtK8BizuXgL
	 A7IQUelfmK2OzZgSVcynt1kFA+7oZatQAMGmoSmXy3yp2ipJ1pdRtxSosyY27aVaTC
	 XXzY828rECwhyr8xJZNvcKKkFAn323j6xafVPhtDSZZSuKwbETI6Ohk9sqUbN9/hiL
	 HR55ZmvLLUsNJtn/f6jFZ/8i42EFki1IvJS0v6cZkgkx2TJ4gW90RuxgUcnZrKLMiL
	 WSHda2D6UtAPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71EA640B1B;
	Sat, 12 Dec 2026 18:49:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1415225E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEAF381237
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnuSI0gU4GW4 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B5D8812BA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fkTUxXc0
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B5D8812BA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:41 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSA6xq0haPJBKcSA7xcLxh; Sat, 12 Dec 2026 19:49:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101379; bh=tSzrGOb5v6URGNHAp2cat5s+pD7vZX5bPZ/gtQejfis=;
 h=From:To:Subject:Date:MIME-Version;
 b=fkTUxXc0B3pZFZ7cUfaOA2aPo+ZrHviWg5ERzNyIRr0f2MISUjXQiqsq/lltVzo64
 uskLtBYmFovkGhU+gfD3uul4/uUDKZskVmOjkeUMSgBYi3XIR899bEmdAFee8133vH
 yja3N50GSmZUo85vIPcf3D5Wesnnb0N+1Vy3DwP+5mDxuouoapQGyvwXa9gG9uSzZb
 QXmnIvnoCHoX9bAYSi7aACbYj/jtN55FDnj+YV8MXbFva+khIc2jrE7yktr9jmxxgY
 rj8h/dkXZYngsTgBp4M0Fg9/P8zVIJ+GU7EV1bln59NVWDEwsvDh3Nd/NypzuTi6Eo
 grNcZq0p50S1Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:35 +0100
Message-ID: <a28e387a64da1be0216038ca2a366d1d4672cbba.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGX1pvqM+I9mLIURi6wJQpI20cfJ0HqPO314GBdvCXW1UbNNpTiF7/eiic4hxAgcLSX/Dje3AEXlZySNNgjgBZu2R5qlSKmrK4y9bY9slUzIX2ki2Ceh
 JKrHnAls47/OjdjknHmTD04Uyu01XqWBxTy1IuGISz5E0REIXCbsH2DcvV7pS9g0D+zy/4sgstCx353zZSY4aMJLLGKGMiZ5hOf9xgZEL70z5enmUBI0nFEk
Subject: [Buildroot] [PATCH 06/12] support/testing: add libnvme runtime test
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

Test libnvme through nvme-cli, on an NVMe controller emulated by
qemu: list the controllers and identify the namespace in JSON format,
identify the controller, read the SMART log, then write blocks with
an NVMe write command and read them back with an NVMe read command
and through the block device.

json-c is enabled for the JSON output of libnvme and nvme-cli.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 support/testing/tests/package/test_libnvme.py | 86 +++++++++++++++++++
 .../package/test_libnvme/linux-nvme.fragment  |  1 +
 3 files changed, 89 insertions(+)
 create mode 100644 support/testing/tests/package/test_libnvme.py
 create mode 100644 support/testing/tests/package/test_libnvme/linux-nvme.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 039afa5ffe..71721355d3 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1400,6 +1400,8 @@ F:	support/testing/tests/package/test_erlang_jiffy.py
 F:	support/testing/tests/package/test_libfuse3.py
 F:	support/testing/tests/package/test_liblo.py
 F:	support/testing/tests/package/test_libnss.py
+F:	support/testing/tests/package/test_libnvme.py
+F:	support/testing/tests/package/test_libnvme/
 F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
 F:	support/testing/tests/package/test_nfs_utils.py
diff --git a/support/testing/tests/package/test_libnvme.py b/support/testing/tests/package/test_libnvme.py
new file mode 100644
index 0000000000..8e429a757d
--- /dev/null
+++ b/support/testing/tests/package/test_libnvme.py
@@ -0,0 +1,86 @@
+import json
+import os
+
+import infra.basetest
+
+
+class TestLibNvme(infra.basetest.BRTest):
+    # libnvme is tested through nvme-cli, on an NVMe controller
+    # emulated by qemu. json-c enables the JSON output of both.
+    kernel_fragment = \
+        infra.filepath("tests/package/test_libnvme/linux-nvme.fragment")
+    config = \
+        f"""
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.2"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{kernel_fragment}"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_PACKAGE_JSON_C=y
+        BR2_PACKAGE_NVME=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        BR2_TARGET_ROOTFS_CPIO_GZIP=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    serial = "BR2NVME0001"
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "Image")
+        nvme_img = os.path.join(self.builddir, "images", "nvme.img")
+        with open(nvme_img, "wb") as f:
+            f.truncate(64 * 1024 * 1024)
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57",
+                                    "-m", "256M", "-initrd", img,
+                                    "-drive", f"file={nvme_img},if=none,id=nvm,format=raw",
+                                    "-device", f"nvme,serial={self.serial},drive=nvm"])
+        self.emulator.login()
+
+        output, exit_code = self.emulator.run("nvme version")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("libnvme version", "\n".join(output))
+
+        self.assertRunOk("[ -c /dev/nvme0 ] && [ -b /dev/nvme0n1 ]")
+
+        # List the controllers, in JSON format.
+        output, exit_code = self.emulator.run("nvme list -o json", timeout=30)
+        self.assertEqual(exit_code, 0)
+        devices = json.loads("\n".join(output))["Devices"]
+        self.assertEqual(len(devices), 1)
+        self.assertEqual(devices[0]["SerialNumber"], self.serial)
+        self.assertTrue(devices[0]["ModelNumber"].startswith("QEMU NVMe"))
+        self.assertEqual(devices[0]["PhysicalSize"], 64 * 1024 * 1024)
+
+        # Identify the controller and the namespace.
+        output, exit_code = self.emulator.run("nvme id-ctrl /dev/nvme0", timeout=30)
+        self.assertEqual(exit_code, 0)
+        self.assertRegex("\n".join(output), rf"sn\s+:\s+{self.serial}")
+
+        output, exit_code = self.emulator.run("nvme id-ns /dev/nvme0n1 -o json", timeout=30)
+        self.assertEqual(exit_code, 0)
+        ns = json.loads("\n".join(output))
+        self.assertEqual(ns["nsze"], 64 * 1024 * 1024 // 512)
+
+        output, exit_code = self.emulator.run("nvme smart-log /dev/nvme0", timeout=30)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("critical_warning", "\n".join(output))
+
+        # Write 8 blocks with an NVMe write command, read them back
+        # with a read command, and through the block device.
+        self.assertRunOk("dd if=/dev/urandom of=/tmp/in.bin bs=4096 count=1")
+        cmd = "nvme write /dev/nvme0n1 --start-block=16 --block-count=7 --data-size=4096 --data=/tmp/in.bin"
+        self.assertRunOk(cmd, timeout=30)
+        cmd = "nvme read /dev/nvme0n1 --start-block=16 --block-count=7 --data-size=4096 --data=/tmp/out.bin"
+        self.assertRunOk(cmd, timeout=30)
+        self.assertRunOk("cmp /tmp/in.bin /tmp/out.bin")
+        self.assertRunOk("dd if=/dev/nvme0n1 of=/tmp/blk.bin bs=512 skip=16 count=8 iflag=direct")
+        self.assertRunOk("cmp /tmp/in.bin /tmp/blk.bin")
diff --git a/support/testing/tests/package/test_libnvme/linux-nvme.fragment b/support/testing/tests/package/test_libnvme/linux-nvme.fragment
new file mode 100644
index 0000000000..f1fac45826
--- /dev/null
+++ b/support/testing/tests/package/test_libnvme/linux-nvme.fragment
@@ -0,0 +1 @@
+CONFIG_BLK_DEV_NVME=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
