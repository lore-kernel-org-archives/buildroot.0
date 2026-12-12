Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56508606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GTq43Fcx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YK6DFIcy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A2C581283;
	Sat, 12 Dec 2026 16:33:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C6mFvgYEv-xi; Sat, 12 Dec 2026 16:33:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31B9881261
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797093229;
	b=bFDSCsfZfIoIc7DIVkOxRi7/GA677ryQyHlrbZwiRVL+JxMe66Q9YVojRQ01u7guwjl5
	 5xpSjnGTKWCorUfWASW9gZhdjd6xJZuEfsGXWe75aW65MK61vPvefVRUvlr3bkjet7nk2
	 B8IilfOSMzAtlm4fkx4VCY3o7m93roHxOotppj+1qp+7i5guufJTZksZKGDjYvaIQF7iB
	 sDOm+QaD6TAeDBcmAqMwUwMvxnvGfwxWlNenW6CSs7XKtPmbGBK3OjHL3ve9KYZP/2ab8
	 EsoaJeBcQyFCmymZzx3If9B5LVZCfU+Q+TfQrgbE4uXH9I9FvuHFzgl62NdmxiKyE8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=i10JQk72h4vN2WqURkQ7EuvTg/bQdsf9PwohxQrCwxs=;
	b=B4bIhIqTJkO/wtGG1dhOKzS1CXQk1opw4FB+CvmhvBFSHocw94FSCbZDYe0EYKiQdU+8
	 3i3QWpZTHqvTOSr9jXK1HVaksY+f87Q2JsFB4kLgCNpdiGAj5agIUS7PqkqVhV7LlNmsK
	 UiKQ9RBu6iX3yJccu+RI1LchPqFMy4Sv7aDJgD4jNqOKG8X0RzpeUsk6+Ld2cxs6uvjKD
	 1AHBIFOWpnuNW3tbqwwG3JkRvUgAY5akNn9m6N248Ds+dlgfLOI5WjsuhMjb7H2a5XIOX
	 +GqWrsudtFjRLmSqKstjYJ9oPzG2UBsgDDo7lY9rrVkDXKa27S4MiIbGC7c1YqpmTdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797093229;
	bh=i10JQk72h4vN2WqURkQ7EuvTg/bQdsf9PwohxQrCwxs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GTq43FcxJygEJIzoLG0Ea2KQwKj9PN9sykWl2E0y/w9jsb/tOaebiRMv/zxmAQc9z
	 jxXsw0vBTgJkiBPkcGM5ZcVrWYhAMQ1CvR1D/fxHbDquV8aHl8zIRSdWybGt2fwvw5
	 fKlPopfPY+6CT0eU1ZAlnuNoKIVx+JzwtQW+dpEwy2EXkIznnVH06xOP/SHoJWW7Fu
	 zEfv8fmZfjkHjt0uPFT/sHC5WDzZC2VfwuMuI2NEUduY2Oe5XMf/BiwhmSkG+IZsov
	 MhfgzLkJ8MPNt+FjacGYHH5ozukWDVzNxk2+8H/kGDordedGncKXrbi/JiJrcZ28iW
	 3X3ogDlkx1xIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31B9881261;
	Sat, 12 Dec 2026 16:33:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 74F11778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5B56C6069F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5zqhO43JNv0e for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 414D06061E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=YK6DFIcy
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 414D06061E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:42 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cQ2Wxos7HPJBKcQ2Wxbxql; Sat, 12 Dec 2026 17:33:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797093220; bh=m/73YTBbeKhm1nrzK4wAsPeyws6P9o7gvFQCmJXGsp0=;
 h=From:To:Subject:Date:MIME-Version;
 b=YK6DFIcyQhOD3Bluzs+xmONkHtSLHOQTCN7YwBomUgDJCcexvOQMWngt7ByX47c4K
 na/4DEhSISh99KQ4Jk81wT0p+9S4eqppmGUsBQ+AL6rctdANG5HWAog7eHsWbjKJIz
 h9hpceyEH0/GZJsTMaj/4I1871L9GkzXLbdg128pz5F3FtsWwspOPNY0DDrutZnn0C
 bO0mOMEwc/GNDnJOR2rl20mtYoT0LrobKEgWjqzz0Rsczn3doWvVhuMtAnjiD2SA7j
 xyicWxP4gLN8RnhJBgTKenESLCMAHcqQIarYhfc3oRt5M9a2M/b4uDgVeg60midepI
 VL5E7Vh1Cky1A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 17:33:39 +0100
