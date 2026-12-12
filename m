Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD651606A325
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EFsp476N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LjTXg08C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A33CC81747;
	Sat, 12 Dec 2026 15:45:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r8iR1Fvq6Omr; Sat, 12 Dec 2026 15:45:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D99681203
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090306;
	b=XDUtvLIPDIIja7UqP7leQbLlH8u/n7NeCd25kTx0Bo1ZXVtM7Rp3SgJvRbODCnrx/cTI
	 /LCJMtkosTCAgxk6Xeb4eQuI2d6F2lFDdCJ+nztMsHdxxaHwa6+r/w9xgs7KFm/rhrwOq
	 zIAwg+v6OTVYPaC8N7OXa30chEn7EwJEuuE0ZgqdwBPwknyXShHP6DYp4t35zA5ws8nHg
	 gsOCpUvta0HPYRxUCUMvU5G6BsBN7szqTzboC61hyoieYN2v1cz/iwWtBIJXXvltwUfP9
	 mUsok2snBpsqlaTRjyEUXHBcYGTO16cSjSwBWAJv0w27y35butP6IkVObFfT/ZmwYWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Xp1/5EfZ1W7H3asK7Z2icLpmUZMqgPhWYjJ+nYRqRsY=;
	b=LmJS2DkrGUm0LO6f3ORB8pBEmt6m9XJnhWrq8bJiMu+THpq9oQhcwyRK+E7SPwzvtRMI
	 01lmbB1+H29J5cbZvy0aaZmtDwgm+9tT24W4oestLP/uA/0XOo/D7FcPcnRnw66eQ9JBz
	 1OAgmGQANcNUakkUo1AnWoQSrAfsSm5cyLUzHTUfbxyIAw4QnXJkCMuhG8p9JbmekrFQk
	 jDFvWxbDxE5UsQAhPxDD8k+8v3nw8ZySJRuhAhbd5Miba9IlrdiPW5WmCBEmOx3/XtHvf
	 hcjsN8djKefeNHI19O0/+2L5io3+iTRCscsz+H6KxOksBb/dneGCHRBcGev7cPN5UGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090306;
	bh=Xp1/5EfZ1W7H3asK7Z2icLpmUZMqgPhWYjJ+nYRqRsY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EFsp476NIyHRRkwCTWZz6K69rhyvqeaORWynhd4AiSWYBvPK2NrmlhtDesNFUTbv3
	 vNCbaOoFNJig0UL7MSMegLua+nYXGooub6BDWEske/04Jq/DhAHZ8Nm5RjUuLIBH7D
	 awJRTZ53wtEWERts3lk8TldRtUxMrrRJPSvtBGowLxkNJeM0a54b9R7sItr4GG6YjL
	 G6xYNKIvP+4AWT1VjjHdQMqYop0AXWx0iWXMJZOwP+TCHs71KIitA1QVql+Fp8OYrS
	 I6eW+EfqzTo9ZXXVqbR0Pj/9EaaiQwSr/M/js2LvvO9yGm3bx7oxSZ722wD+cCR/yT
	 /1WMq0eKtflHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D99681203;
	Sat, 12 Dec 2026 15:45:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A73D7750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A3C2E400D5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rUUqgV4CkC5J for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6C9FC400CE
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LjTXg08C
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6C9FC400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPHRxcPhciOfWcPHRxnDwD; Sat, 12 Dec 2026 16:45:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090301; bh=oCxssEHc00IeMP7zlG6O1wbLcPlHy7wx0p45KMaAn1Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=LjTXg08CKSxEizRuR14Ex6DsPjUIECN7udwE4U9RtswTrV9v74FJwlSiS9UVZCiYW
 qk7QBAteOfjBmp+eByfEe2aFaaElgwSSWZa2Y2aMy12X5xO9xYSEB+8p9HaxzT95V1
 mJgPqYWYDL0fO64iUjmhVxxb9XDkSfGtHVV/8Jm8zLJfsD77ysUaak+AGtOhu/ThFv
 mg8yi1JUaBRefZIbieULdouvmAkirIeJVS9l/yG+84pEM1hxoq2WOZCfmPB3ASxeg3
 SF3f76wofhMcqQ5SoDyup8gZ4YzNJC3Lam5By6PCib0K/AEWt8DvJkFUe48/HSQQgh
 QBtxObiHmcxCw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:45:00 +0100
Message-ID: <3d91ff5f95c9edcdf1c9e5270764ae74b3ef4a7d.1797090186.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMvfLsO+rk7Mp2pKMvSSr7/wLN7RdB0suVwuzwlYeo7KPk4F0VklaFCNVXQIlCMwYWMlvsLNHV/g+WZgYsHQKspfH1DVhN4K+Yv9RrKRL3u7L4Edlb34
 xVWXh/4rgwu6CXspk9ixjZdFeMb+S1kM9KSMaZG3Fy9F9AYVhz/AM2YGsI0x1Kq568RTJYfWlTIpLy6yxxEq810HWSKCIILCL/1YdMUqAQFyFtuws4yn2Z2r
Subject: [Buildroot] [PATCH 7/8] support/testing: add util-linux runtime test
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

On a kernel with loop block devices and the minix filesystem,
partition a disk image with sfdisk, attach it with losetup, check
the partitions with lsblk, create and enable a swap area, create,
mount, check and mount again read-only a minix filesystem, then
erase all signatures with wipefs and detach the loop device.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   2 +
 .../testing/tests/package/test_util_linux.py  | 123 ++++++++++++++++++
 .../test_util_linux/linux-util-linux.fragment |   2 +
 3 files changed, 127 insertions(+)
 create mode 100644 support/testing/tests/package/test_util_linux.py
 create mode 100644 support/testing/tests/package/test_util_linux/linux-util-linux.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 08403f7bc8..eb2bf6c6c5 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1399,6 +1399,8 @@ F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
