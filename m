Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72007606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cPdnGIun;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TQK3GJId
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3942840CF2;
	Sat, 12 Dec 2026 18:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x-HITv5arsDi; Sat, 12 Dec 2026 18:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08BA140B06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101417;
	b=mRxtEJTQauAzUIPVYngavvp3EmcuSsdlM5/+FGDS+8ibgLtNb6Lkc3D67ZBCuSGATxaw
	 5gf/sZwfliZvjwGCnL1KE0HkZLpARkIGdwkKi7J18ngDetu7/CPT+167Cd0VaKBqlXd2O
	 KpsOrT0/eRSUZTKoF2TUrUTpovh8fnc6jawi0gHCV8VgkzNxcsHOWkYKL5eO95zNrWZT3
	 cQOFw419tMazyrYJPqxuisOfBeilz+JnkBXXX2KuGl8qMYHXHkgB9GzcyQ/K7nqMAZhfO
	 b1UKTkj8UmfYHpvemb4WsA+0EWEP96JPcqQ1nHCZkVRCULBEGFFw7hrdVGspxZUUOvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=H3ISJb6bEnwp+kejht/gso130GYm3MxqTcaGKeXKhDM=;
	b=osft4bHfc78hyoOB4SQN4FUyrT+bssojycbB6nnQ2hjuYRf6HJgtcDoRRpSyYrQan8Wd
	 80hlytTRwILKqXBM4lAYzk5q7LChlHgqNBJ5eVSAmAXI1nhjr681re+vUMy50l7VIxeDV
	 MEF+Mowl15CGz0kUcCaGtySiPd7/loztXrRTCgRt7KO3GYh7JmdFlgc4CITOT2S9JJZz8
	 KoW9oQ3nFx4J3/TloRz/I3wrkTeRiJM/u16fy0s2TaTKL78MHRu/yEh7acXcQ0+BJPM9C
	 XZEwl+iu0+l65FEKDArW4zAUZW1jIJgpPK1lO5cxpSUuoZyJk2luTK3XUdImgNah6jQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101417;
	bh=H3ISJb6bEnwp+kejht/gso130GYm3MxqTcaGKeXKhDM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cPdnGIunX7MNnbue+VSn7Q2YAmQLqAuVIarIHViiwrmQqhtQZCXtK5C7e1TPL40D/
	 VrIIbTdZa/ZiFo5ZBLdx5CNwpwH57e3Wt9OSQ4/NxwUTPwmCM2XYQ85jy6e428sraR
	 +6jFMx9FmZdAp+/gBUoxThe9DaOy6lnbf8jFaTl+F7CawuEjbmitBJppRfesB2RIIz
	 LD15ON+dw4UZmpO7zzXlwQ9ruqEVL0zjwRkPWu+TlYYJzQZiu+1xtm5SExitsMxwcJ
	 kNeB+rBo6vv/9rdu4NvgKgHWAVcgd9qI4bJm8cpKOpext60eSnFzMxTwbOLls4gJA+
	 4WSiVxFinvbRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08BA140B06;
	Sat, 12 Dec 2026 18:50:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A8C3B25E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 984B260675
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQuPtbltg8s0 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:50:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 501D6606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TQK3GJId
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 501D6606D6
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:11 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSAaxq0t4PJBKcSAaxcM1U; Sat, 12 Dec 2026 19:50:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101409; bh=3TMKNh4VfXl+BBgqFFqHhfhZMpppk37+tLqwIRhQNq4=;
 h=From:To:Subject:Date:MIME-Version;
 b=TQK3GJIdV47P/NNvzSuY7qXV09Sn16vgdi0Ubv2tafGzYxMxEUvDudHuMRKjNEENn
 qIxpQnLXoWCoSdrNscH08gOQkwg1GWr+PVDm4lvpYpKruVwPOg2zmmqCoPuSUcUFIM
 5gvRD9tCH3qB3WzIYpI60nGRzPpiAKvUy8drGRcVxL0ocPg3z8XDYLZ7fM8rn6jgd9
 x7659An3fg720nocnOpECq9rsS66GEgZAc/o7Qtw5rqRkCXOuAX7kGyVHoUMSomQW0
 GbEususqsYqx+vrgxTX8AWgh+Ou043IN+Vqz4kDR0A5CHB9NrXEd055eza0pn8kM1H
 hSr/WLaw4fm/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:50:06 +0100
Message-ID: <4083c5ef66301ceed607ce8276bc1134b4965c95.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN2yk7e79u3XB+gf18NeyLDu2VBMNYw2GFreEe6ymSyCYAtPDrB1bbSe5JXQW1BMENjqWZjQvHfjzDfBRltB+0cN/46PtROZoeBUvqTKJkQ26kvCMsM0
 32hAUMhGeC9VdDrN+m9y7R3lUA0aJRDJKmfILTKldGt8yQCuhVoig0VVz9noQhzIy523IWtjky1oDZj0Y1cRCBcARJSB+mkA5UEEAq+LqfHFdlwtUfAVPNQX
Subject: [Buildroot] [PATCH 10/12] support/testing: add udisks runtime test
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

Test udisks, and libblockdev as its backend, on the qemu aarch64-virt
kernel with loop devices, eudev, D-Bus and polkit: check that udisksd
is started by D-Bus activation, set up a loop device on an ext4 image
with udisksctl, check its properties, mount and unmount it, format it
through the D-Bus API, then delete the loop device.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   2 +
 support/testing/tests/package/test_udisks.py  | 114 ++++++++++++++++++
 .../package/test_udisks/linux-udisks.fragment |   1 +
 3 files changed, 117 insertions(+)
 create mode 100644 support/testing/tests/package/test_udisks.py
 create mode 100644 support/testing/tests/package/test_udisks/linux-udisks.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index ba6b7c9f31..5a52c49839 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1414,6 +1414,8 @@ F:	support/testing/tests/package/test_qt5/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
