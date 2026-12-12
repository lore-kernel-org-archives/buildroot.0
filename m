Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7AC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=owR2HOXU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OxLf0F6O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FBDC40CEA;
	Sat, 12 Dec 2026 18:49:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOMgGicO3sst; Sat, 12 Dec 2026 18:49:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9862240CFB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101390;
	b=iM258wGbxoSIWd4P3pZhfYvKfyaf2eG+89QOgba9uhv2ukL30axdXmL2jQ4qdALrt8HA
	 +KwvssAKZoCAnvXmaAmv+NiW66pvnSBRgjNwjClZxEEqDLFmOfWhnJsja5uIzxurYEws1
	 uQmtows7kdc2lRwgaen0axfHAMPXFo+GxWcCwonvKajNjtZf1OY2F1QV7MMbQKWMuJQfE
	 zH0UOs9VU3+urlTGlewUwlhhBGIeMREDmvCkV5xX8ILjs7qNZdsOkJbNrZc0XOClEH25G
	 jrOrsIhY3MpP2tjRiySn31vQmr63IzIHohsHZWV1kZh7aodN+6gaNF+rLj2B4jwS2LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YEMNV2gnC6hdeLDmTdzwYHUALVEVzZ0KNP6DEcFzzzY=;
	b=tfIfRMcfKchYiD+NkDFE+TRBPZeIVx14/AEnoO480xlGkY7NgzVmDRyPQPdbwYIhVi2B
	 UqtXT9pg38SAHbRq8tLmMAD5opQ0JaUxpl45Ic8i4EVMTRtsjgs6GbhXzn7FLATMw//iZ
	 dqvQ/4RKfWsBHI2nqlF7awJpuSE2NzXjGhqMkQItk/6IV5CFjnUcuBvjs8lRIugkyLdFX
	 05KwQQvbsLPXfsu4zUTkwxDD4G2oMpwfBm6yPsUDPDNW2WP2pL+DahkLlQHdS5d4Y7IOW
	 4RMiF9tdd9+6TEGNr1tx5w3P8vOx9xNDOBdZD2nu08o+TirsG/0g2P+7KyKz9lsefBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101390;
	bh=YEMNV2gnC6hdeLDmTdzwYHUALVEVzZ0KNP6DEcFzzzY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=owR2HOXU7nQYtVfqbfbspLuQq2/k+IAQr3coBOsHC7gBvMfU+UGiXT+U+A5PZUOFO
	 9NtlSnw3NbTuhpTG6N9PCfAlyUmAs51e8c7Z1elx/9XSw/TZDw7JeQiQosW72Y25SD
	 A+uujfzM/uboAPSrmROAnIwgqa+zbHHtAOsAOCwOpd00JTZILSz4GgZiojDEzNTP+G
	 Ai+4sk4dcodLJ8vloy2wifalL48ML4ta7F5PBFxpx+wQpgJat+d1itQ5svCDC3pyOX
	 CAG0K5rBSnmIVNia7XMVZczt487PYoTHhZXYId5Jf0PlNajSMPBKJCiO8BQPQSucvV
	 9M1Y4OpzaIPZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9862240CFB;
	Sat, 12 Dec 2026 18:49:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F76825E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 72BEA60675
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NrsFgRkm3BvO for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA9CC606A3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OxLf0F6O
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA9CC606A3
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:41 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSA6xq0haPJBKcSA7xcLxj; Sat, 12 Dec 2026 19:49:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101379; bh=j+eYK7bJ88MSkooQs3ipSfYW8NDeCOfQ/mjBA0SeLos=;
 h=From:To:Subject:Date:MIME-Version;
 b=OxLf0F6OnblKNeYHUUhntUc2LTTAVjJUkG4O5P/Vk7HJN0fmzmr4GE4AE7S1Jx0Zf
 vwrJmu7RvMMqvxndsKYbtD34Z8mKM7SVGe9SBPczch33YScBs+dMf72mRz+tPydkrN
 fa2SCZJwX+zWUMSa+bCFz0HTs+CVPKtrLhu/J7HwmTIrRS2H+Aghnc68o1uAOV7pRn
 RKn4K5/ET0dTPhKmMkjVZUV8oT4ZDyNIc88ikXnNtiBhOCD39p3bVoXN+d5BW1vxez
 eSdu7m/tT17EZOD+oqPnnW+8fWT5wAy3rrP1yFbqWvSLAKsA4vszpUFkNmnUe7d+rh
 qaD6/vMnJavBg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:37 +0100
Message-ID: <188f10eaefe6fdec03428c7b34afed8599d43377.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGX1pvqM+I9mLIURi6wJQpI20cfJ0HqPO314GBdvCXW1UbNNpTiF7/eiic4hxAgcLSX/Dje3AEXlZySNNgjgBZu2R5qlSKmrK4y9bY9slUzIX2ki2Ceh
 JKrHnAls47/OjdjknHmTD04Uyu01XqWBxTy1IuGISz5E0REIXCbsH2DcvV7pS9g0D+zy/4sgstCx353zZSY4aMJLLGKGMiZ5hOf9xgZEL70z5enmUBI0nFEk
