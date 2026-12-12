Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC657606A325
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RKKH+EQG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=THWf3SU4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBFC660608;
	Sat, 12 Dec 2026 15:45:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jy0qgNjGR28; Sat, 12 Dec 2026 15:45:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9E49606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090308;
	b=MOlcEutO73CQX69dbO5LNAgBchjG3RnNCtCNLmgZi2s23ThhG1nG2qNo+NEA4dpFqX//
	 qyRO8ah+zW6GyCRX+MbmjNqwLVBV4RjBo8cjnw48/3JEg3ZAEHDSPtlIFGXnewQTFwYry
	 87fhFdmWE8buoZDnhIp3Gk2JU1/wF1+GAfeU/n6H3an6pVbmYhaKdkMsBl0lYfcSrY7bz
	 VIifYS+iJDh2sdS/FK09CjfIruyyGK7KRuKQw3suHaitzXEcP+hh/EqCnFK54/iaezSCR
	 CWeVoANfidlquzD8yd2cxpT30UuPUWkAdV7cn8Y/nl1yxnGNze9HZjn3lUzn2I9mnPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EZD4jE2MlwVC5SEjy/RPS/5BHB1+T79WlActY9eXLyM=;
	b=fnrdNm8/Dyk4c71UKKYwsTwkPLaz1W84Zry6bdJ5dR6rhvEOeeEUJlLPKadQwCOP2nGA
	 HLXaVbN8YxIRCZMwf7iu/wqIDzs1/r4jqmB9uslYOrrr8BpMfDcxf9PTXq2BnGTfJflbA
	 BpibjZ9hmDf6pXPwqjBLhkWf/BocFJn6AfQOz7BPlPGUvsc9HynZ1BcoWR/B3UPHnFeny
	 Ec937YCdHRp89FpSGD0BwwZcciiVlsD199/UNdph4UOQVurIWI8ZZLYb9I0zzxwb8M2//
	 ZDh3zi+ePdQAVsolrqk+JF1QdbnvwKl7MqcU9qPBSOJuJi1vt1+XG9k0eqoBRSq6U3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090307;
	bh=EZD4jE2MlwVC5SEjy/RPS/5BHB1+T79WlActY9eXLyM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RKKH+EQGYAGnXW6eqqWAOQ7PLSmhdt2OHGPR8L5YvB548ogHE/QRI5FcZA4yk27hu
	 KYG4gl/CecEDNxGZsCKHclMH/Ce1nVWmwUXsJwMgSjtubtK37PA/oxAhARadC6DsE0
	 zZ65xysDwsEbq+X1feZjtaPTl28kie6HqmK1BNpDPSpBs3re/a3zsP7gjbbeanoEZC
	 2T3OtEHpMS1lAcBvGulltpE9Bbps+COZSo9Ci04w5W4k5DcuQ/Eiw1OPAU+WoCewPO
	 E/XnRSspqvczNvKC+w7ClcXqpNasmPM2U7rKAvqt6VeFjcgSBIKgGbFCH6gG9QeU67
	 nkrjIUZ1HGsww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9E49606A3;
	Sat, 12 Dec 2026 15:45:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AEEA8778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 957788122C
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aexwjG3J9ZZD for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8651581203
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=THWf3SU4
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8651581203
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPHRxcPhciOfWcPHRxnDwF; Sat, 12 Dec 2026 16:45:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090301; bh=13SeHX6YByQLxeZfWgo7jwwCika3oLVVkc0NZp6XZoQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=THWf3SU4X+23BXvY2JbAElTxq5kDHfUFKrL3dl3uequ7aa8Inku4lZ8mp0fpFmyyj
 oq8DG9S5msbyuK585oijdj8HcaZ92mKYztxbKmXQg0KBx+WiUDtyYYNME+1wYQqiXR
 MEmM7VEID0ilVNgL/ZHn/oi2yqRIM3NQGz9xHytkIXMhyUei4FD7v4N3RkM+BeEJIi
 X/HDq4okrDL6cP92sAX7hZVCCFiCEmvUEG8Ka23A7U4a7rErQXSCjOI2vv7i1biqtd
 ng6Sj7GEQhUn9ekZmVAhraP7hMdvn6LbGMNr5BaTcBCL8P4czdi0I+5YN9XIe5WfhF
 /B+9GfpiRIGzQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:45:01 +0100
