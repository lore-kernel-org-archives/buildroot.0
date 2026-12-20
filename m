Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924EF606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 12:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kye4YZTq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 649BC60639;
	Sun, 20 Dec 2026 12:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWwh9Lbf9w6R; Sun, 20 Dec 2026 12:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A54760629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797768815;
	b=EnGPBIWLSE+dR/aGgc5rLs/UcJYRnLO4ZdL5jjpQLrYqhULmGHk2T5KDE6Bj92noFXWF
	 cAMq6Lxe6Y1Mu/JXuOpIcksN6aCrKJmfjb2XoKf94V4SOkagtIflT6hFVZvSULwqPI+Nu
	 rNmKyDHIUV/5H/W1Z5wf8lTg3S54oyPeH83hL8olizTYjs/5BT1Sda/TSyDEM+eFbbirZ
	 xJ+t5WdkNfp6AQfcrETDgITzRAStU/TPQlOzPjpY69S9FUpmkfV0Cl6w91Fnbs3X/ibP1
	 NukL9HYALFpqveV2nNgPBo787Kual4YFGX1Zd+YYz++5zp7YWy/z4YXq0viF4ooaeMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797768815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jYTmyIFjiZJxSYcOoYLQ+ibOQ+M8IBgLvtSryQ1ROqA=;
	b=Ly8pZVmmjVUygk0M6SAtp/bgz/lcI6/nISuXzsVLals/dmg8Xt8GvyaIxhPM+A/xHeZJ
	 Bn1AKZBaQI3m9JTsVDMcb/MOiHQFsWMaIbVks3MUuVu1yhntaUQ66V5ErMtd3S+O7q07v
	 P40wwkLfRsPIQc+f3XK38lS6zgzs70zvTFbv5sh+RPQwF/2DQeyEEbeo7NLLZjIVf2Hpu
	 ChYYbSDbmb+v7NbXWkXNihxjLFvUeCDdSFiVqeDm2Yx6PnGMozr6ynp3+5DbT0RhJUkkS
	 We5s7wKbEPy7/ZVGTIBnRdR7aMO1ingPKgvvzDWt4ExvfDtpYFIywrt+D2Rr92pfxQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797768815;
	bh=jYTmyIFjiZJxSYcOoYLQ+ibOQ+M8IBgLvtSryQ1ROqA=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Kye4YZTqMZyg2AS5nFHYpl5xZWazjAI1EM7c+k4WbMbrlUAQ1AitexLyMf7ka6kyA
	 EQTVKINEnkvGj7uBeRMEWr/cX5aMGu6xetPRRB+IZJ5l5RX35cL61D0q2DnfrPxZ0D
	 Uw9kajpgX0kbOFIn1LBF2DM18Ra9fwNqii4vmzTGJqziRjc6cSQ64XV8spK0Aezrl7
	 gFp/mmNOMoSNbc3yP3yP1cWd5CJemtsCTuAWi2VQoTrSVA1hF26NmQF0JvtEms5AfI
	 Iu0FdYygxLpVvN2qBBx0I+x85KY6yh62U+Hn5VPLds2+x27Vv+t4/CNzATjSivmECk
	 RTs0B4mBHQI6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A54760629;
	Sun, 20 Dec 2026 12:13:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8644725C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 12:13:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 781A78087B
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 12:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V1GevFXSiRJn for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 12:13:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE9D680564
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE9D680564
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 12:13:30 +0000 (UTC)
Received: from home.juju.sh (unknown
 [IPv6:2a01:e0a:1065:2100:52d9:65fe:2df3:c492])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id B8D9B5FFAF;
 Sun, 20 Dec 2026 13:13:26 +0100 (CET)
To: buildroot@buildroot.org
Cc: Julien Olivain <ju.o@free.fr>
Date: Sun, 20 Dec 2026 13:13:18 +0100
Message-ID: <20261220121318.348063-1-ju.o@free.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] support/testing: minisign: new runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Julien Olivain <ju.o@free.fr>
---
Patch tested in:
https://gitlab.com/jolivain/buildroot/-/jobs/19158064977
---
 DEVELOPERS                                    |  1 +
 .../testing/tests/package/test_minisign.py    | 59 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 support/testing/tests/package/test_minisign.py

diff --git a/DEVELOPERS b/DEVELOPERS
index ef390db767..ee963b0f54 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2031,6 +2031,7 @@ F:	support/testing/tests/package/test_mdadm.py
 F:	support/testing/tests/package/test_mdadm/
 F:	support/testing/tests/package/test_micropython.py
 F:	support/testing/tests/package/test_micropython/
+F:	support/testing/tests/package/test_minisign.py
 F:	support/testing/tests/package/test_mosquitto.py
 F:	support/testing/tests/package/test_mtools.py
 F:	support/testing/tests/package/test_mtr.py
diff --git a/support/testing/tests/package/test_minisign.py b/support/testing/tests/package/test_minisign.py
new file mode 100644
index 0000000000..b75636152e
--- /dev/null
+++ b/support/testing/tests/package/test_minisign.py
@@ -0,0 +1,59 @@
+import os
+
+import infra.basetest
+
+
+class TestMinisign(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_MINISIGN=y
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
+        # Check the program can execute.
+        self.assertRunOk("minisign -v")
+
+        # We generate a test file to sign.
+        fname = "file.txt"
+        cmd = f"echo 'Hello Buildroot!' > {fname}"
+        self.assertRunOk(cmd)
+
+        # We generate an unencrypted key pair for the test.
+        self.assertRunOk("minisign -G -W")
+
+        # We sign our file with comments.
+        trusted_comment = "A trusted comment."
+        untrusted_comment = "An untrusted comment."
+        cmd = [
+            "minisign", "-S",
+            f"-m '{fname}'",
+            f"-t '{trusted_comment}'",
+            f"-c '{untrusted_comment}'"
+        ]
+        self.assertRunOk(" ".join(cmd))
+
+        # We check our comments are included in the signature file.
+        out, ret = self.emulator.run(f"cat {fname}.minisig2")
+        self.assertEqual(ret, 0)
+        out_str = "\n".join(out)
+        self.assertIn(trusted_comment, out_str)
+        self.assertIn(untrusted_comment, out_str)
+
+        # We verify the file signature.
+        sig_chk_cmd = f"minisign -V -m {fname} -p minisign2.pub"
+        self.assertRunOk(sig_chk_cmd)
+
+        # We introduce some change in the original file.
+        cmd = f"echo 'Some change.' >> {fname}"
+        self.assertRunOk(cmd)
+
+        # We verify the file signature again. We now expect a failure.
+        self.assertRunNotOk(sig_chk_cmd)
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
