Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFD7606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I+EXP+BX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=e2BNoQOF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D87904067A;
	Sun, 13 Dec 2026 14:10:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C50YGLcNpi5m; Sun, 13 Dec 2026 14:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9CC04062F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797171056;
	b=paOkqVq/Uk/O1dQ1SkSsfJzVdMopUhXFJpuKCB3PU3WaOSwja7wgcofS1DUdEBUVfTfA
	 I21XlOTQGILBiCIMtkXLwkEPPR2SMfN/iZVXL7L8pyDgNpTcvNO4KW1ZeNkgkvnR91RmC
	 LtGoDp877o+Zsku6mIreQ0z2FgpBgbuvCeKFUNvuK3n+ONH0th1AB1/EQSu05boWKJp5u
	 JJXu5zMHNz9CvwIPsBgUNA2mTzDMpvnKUqEHv1562BFpZ9GcQ9SwRozahllBfC31rMhjP
	 RtXl3Ofk8gibe3mrw9k2eBiZHWiagSHBuNL5j+UPdcuPoT9nlVk5TriOAyCKGCU2mcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797171056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=guSy9dphoM5WKcTN3kWfFGVWna6sHEtOfS1fHQxz+O8=;
	b=ONnZgtaRcRvvr0KgIQbk41feM3V5sswpIugwxRatm7YY1WCwGIYjslB3+XSi3wdq+mc6
	 TXk7LgH6KrNS9OoYyW90vOoDVRwBBpofiyo81Cv1+2QUKSEFXaxULyRLjbweQQ+xQwUwy
	 +nTxtcJLwrMuTKuKS4VMwiznNfO+DrEwNLlXjxxrJj1VQ3uQm408rIt0RHn6fP3h8a5kl
	 VE4SSEt7eLXetTwD1o2YmwJl8FfvGfWjGfXPCdgDljjXSEdXF5k8+2YAvYouOz2FEYKRm
	 XRb6s7zukH5/mV3ZCQfXeaU6uoq02e9WuVer8NbIVldP/uQO1ytCeTlyWZNECC5hTbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797171055;
	bh=guSy9dphoM5WKcTN3kWfFGVWna6sHEtOfS1fHQxz+O8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I+EXP+BXSedEOnaKKf+b848XPOZRdgvw0UHhAaYduI0KDWTwO0S0J3/MoUHAb97aS
	 WaQrJ2YTpGw62ZFHKwVK+eoGd3920wS6R5Bt7C+xm4wNvSBFR/lPAHc/+uDYnB9VdK
	 3ztfVSdKTbcSqMQ/lIl9jokQ0ZrK2eRuGdno4772tglwldxq0toqFQK6WLgtB+mmKK
	 WToLNkJhtc6p9mkbooiFOssVZML6+gP+DcntZM76kmqBSAwvA9pEN+YbMW41Nb4Jem
	 nkNSZy6r2W8FO94MtUFe0kLl76M4TBVr3R2mVr4nXm9887hKX9Mff6r+fRNQ70qKqr
	 rAn5D3JulYqkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9CC04062F;
	Sun, 13 Dec 2026 14:10:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6870A8F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A1CB80DB8
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6rLp-iHJWcyr for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D219480DB3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=e2BNoQOF
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D219480DB3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id ckHnx7AbKtleFckHoxNIFj; Sun, 13 Dec 2026 15:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797171048; bh=G+OKi+nV86jDBFtd1EEcZSz3XOSI0BRmgHB0AIBzZ3I=;
 h=From:To:Subject:Date:MIME-Version;
 b=e2BNoQOFmoaeouaMXL01nu4/3pknYtcUfiVxd2KWDzH5wgkSmOmi7V9eyXV9CYr0a
 U489+ELBdiwTFy4/RbqOS4JpZd4hwakRkipVbADtsxrm9RL428/BuAYNp9b/4J8Py1
 ksdlqcDscFS9gZgHTzSENGPe969A0rKbBPrHqoO632yNDGyB9/0W9SmwbGFsRYsQdp
 YJKH6uV+O12kv5s/du1g/DZB8uBPbLL6tdswLnKnDtmE7iY0/Y5tDs1W5UczHV4iWl
 m/2lRYDRGyWD3Falt4thgKC6sRAXsAYMJABcJVG+oUyW9Ei3Qasb7pOYQhcuDglfjv
 BnCsEL1iN7IcQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 15:10:46 +0100