Message-ID: <f2ca4ade6d8b3e5a5cb79eadbc7f2a6f1f2ebc9b.1797090186.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMvfLsO+rk7Mp2pKMvSSr7/wLN7RdB0suVwuzwlYeo7KPk4F0VklaFCNVXQIlCMwYWMlvsLNHV/g+WZgYsHQKspfH1DVhN4K+Yv9RrKRL3u7L4Edlb34
 xVWXh/4rgwu6CXspk9ixjZdFeMb+S1kM9KSMaZG3Fy9F9AYVhz/AM2YGsI0x1Kq568RTJYfWlTIpLy6yxxEq810HWSKCIILCL/1YdMUqAQFyFtuws4yn2Z2r
Subject: [Buildroot] [PATCH 8/8] support/testing: add vim runtime test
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

Check vim and the vi symlink, edit a file non-interactively in silent
Ex mode, evaluate Vim script, and check filetype detection and
syntax highlighting provided by the runtime files.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                |  1 +
 support/testing/tests/package/test_vim.py | 58 +++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 support/testing/tests/package/test_vim.py

diff --git a/DEVELOPERS b/DEVELOPERS
index eb2bf6c6c5..9108b12b5a 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1401,6 +1401,7 @@ F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
 F:	support/testing/tests/package/test_util_linux.py
 F:	support/testing/tests/package/test_util_linux/
+F:	support/testing/tests/package/test_vim.py
 F:	toolchain/
 
 N:	Graeme Smecher <gsmecher@threespeedlogic.com>
diff --git a/support/testing/tests/package/test_vim.py b/support/testing/tests/package/test_vim.py
new file mode 100644
index 0000000000..05364e0c58
--- /dev/null
+++ b/support/testing/tests/package/test_vim.py
@@ -0,0 +1,58 @@
+import os
+
+import infra.basetest
+
+
+class TestVim(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_BUSYBOX_SHOW_OTHERS=y
+        BR2_PACKAGE_VIM=y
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
+        output, exit_code = self.emulator.run("vim --version")
+        self.assertEqual(exit_code, 0)
+        self.assertTrue(output[0].startswith("VIM - Vi IMproved"))
+
+        # vi is a symlink to vim.
+        output, exit_code = self.emulator.run("vi --version")
+        self.assertEqual(exit_code, 0)
+        self.assertTrue(output[0].startswith("VIM - Vi IMproved"))
+
+        # Edit a file non-interactively in silent Ex mode: a
+        # substitution, then a normal mode command deleting the
+        # first line.
+        self.assertRunOk("printf 'one foo\\ntwo foo\\nthree foo\\n' > /tmp/file.txt")
+        cmd = "vim -Nes -u NONE -c '%s/foo/bar/g' -c 'normal! ggdd' -c 'wq' /tmp/file.txt"
+        self.assertRunOk(cmd)
+        output, exit_code = self.emulator.run("cat /tmp/file.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["two bar", "three bar"])
+
+        # Vim script evaluation.
+        cmd = "vim -Nes -u NONE -c 'call writefile([string(6 * 7)], \"/tmp/eval.txt\")' -c 'qa!'"
+        self.assertRunOk(cmd)
+        output, exit_code = self.emulator.run("cat /tmp/eval.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["42"])
+
+        # The runtime files (installed by default) provide filetype
+        # detection and syntax highlighting.
+        self.assertRunOk("printf 'int main(void) { return 0; }\\n' > /tmp/hello.c")
+        cmd = "vim -Nes -u NONE -c 'filetype on' -c 'syntax on' " + \
+            "-c 'edit /tmp/hello.c' " + \
+            "-c 'call writefile([&filetype, get(b:, \"current_syntax\", \"none\")], \"/tmp/syn.txt\")' " + \
+            "-c 'qa!'"
+        self.assertRunOk(cmd)
+        output, exit_code = self.emulator.run("cat /tmp/syn.txt")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["c", "c"])
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
