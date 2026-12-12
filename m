Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5800B606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sXYdRoQu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WCRbSni8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C8B340B1B;
	Sat, 12 Dec 2026 18:49:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZJynnrUGEBR; Sat, 12 Dec 2026 18:49:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 957D840CC8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101357;
	b=dtf5TsipRnISHvaPBuHra6ZnoEMaVSTx9NRq964lRhcJTywUVm+9TBJk1uV/ig0AphpD
	 eWJSh0PG3zuXJcMdt/AHqGsUG6CPLVUNLzNFHs+VE08+zWb2mgfe3zBTZdiFnHWvWQNR+
	 XTQTTC3VQ+DYvoPAb88+wsvM3a2c4zZN/kNfGLggC/NKJXaOmWTlJ+FlCvl9z5R+jYA8H
	 56NDNSTCRLe7pn5YWM+Y4GYHxyxK2Nu45/cupVGlszk+ltqy5DFTpG26qRZ2G/oUOY1Nf
	 LsFaBlfXse3CxavysmTMQL90YFSXd5nrVX4O16+d+zTW9hT2EQ1dMqCuoXWbVZFb1VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XFpbW/AIu0JwDEw/4LBIC46UsmYCRN8org0vfKvCIUo=;
	b=jQVY+bLx73Z5vhR9mp56/7LFin0BIH1BXvmh7Dp1bCMnVJ5niEUpEErULNthkgb0WjdW
	 Emjkz+m4u2bK9ApaVa8dQO51g1wiWeOo+AQ5n6tA94csWcRka24LXj15htSDr3Fq4x5wX
	 eUcEy8Mt0XyRw/elpwB2Ueue8/BUmfR0e9U4EMYDchu+Sv67pKLPTTrER2c4JdrH7nkMR
	 g4RbtWjJZOakEiYxZF5irx7vc8TbVyeqEelhnnJe7iZLETNLMq4SdNSZ2z4qhEwAhRB69
	 E5r9Mc9aq9tdu+HI1fMIWv/RjTehrJrYfaeuWux3jNhjvv+qnmcxgo7PhBy+Y/lmW8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101357;
	bh=XFpbW/AIu0JwDEw/4LBIC46UsmYCRN8org0vfKvCIUo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sXYdRoQuYVQUcec+esh++HeR/uhpD6/SQeullWZ2Zd3aGs96LBgNMm65yLKBvZLbW
	 VIm7U0XkBmCkkKU8b9UuNIgVaH9vqDpU2GB/qw5v78Q9njhPMdtOruTk+KNinFb3iT
	 rtiuosF04Zq89QT3dRObYEmOrolhbawr0MTChwJFFGZAm9ilJQ6Ff6l2wwXV33tvpk
	 EKosQc3GcXe9WjEPGWM7A5JE7ccjvgcPOZQ/R7TfiOpTyVwgkmMjvHW7jbNDnp2Exd
	 cPnVbUeJQYpajI/lqdNeXLhEh28EqcQ6zvqK6cJGMvKV63fj8KwSXi7DhDFBU9+CRY
	 yLWsUgHfM673w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 957D840CC8;
	Sat, 12 Dec 2026 18:49:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FC402DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 716164004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wc9aleKJKYqA for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7B4B84008B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=WCRbSni8
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7B4B84008B
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:09 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cS9axeZroiOfWcS9bxoV8B; Sat, 12 Dec 2026 19:49:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101347; bh=hV3kKSCkW/T1LM4ZqwB/WHLJKxGzJBJRMvs9WBTLe2E=;
 h=From:To:Subject:Date:MIME-Version;
 b=WCRbSni8pOvVscGdpt27TOw8IjgX8G1UAjqQSQ4Br7tshIMnMp1euXeX+8YABPJJk
 cneH+jQgAK7dIZafzFfDe16FDFPHewLw3p63Iu5U3S/I0xsIkfvLHjXBNEi/JTjN9z
 ptsA8LQx9aMcMFyupjUyt1bgCvogzVyemOISPeju7xpCAr2oMGdtR1D6DHdCaieiTs
 YncwpA9Vvb+3gHzDZ9hzuJ64YK42UCuGkWLkhowelNjjHcCEGkAwMDHhqZhB36//4f
 F8STyRCpZVDJ11uMM8oCqJeAwqTt9HdVXfe3W3ZfhboursEyxMTgwhyGuI63XKdYCx
 xa6HoLpkORMoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:06 +0100