+F:	support/testing/tests/package/test_udisks.py
+F:	support/testing/tests/package/test_udisks/
 F:	support/testing/tests/package/test_util_linux.py
 F:	support/testing/tests/package/test_util_linux/
 F:	support/testing/tests/package/test_vim.py
diff --git a/support/testing/tests/package/test_udisks.py b/support/testing/tests/package/test_udisks.py
new file mode 100644
index 0000000000..92025b1a6f
--- /dev/null
+++ b/support/testing/tests/package/test_udisks.py
@@ -0,0 +1,114 @@
+import os
+import re
+
+import infra.basetest
+
+
+def strip_colors(text):
+    return re.sub(r"\x1b\[[0-9;]*m", "", text)
+
+
+class TestUdisks(infra.basetest.BRTest):
+    # udisks (and libblockdev, its backend) is tested on a loop device
+    # set up by udisks itself. It needs udev, D-Bus and polkit, and a
+    # kernel with loop block devices.
+    kernel_fragment = \
+        infra.filepath("tests/package/test_udisks/linux-udisks.fragment")
+    config = \
+        f"""
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.2"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{kernel_fragment}"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_PACKAGE_UDISKS=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        BR2_TARGET_ROOTFS_CPIO_GZIP=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def udisksctl(self, args):
+        cmd = f"udisksctl {args} --no-user-interaction"
+        output, exit_code = self.emulator.run(cmd, timeout=60)
+        self.assertEqual(exit_code, 0, output)
+        return strip_colors("\n".join(output))
+
+    def info(self, dev):
+        self.assertRunOk("udevadm settle", timeout=60)
+        output, exit_code = self.emulator.run(f"udisksctl info -b {dev}", timeout=60)
+        self.assertEqual(exit_code, 0)
+        return strip_colors("\n".join(output))
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57",
+                                    "-m", "512M", "-initrd", img])
+        # Starting udev, D-Bus and polkit takes time under emulation.
+        self.emulator.login(timeout=120)
+
+        disk = "/tmp/disk.img"
+
+        self.assertRunOk("pidof dbus-daemon")
+        self.assertRunOk("pidof polkitd")
+
+        # udisksd is started by D-Bus activation.
+        output, exit_code = self.emulator.run("udisksctl status", timeout=120)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("MODEL", output[0])
+        self.assertRunOk("pidof udisksd")
+
+        # Set up a loop device on an ext4 image through udisks.
+        self.assertRunOk(f"dd if=/dev/zero of={disk} bs=1M count=64")
+        self.assertRunOk(f"mkfs.ext4 -q -L brdata {disk}", timeout=60)
+        text = self.udisksctl(f"loop-setup -f {disk}")
+        m = re.search(r"as (/dev/loop[0-9]+)", text)
+        self.assertIsNotNone(m, text)
+        loop = m.group(1)
+        obj = "/org/freedesktop/UDisks2/block_devices/" + os.path.basename(loop)
+
+        text = self.info(loop)
+        self.assertRegex(text, rf"BackingFile:\s+{disk}")
+        self.assertRegex(text, r"IdType:\s+ext4")
+        self.assertRegex(text, r"IdLabel:\s+brdata")
+
+        # Mount it, write a file, and unmount it.
+        text = self.udisksctl(f"mount -b {loop}")
+        m = re.search(r"Mounted \S+ at (\S+)", text)
+        self.assertIsNotNone(m, text)
+        mnt = m.group(1).rstrip(".")
+        self.assertRunOk(f"grep -q ' {mnt} ext4 ' /proc/mounts")
+        self.assertRunOk(f"echo udisks-ok > {mnt}/file.txt")
+        self.udisksctl(f"unmount -b {loop}")
+        self.assertRunNotOk(f"grep -q ' {mnt} ' /proc/mounts")
+
+        # Format it again, with another label, through the D-Bus API:
+        # this uses the filesystem plugin of libblockdev.
+        cmd = "gdbus call --system --dest org.freedesktop.UDisks2 " + \
+            f"--object-path {obj} --method org.freedesktop.UDisks2.Block.Format " + \
+            "ext4 \"{'label': <'formatted'>}\""
+        self.assertRunOk(cmd, timeout=120)
+        text = self.info(loop)
+        self.assertRegex(text, r"IdType:\s+ext4")
+        self.assertRegex(text, r"IdLabel:\s+formatted")
+
+        # The file is gone after formatting.
+        text = self.udisksctl(f"mount -b {loop}")
+        mnt = re.search(r"Mounted \S+ at (\S+)", text).group(1).rstrip(".")
+        self.assertRunNotOk(f"[ -e {mnt}/file.txt ]")
+        self.udisksctl(f"unmount -b {loop}")
+
+        # Tear down the loop device.
+        self.udisksctl(f"loop-delete -b {loop}")
+        self.assertRunOk("udevadm settle", timeout=60)
+        output, exit_code = self.emulator.run(f"cat /sys/block/{os.path.basename(loop)}/loop/backing_file")
+        self.assertNotEqual(exit_code, 0)
diff --git a/support/testing/tests/package/test_udisks/linux-udisks.fragment b/support/testing/tests/package/test_udisks/linux-udisks.fragment
new file mode 100644
index 0000000000..8c3151fabd
--- /dev/null
+++ b/support/testing/tests/package/test_udisks/linux-udisks.fragment
@@ -0,0 +1 @@
+CONFIG_BLK_DEV_LOOP=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