+F:	support/testing/tests/package/test_util_linux.py
+F:	support/testing/tests/package/test_util_linux/
 F:	toolchain/
 
 N:	Graeme Smecher <gsmecher@threespeedlogic.com>
diff --git a/support/testing/tests/package/test_util_linux.py b/support/testing/tests/package/test_util_linux.py
new file mode 100644
index 0000000000..2339c314cd
--- /dev/null
+++ b/support/testing/tests/package/test_util_linux.py
@@ -0,0 +1,123 @@
+import os
+
+import infra.basetest
+
+
+class TestUtilLinux(infra.basetest.BRTest):
+    # A kernel with loop block devices and the minix filesystem is
+    # needed to partition, format and mount a disk image.
+    kernel_fragment = \
+        infra.filepath("tests/package/test_util_linux/linux-util-linux.fragment")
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
+        BR2_PACKAGE_UTIL_LINUX=y
+        BR2_PACKAGE_UTIL_LINUX_BINARIES=y
+        BR2_PACKAGE_UTIL_LINUX_LOSETUP=y
+        BR2_PACKAGE_UTIL_LINUX_MINIX=y
+        BR2_PACKAGE_UTIL_LINUX_MOUNT=y
+        BR2_PACKAGE_UTIL_LINUX_MOUNTPOINT=y
+        BR2_PACKAGE_UTIL_LINUX_WIPEFS=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        BR2_TARGET_ROOTFS_CPIO_GZIP=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio.gz")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57",
+                                    "-m", "256M", "-initrd", img])
+        self.emulator.login()
+
+        disk = "/tmp/disk.img"
+        mnt = "/tmp/mnt"
+
+        # The util-linux tools must be used, not the BusyBox applets.
+        for prog in ["losetup", "mount", "lsblk", "sfdisk"]:
+            output, exit_code = self.emulator.run(f"{prog} --version")
+            self.assertEqual(exit_code, 0)
+            self.assertIn("util-linux", output[0])
+
+        output, exit_code = self.emulator.run("uuidgen")
+        self.assertEqual(exit_code, 0)
+        self.assertRegex(output[0],
+                         r"^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
+
+        # Partition a disk image with a GPT: a Linux data partition
+        # and a swap partition.
+        self.assertRunOk(f"dd if=/dev/zero of={disk} bs=1M count=32")
+        self.assertRunOk(f"printf 'label: gpt\\n,16M,L\\n,,S\\n' | sfdisk {disk}")
+
+        output, exit_code = self.emulator.run(f"sfdisk --dump {disk}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("label: gpt", output)
+
+        # Attach it to a loop device, scanning its partitions.
+        output, exit_code = self.emulator.run(f"losetup --find --show --partscan {disk}")
+        self.assertEqual(exit_code, 0)
+        loop = output[0]
+        self.assertRegex(loop, r"^/dev/loop[0-9]+$")
+        part1 = f"{loop}p1"
+        part2 = f"{loop}p2"
+
+        name = os.path.basename(loop)
+        output, exit_code = self.emulator.run(f"lsblk --list --noheadings --output NAME {loop}")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, [name, f"{name}p1", f"{name}p2"])
+
+        # Create a swap area, then check its label with blkid and
+        # enable it.
+        self.assertRunOk(f"mkswap --label brswap {part2}")
+        output, exit_code = self.emulator.run(f"blkid --match-tag TYPE --match-tag LABEL --output value {part2}")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(sorted(output), ["brswap", "swap"])
+        self.assertRunOk(f"swapon {part2}")
+        output, exit_code = self.emulator.run("swapon --show=NAME --noheadings")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, [part2])
+        self.assertRunOk(f"swapoff {part2}")
+
+        # Create, mount and check a minix filesystem.
+        self.assertRunOk(f"mkfs.minix {part1}")
+        output, exit_code = self.emulator.run(f"blkid --match-tag TYPE --output value {part1}")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["minix"])
+        self.assertRunOk(f"mkdir -p {mnt}")
+        self.assertRunNotOk(f"mountpoint -q {mnt}")
+        self.assertRunOk(f"mount {part1} {mnt}")
+        self.assertRunOk(f"mountpoint -q {mnt}")
+        output, exit_code = self.emulator.run(f"findmnt --noheadings --output FSTYPE {mnt}")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["minix"])
+        self.assertRunOk(f"echo util-linux-ok > {mnt}/file.txt")
+        self.assertRunOk(f"umount {mnt}")
+        self.assertRunOk(f"fsck.minix -f {part1}")
+
+        # Mount it again, read-only, and read the file back.
+        self.assertRunOk(f"mount -o ro {part1} {mnt}")
+        output, exit_code = self.emulator.run(f"cat {mnt}/file.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["util-linux-ok"])
+        self.assertRunOk(f"umount {mnt}")
+
+        # Erase all signatures from the image and detach it.
+        self.assertRunOk(f"wipefs --all {part1} {part2} {loop}")
+        output, exit_code = self.emulator.run(f"blkid {part1}")
+        self.assertNotEqual(exit_code, 0)
+        self.assertRunOk(f"losetup --detach {loop}")
+        output, exit_code = self.emulator.run("losetup --list --noheadings")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, [])
diff --git a/support/testing/tests/package/test_util_linux/linux-util-linux.fragment b/support/testing/tests/package/test_util_linux/linux-util-linux.fragment
new file mode 100644
index 0000000000..11835b185d
--- /dev/null
+++ b/support/testing/tests/package/test_util_linux/linux-util-linux.fragment
@@ -0,0 +1,2 @@
+CONFIG_BLK_DEV_LOOP=y
+CONFIG_MINIX_FS=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