Message-ID: <610e62ca6e09eada3fc346a2ea60e424b7e0c889.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHh/OqLjpSXKg9I48vZqluz0h4PkVfL+RdOUC/8oVHxK7Dw0P10ofOgUxv9oxWDG19ai67LMObQEEAvhDzFOsVM52CHql7IdQqR9fjIYbj0sbeylSHXP
 W4rutim9JnHual2ZMQ0yzgJwAezPcvbJhS0pZN5fvZ2gbdFRL70Hdpa6CP31kOTsFjAfgEBiPLniEdipJGfFxeQYJU23mHuu8Mp9v1VXkNU4CoeV3grB3MN+
Subject: [Buildroot] [PATCH 04/12] support/testing: add libfuse3 runtime test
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

Test libfuse3 through fuse-overlayfs, a FUSE filesystem using it, on
the qemu aarch64-virt kernel that enables FUSE: check that
fusermount3 is setuid root, mount an overlay of two directories,
check reading, writing, copy-up and deletion through it, and unmount
it with fusermount3.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 .../testing/tests/package/test_libfuse3.py    | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 support/testing/tests/package/test_libfuse3.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 9f6efa768b..9492ad0ed7 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1397,6 +1397,7 @@ F:	support/testing/tests/package/test_bind/
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_erlang_jiffy.py
+F:	support/testing/tests/package/test_libfuse3.py
 F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
diff --git a/support/testing/tests/package/test_libfuse3.py b/support/testing/tests/package/test_libfuse3.py
new file mode 100644
index 0000000000..059a131635
--- /dev/null
+++ b/support/testing/tests/package/test_libfuse3.py
@@ -0,0 +1,89 @@
+import os
+
+import infra.basetest
+
+
+class TestLibFuse3(infra.basetest.BRTest):
+    # libfuse3 is tested through fuse-overlayfs, a FUSE filesystem
+    # using it. The kernel configuration of the qemu aarch64-virt
+    # board enables FUSE.
+    config = \
+        """
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.2"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_PACKAGE_FUSE_OVERLAYFS=y
+        BR2_PACKAGE_LIBFUSE3=y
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
+        d = "/tmp/ovl"
+        merged = f"{d}/merged"
+
+        output, exit_code = self.emulator.run("fusermount3 -V")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("fusermount3 version", output[0])
+
+        # fusermount3 is installed setuid root, with the FUSE device.
+        output, exit_code = self.emulator.run("ls -l /usr/bin/fusermount3")
+        self.assertEqual(exit_code, 0)
+        self.assertRegex(output[0], r"^-rwsr-xr-x\s+\d+\s+root\s")
+        self.assertRunOk("[ -c /dev/fuse ]")
+
+        # Mount an overlay of a lower and an upper directory.
+        self.assertRunOk(f"mkdir -p {d}/lower {d}/upper {d}/work {merged}")
+        self.assertRunOk(f"echo lower-content > {d}/lower/file.txt")
+        self.assertRunOk(f"echo to-delete > {d}/lower/gone.txt")
+        cmd = f"fuse-overlayfs -o lowerdir={d}/lower,upperdir={d}/upper,workdir={d}/work {merged}"
+        self.assertRunOk(cmd)
+        output, exit_code = self.emulator.run(f"grep ' {merged} ' /proc/mounts")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("fuse", output[0])
+
+        # Read through the filesystem.
+        output, exit_code = self.emulator.run(f"cat {merged}/file.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["lower-content"])
+
+        # New files go to the upper directory.
+        self.assertRunOk(f"echo new-content > {merged}/new.txt")
+        output, exit_code = self.emulator.run(f"cat {d}/upper/new.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["new-content"])
+
+        # Modified files are copied up, the lower one is unchanged.
+        self.assertRunOk(f"echo modified > {merged}/file.txt")
+        output, exit_code = self.emulator.run(f"cat {merged}/file.txt {d}/upper/file.txt {d}/lower/file.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["modified", "modified", "lower-content"])
+
+        # Deleted files disappear from the merged view only.
+        self.assertRunOk(f"rm {merged}/gone.txt")
+        self.assertRunNotOk(f"[ -e {merged}/gone.txt ]")
+        self.assertRunOk(f"[ -e {d}/lower/gone.txt ]")
+        output, exit_code = self.emulator.run(f"ls {merged} | sort")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(sorted(" ".join(output).split()), ["file.txt", "new.txt"])
+
+        # Unmount with fusermount3.
+        self.assertRunOk(f"fusermount3 -u {merged}")
+        self.assertRunNotOk(f"grep ' {merged} ' /proc/mounts")
+        self.assertRunOk(f"[ ! -e {merged}/new.txt ]")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