Message-ID: <5813d977099c46c2b453c7797c5ad7149ea0dfbc.1797091880.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
References: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFmtHpZuAujSVtTPJ0naROhXGSrBERabwKn5QRytllD69B4fsA70wqbvcuQQics+tV7UfEjqPYbuG64U7WDmKM2qG3xi9ilx6hJbGjDuKGOC5k87SiQP
 ZJwPHMD1X/WtAzcEbvRfTQcaWXE/eD6/Lk7KzJqnZnNovM+yRKuhOnvxeilTmY3pOrIKURGO7Id73n5+neHDy5P0HbsshagZaPR9pLvVXnoo0euXLZDFMgEE
Subject: [Buildroot] [PATCH 2/3] support/testing: add minicom runtime test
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

Check minicom, then run a script with runscript, the minicom script
interpreter, that sends a string to the "modem" on its standard
output and waits for the answer on its standard input: check that it
matches the answer, and that it times out without it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 support/testing/tests/package/test_minicom.py | 40 +++++++++++++++++++
 .../rootfs-overlay/root/test.runscript        | 12 ++++++
 3 files changed, 54 insertions(+)
 create mode 100644 support/testing/tests/package/test_minicom.py
 create mode 100644 support/testing/tests/package/test_minicom/rootfs-overlay/root/test.runscript

diff --git a/DEVELOPERS b/DEVELOPERS
index 686556309a..ed989afe5e 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1395,6 +1395,8 @@ F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_erlang_jiffy.py
 F:	support/testing/tests/package/test_libnss.py
+F:	support/testing/tests/package/test_minicom.py
+F:	support/testing/tests/package/test_minicom/
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_swugenerator.py
diff --git a/support/testing/tests/package/test_minicom.py b/support/testing/tests/package/test_minicom.py
new file mode 100644
index 0000000000..be8e868cd1
--- /dev/null
+++ b/support/testing/tests/package/test_minicom.py
@@ -0,0 +1,40 @@
+import os
+
+import infra.basetest
+
+
+class TestMinicom(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_MINICOM=y
+        BR2_ROOTFS_OVERLAY="{}"
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """.format(
+            infra.filepath("tests/package/test_minicom/rootfs-overlay"))
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        output, exit_code = self.emulator.run("minicom --version")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("minicom version", output[0])
+
+        # runscript, the minicom scripting language interpreter, talks
+        # to the "modem" on its standard input and output. Feed it the
+        # expected answer and check that the script matches it.
+        output, exit_code = self.emulator.run("echo pong | runscript /root/test.runscript 2>&1")
+        self.assertEqual(exit_code, 0)
+        text = "\n".join(output)
+        self.assertIn("runscript started", text)
+        self.assertIn("ping", text)
+        self.assertIn("got pong", text)
+
+        # Without the answer, the script must time out and fail.
+        output, exit_code = self.emulator.run("sleep 15 | runscript /root/test.runscript 2>&1", timeout=30)
+        self.assertEqual(exit_code, 1)
+        self.assertIn("no answer", "\n".join(output))
diff --git a/support/testing/tests/package/test_minicom/rootfs-overlay/root/test.runscript b/support/testing/tests/package/test_minicom/rootfs-overlay/root/test.runscript
new file mode 100644
index 0000000000..681b157d41
--- /dev/null
+++ b/support/testing/tests/package/test_minicom/rootfs-overlay/root/test.runscript
@@ -0,0 +1,12 @@
+print "runscript started"
+send "ping"
+expect {
+	"pong" goto matched
+	timeout 10 goto failed
+}
+failed:
+print "no answer"
+exit 1
+matched:
+print "got pong"
+exit 0
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