Message-ID: <7527b345cf5fe6ab587eaf175a3a2b7a16d1396a.1797161636.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEBEyw/2V6hP6R8P0cb56NzMTAfdF6RfoJFUvNKP10LVLA3dPzwspQKaH03vAkTiD3qbyOJhiI2UDqJp242htfjLiiRZaaLKOYyi7cE7+FmZbm5ClU61
 1sEZqQhkZ4nwpokQp9+33m1SqwS5IHoluE5ExoSctq0QOqXhq/rNqwtBrCmraLv97GQWj0KXGndIGJviN/3ojIgSjSewS93nx7cIeN5/8A8YqT01KnREKgwe
Subject: [Buildroot] [PATCH 3/4] support/testing: add rtla runtime test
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

Test rtla on the qemu aarch64-virt kernel, with the osnoise and
timerlat tracers enabled by the kernel configuration fixups of the
package: check that the tracers are available, measure the operating
system noise and the timer latency with rtla osnoise top and rtla
timerlat top, print a timer latency histogram through the timerlat
symlink, and check that rtla restores the current tracer on exit.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                 |  1 +
 support/testing/tests/package/test_rtla.py | 72 ++++++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 support/testing/tests/package/test_rtla.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 8b1006f111..b989062b54 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1413,6 +1413,7 @@ F:	support/testing/tests/package/test_putty.py
 F:	support/testing/tests/package/test_python_libconf.py
 F:	support/testing/tests/package/test_qt5.py
 F:	support/testing/tests/package/test_qt5/
+F:	support/testing/tests/package/test_rtla.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_rtla.py b/support/testing/tests/package/test_rtla.py
new file mode 100644
index 0000000000..18a4dc2154
--- /dev/null
+++ b/support/testing/tests/package/test_rtla.py
@@ -0,0 +1,72 @@
+import os
+
+import infra.basetest
+
+
+class TestRtla(infra.basetest.BRTest):
+    # The rtla package enables the osnoise and timerlat tracers in the
+    # kernel configuration.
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
+        BR2_PACKAGE_LINUX_TOOLS_RTLA=y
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
+        tracing = "/sys/kernel/tracing"
+        self.assertRunOk(f"grep -q ' {tracing} tracefs ' /proc/mounts || "
+                         f"mount -t tracefs nodev {tracing}")
+
+        # Check that the kernel provides the tracers used by rtla.
+        output, exit_code = self.emulator.run(f"cat {tracing}/available_tracers")
+        self.assertEqual(exit_code, 0)
+        tracers = " ".join(output).split()
+        self.assertIn("osnoise", tracers)
+        self.assertIn("timerlat", tracers)
+
+        # The osnoise and timerlat commands are symlinks to rtla.
+        self.assertRunOk("[ \"$(readlink /usr/bin/osnoise)\" = rtla ]")
+        self.assertRunOk("[ \"$(readlink /usr/bin/timerlat)\" = rtla ]")
+
+        # Measure the operating system noise and the timer latency
+        # for a few seconds, and print the summaries.
+        output, exit_code = self.emulator.run("rtla osnoise top -q -d 5",
+                                              timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("Operating System Noise", "\n".join(output))
+
+        output, exit_code = self.emulator.run("rtla timerlat top -q -d 5",
+                                              timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("Timer Latency", "\n".join(output))
+
+        # Same through the symlink, with histograms.
+        output, exit_code = self.emulator.run("timerlat hist -d 5",
+                                              timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertRegex("\n".join(output), r"(?m)^count:\s+\d+")
+
+        # rtla restores the tracing setup when it exits.
+        output, exit_code = self.emulator.run(f"cat {tracing}/current_tracer")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["nop"])
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