Subject: [Buildroot] [PATCH 08/12] support/testing: add putty runtime test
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

Test PuTTY against a Dropbear SSH server running on the target, with
gesftpserver as SFTP server: generate a client key with puttygen,
authorize it, run a remote command with plink, copy files to and from
the server with pscp, list a directory with psftp, and check that a
wrong host key is refused.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                  |  1 +
 support/testing/tests/package/test_putty.py | 74 +++++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 support/testing/tests/package/test_putty.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 3310be987c..c52d3e8f33 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1407,6 +1407,7 @@ F:	support/testing/tests/package/test_minicom/
 F:	support/testing/tests/package/test_mmc_utils.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
+F:	support/testing/tests/package/test_putty.py
 F:	support/testing/tests/package/test_python_libconf.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
diff --git a/support/testing/tests/package/test_putty.py b/support/testing/tests/package/test_putty.py
new file mode 100644
index 0000000000..54d1bf6e0c
--- /dev/null
+++ b/support/testing/tests/package/test_putty.py
@@ -0,0 +1,74 @@
+import os
+
+import infra.basetest
+
+
+class TestPutty(infra.basetest.BRTest):
+    # PuTTY is tested against a Dropbear SSH server running on the
+    # target itself. pscp and psftp use the SFTP protocol, provided by
+    # gesftpserver, that Dropbear runs as /usr/libexec/sftp-server.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_DROPBEAR=y
+        BR2_PACKAGE_GESFTPSERVER=y
+        BR2_PACKAGE_PUTTY=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        key = "/root/id_ed25519.ppk"
+        hostkey = "/tmp/hostkey"
+        port = 2222
+
+        for prog in ["plink", "pscp", "psftp", "puttygen"]:
+            self.assertRunOk(f"{prog} -V")
+
+        # Generate a client key without passphrase, and authorize its
+        # public key for root.
+        self.assertRunOk(f"puttygen -q -t ed25519 --new-passphrase /dev/null -o {key}", timeout=30)
+        self.assertRunOk("mkdir -p -m 700 /root/.ssh")
+        self.assertRunOk(f"puttygen {key} -O public-openssh -o /root/.ssh/authorized_keys")
+        self.assertRunOk("grep -q '^ssh-ed25519 ' /root/.ssh/authorized_keys")
+        output, exit_code = self.emulator.run(f"puttygen {key} -l")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("ssh-ed25519 255 SHA256:", output[0])
+
+        # Start a dedicated server with a single, known host key, so
+        # that its fingerprint can be given to the PuTTY tools.
+        self.assertRunOk(f"dropbearkey -t ed25519 -f {hostkey}", timeout=30)
+        output, exit_code = self.emulator.run(f"dropbearkey -y -f {hostkey} | sed -n 's/^Fingerprint: //p'")
+        self.assertEqual(exit_code, 0)
+        fingerprint = output[0].split()[-1]
+        self.assertTrue(fingerprint.startswith("SHA256:"))
+        self.assertRunOk(f"dropbear -r {hostkey} -p {port}")
+
+        opts = f"-batch -P {port} -i {key} -hostkey {fingerprint}"
+
+        # Run a remote command.
+        output, exit_code = self.emulator.run(f"plink -ssh {opts} root@127.0.0.1 'echo plink-ok'", timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output[-1], "plink-ok")
+
+        # Copy a file to the server and back.
+        self.assertRunOk("echo pscp-ok > /tmp/src.txt")
+        self.assertRunOk(f"pscp -q {opts} /tmp/src.txt root@127.0.0.1:/tmp/dst.txt", timeout=60)
+        self.assertRunOk("cmp /tmp/src.txt /tmp/dst.txt")
+        self.assertRunOk(f"pscp -q {opts} root@127.0.0.1:/tmp/dst.txt /tmp/back.txt", timeout=60)
+        self.assertRunOk("cmp /tmp/src.txt /tmp/back.txt")
+
+        # List a directory with psftp.
+        self.assertRunOk("printf 'cd /tmp\\nls\\nquit\\n' > /tmp/psftp.cmd")
+        output, exit_code = self.emulator.run(f"psftp {opts} -b /tmp/psftp.cmd root@127.0.0.1", timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("dst.txt", "\n".join(output))
+
+        # A wrong host key must be refused in batch mode.
+        bad = "SHA256:" + "A" * 43
+        self.assertRunNotOk(f"plink -ssh -batch -P {port} -i {key} -hostkey {bad} root@127.0.0.1 true", timeout=60)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
