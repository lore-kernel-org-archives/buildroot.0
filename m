Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EAD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JNqYXHlK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PPoq+p5p
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CC3560608;
	Sat, 12 Dec 2026 15:44:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k7I4pRZBE4KY; Sat, 12 Dec 2026 15:44:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 930F66066D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090281;
	b=IfFtKF9ccBmv6IfMUzOixsgckVjGgXh0cAdtjbEGqxWiN4TJngHsHatWK33FDoVkBtNv
	 JNElza7M6+3f9+/1proalYTkE/rtff2u5E35kh2ssuZ/hohVg+M48lNun+sNPfzBOPFrt
	 olZidHR0Y9FxNfSV7Llw2ewXYpOmm7mVUkRAaNCiNkdVqk1Y1kPO43Sb/EK+Dv2Tli0xl
	 DN832VdLR4gXFkSt2nxjHtxSupJJwZ6toFCIjZczeI+tow1C0sC+j/QW3PNnPVvaotHTU
	 KT19/FUYNeTADxCGhg64BcOP8giO9lfsFRN0w5kw9YMbKWXOzGrEs8CuOZX43SibuGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vtDdVn0JgpENzVkjowY+BDFDdxmcXWn5t+kKKqIWvs0=;
	b=DEV0ZekMsKqZLbQFiuH3z/9g/hRVLxs3prcJPg6EB0G+uY2157TVltDJFcM93T6l4/K7
	 nmlLaMMxE+TKrdcnd47HcelCqrTCDF52+TBJZOUjKWuEjhaaaRZrm6QdJnoynzztlGO6r
	 LpvmplTFds3jOsx3rhxFx2PXYmWk3Gu2PZMist7yp7bIGsiMwnTFe+7LK2r2GFflbN2os
	 e0voYERyfz90kXCFA2Upx0Nym9HtYxjrUKiumo3XYYy2lQSFwVU93iYIfRck4JAKzUxkD
	 3J4zk0kL+g99oledu/8ldHpaidpvnIVByoDgu9QKWpJeH0SN1vZR5uKDaPvnzHd+mhg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090281;
	bh=vtDdVn0JgpENzVkjowY+BDFDdxmcXWn5t+kKKqIWvs0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JNqYXHlK5AJrh7Q26TlAfMe8mDAD6/k5I96rtHSlV5zd/tqEeE6tR7dzGzJ+tnMsB
	 Bxyu34zbM5i0Ws1IVPgT8iqKFGlSzT4UCpVaCny7AdUi63PwNuYidTPKwQPoVhMoW3
	 5Biz6l6iYMRbaUfDfVp2q0JC1jr7jgBcDOvBzG0RgVNg2pS2uSPuo67MdwysEZlEBQ
	 mOVjIXeIqx5dBwBWw8xY+N2hJEC3kXMFNZdVE+CTjrj6FZnjYUZb15EKuYiSjJU8bM
	 DwdLWOIrF024HmlcU0ScKYrkgc+XlOpzMXon62m7Hm+53OGqQdSsQjUPwqwquX0Vvq
	 lucD7xgK0ORIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 930F66066D;
	Sat, 12 Dec 2026 15:44:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E9B05750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D0210811FE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JP0jH0gL11c6 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5545D811EA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PPoq+p5p
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5545D811EA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPH1xoWJ1PJBKcPH1xboxK; Sat, 12 Dec 2026 16:44:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090275; bh=d1ttNZM4D6ST8v34Qbj3W79RnYE+SreuyxCseWHGpdk=;
 h=From:To:Subject:Date:MIME-Version;
 b=PPoq+p5paIGvFl7etQGfnoYbrW0g5NB2Vy71xzsGGaFBLeB3bQS1OiYTqlSjl3FbA
 yKqwffPu1bdhqwvSIdD9gM8RGXZJ4mo8sWYb1DzbqmOQp2PY2nU1V8nO0YhP8sBLXe
 eHhVFm3Sm3yl6ouRPCRI0mqJxnpki9eM554XE6AK0TuS3aaR71JlgSwFnQSH/RoPqU
 acI8KbkaZOV82+RQ/QBAIjYrkjDI7unIFnJWfHzkzJ7MBYxsCdi1GhhugVfsg8FBUj
 VG5ChG+64sz60Zcul5BKnwa8v13GcpZvoF8lbOd+Y2kKtwZkBWJIYloO5B9Qn9rrlM
 9EB3Q9YynIrvQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:34 +0100
Message-ID: <125b4fcd2889a919640b48a4ff869ce2e35e1cfb.1797090185.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFJrhDv3FqdUXRophCgSeaHyPW5g9fwHapr8I7ndkyEwsWJ5qsJcskGVrmQ3OhfYxKVwxqm2KPqimRCv1ZuRmEh+s/Hk7BuCmK2gCZ+Gf/g+KlrTNHtt
 j3aEvYM8SdHKANl59ROAqKqCuE3LmQHB+BhAhDwYf8EXbb6K4cbkO5K/9Xxn95MbV1X7TFTiikiQm4GeMWE7w6dKeNCiD51ro5CdAmhf4R//7RSpHNfVcEbp
Subject: [Buildroot] [PATCH 3/8] support/testing: add at runtime test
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

Check that the init script starts atd, that jobs submitted with at
and batch run, and that a job queued in the future can be listed
with atq and removed with atrm.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                               |  1 +
 support/testing/tests/package/test_at.py | 54 ++++++++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 support/testing/tests/package/test_at.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 9f7ebb8496..83751efd8b 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1390,6 +1390,7 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_at.py b/support/testing/tests/package/test_at.py
new file mode 100644
index 0000000000..7d6fe1af47
--- /dev/null
+++ b/support/testing/tests/package/test_at.py
@@ -0,0 +1,54 @@
+import os
+
+import infra.basetest
+
+
+class TestAt(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_AT=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def wait_for_file(self, path):
+        # atd checks its queue every minute at most, but runs a job
+        # scheduled "now" immediately when at signals it. Allow some
+        # slack for slow emulation anyway.
+        cmd = f"for i in $(seq 60); do [ -f {path} ] && break; sleep 1; done"
+        self.assertRunOk(cmd, timeout=90)
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        # The init script must have started the daemon.
+        self.assertRunOk("pidof atd")
+
+        # Run a job right away and check its result.
+        self.assertRunOk("echo 'echo at-job-ok > /tmp/at.out' | at now")
+        self.wait_for_file("/tmp/at.out")
+        output, exit_code = self.emulator.run("cat /tmp/at.out")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["at-job-ok"])
+
+        # The same with batch, which runs when the load allows it.
+        self.assertRunOk("echo 'echo batch-job-ok > /tmp/batch.out' | batch")
+        self.wait_for_file("/tmp/batch.out")
+        output, exit_code = self.emulator.run("cat /tmp/batch.out")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["batch-job-ok"])
+
+        # Queue a job in the future, list it, then remove it.
+        self.assertRunOk("echo true | at now + 1 hour")
+        output, exit_code = self.emulator.run("atq | wc -l")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["1"])
+
+        self.assertRunOk("atrm $(atq | cut -f1)")
+        output, exit_code = self.emulator.run("atq | wc -l")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["0"])
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
