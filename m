Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A173606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AriEVw9T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PwImQxo1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B04F24066F;
	Sun, 13 Dec 2026 14:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aSDy4-Ymsx4s; Sun, 13 Dec 2026 14:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 474F54067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797171057;
	b=exjeJJjmUrwgIl/4tgFKgur+vobOb8QXaDrPk0rsY0PNPaN3FZ2Az41BegYnwoger0we
	 x7NPC0HyULPCfuPXqTclXDm6+baZ9pFtLZiROIb2XKEzm5I49TGiBs2hRMp4JbnM5WKr5
	 amTwfaqBbemprUPwGADVjrqdoDvRUDkXLYOv5W4f0xgZJ98uU4ayTxbxXADRbNXOmzJQE
	 RZlXqEYmlvfCv5zVU/N/DQnOW+9UmsMOuH0OIBkurTI/w8YWG2HhMwg6RNcBd93DCQxp+
	 c/BqMjyMR2icAOielgAiTtU6oFcKEQnqx5SuU/amG5rzE9GMNLmYSah+Z3q6apchxBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797171057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/A7RV+rTmAAUAtmAppIsHWb83H8IQ+F3eLPUzzWlDlw=;
	b=Cx5SiSq3yj6oq6m/2TsmJECV8aiwT0a9OW6R5gE8Wn6Nojy+GH2AOp4iXw2yUQVWSj/g
	 +FlSuF2xKjz6OQ7KjRbkBaquQ7OQYyNRC5wwHpLS2r0+oQ8lz1NWkt+U9ww6JvA972inF
	 xXVCmSe6cTub9rk8MVk1tQeAuNGULBo1elucsh+0Rjp3DlBzd6gsz8m1IiP6krSkfHPc9
	 C8cB/xBJ6x6Ct/tx+B7iQoZpIsb82j4jNyHtTNn4PWDnDnxzvQvv4ZHbLQ2wdk5DauIZe
	 C3L0Mr7VGJdBlryL3G9n7Ox2CoTHCQcNiEn1zamGBwk426qZUFs9uxxWtmPiF0tgCuA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797171057;
	bh=/A7RV+rTmAAUAtmAppIsHWb83H8IQ+F3eLPUzzWlDlw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AriEVw9TvMUdpx8I9ou4jxKhQI+YIsRuoHwBgvSL2BlcMge9jJsqER3w/ThX4ZIBP
	 f1+E6591GvsGph+CmROwRP9urivkHTPAk3w6uru47Vq9UqWmSqlFFVmbzDYJh5fJr6
	 mHUW/lXno5tjIl2nDFEStUUA5hs050YUOMWYGT3mRMmrN0FgodQ08y6y/fRcfkClns
	 S2fNPseqL4wHVuG41L5PLV/Y6xLd4ZPNYOh1vK7iYLA01RMfG68ardaWsKPpYnZzgl
	 TQ2uIlvyHYFjuQKiKgt9PORZFECb2P/OixJlhdeUaM7cp41jnMhxlZN54wXg7iKqzn
	 AOOKEEB/jiHrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 474F54067D;
	Sun, 13 Dec 2026 14:10:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7862C92E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5D53B80DB3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9WDWjlsaN8bq for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39B9D80DAE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PwImQxo1
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39B9D80DAE
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:49 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id ckHnx7AbKtleFckHoxNIFk; Sun, 13 Dec 2026 15:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797171048; bh=UzNOJC3q6Wp1yylHHrbZ6HfHIomKrWCj/O/6MXIjRs8=;
 h=From:To:Subject:Date:MIME-Version;
 b=PwImQxo1WYUHKgMq80y7TiusYMcALHcTH9FwHJV61wDOUkYihVkliQMaKcYXD+6vI
 yS52zmzT+RYFrty5Os2MKvnYQOozJDYDdmkZxkMN/oZzFQqctC2uPq7ODwA+tlUCA1
 hIr3duZYkk6K/1X9w9Z6Rey7Hd5tfyrMVvjM5bSv0O8iWwHYXs6p5h9XUibyR6kkzx
 77zCakVwlFUnZMsPMwGAeujIqOmijL1HW2GUVgQaNEKCj5aMj/z7NHMwSdtwG6DY/M
 O0023w8vClFw+8AKb7MiiuHEBJxwwIR/x29P+hrFN6AVOetRTyiO3voPgBufFH2LrX
 0OUc/O6kkbqpQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 15:10:47 +0100
Message-ID: <f26cd2a27fdd371adaccfa22add73a3b947ce510.1797161636.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEBEyw/2V6hP6R8P0cb56NzMTAfdF6RfoJFUvNKP10LVLA3dPzwspQKaH03vAkTiD3qbyOJhiI2UDqJp242htfjLiiRZaaLKOYyi7cE7+FmZbm5ClU61
 1sEZqQhkZ4nwpokQp9+33m1SqwS5IHoluE5ExoSctq0QOqXhq/rNqwtBrCmraLv97GQWj0KXGndIGJviN/3ojIgSjSewS93nx7cIeN5/8A8YqT01KnREKgwe
Subject: [Buildroot] [PATCH 4/4] support/testing: add sunxi-tools runtime
 test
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

Most of the tools need an Allwinner SoC, so test the ones working on
files: convert a .fex board definition to the binary format and back
with fex2bin and bin2fex, convert it through stdin and stdout with
sunxi-fexc, check that a syntax error is reported, and build a raw
NAND image with sunxi-nand-image-builder, checking that an ECC
strength not supported by the NAND controller is refused.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 .../testing/tests/package/test_sunxi_tools.py | 61 +++++++++++++++++++
 .../rootfs-overlay/root/board.fex             | 19 ++++++
 3 files changed, 82 insertions(+)
 create mode 100644 support/testing/tests/package/test_sunxi_tools.py
 create mode 100644 support/testing/tests/package/test_sunxi_tools/rootfs-overlay/root/board.fex

diff --git a/DEVELOPERS b/DEVELOPERS
index b989062b54..47e570c07d 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1414,6 +1414,8 @@ F:	support/testing/tests/package/test_python_libconf.py
 F:	support/testing/tests/package/test_qt5.py
 F:	support/testing/tests/package/test_qt5/
 F:	support/testing/tests/package/test_rtla.py
+F:	support/testing/tests/package/test_sunxi_tools.py
+F:	support/testing/tests/package/test_sunxi_tools/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_sunxi_tools.py b/support/testing/tests/package/test_sunxi_tools.py
new file mode 100644
index 0000000000..c7e5b02270
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_tools.py
@@ -0,0 +1,61 @@
+import os
+
+import infra.basetest
+
+
+class TestSunxiTools(infra.basetest.BRTest):
+    # Most of the tools need an Allwinner SoC. Test the ones working
+    # on files: the .fex converters and the NAND image builder.
+    rootfs_overlay = \
+        infra.filepath("tests/package/test_sunxi_tools/rootfs-overlay")
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        f"""
+        BR2_PACKAGE_SUNXI_TOOLS=y
+        BR2_PACKAGE_SUNXI_TOOLS_FEXC=y
+        BR2_PACKAGE_SUNXI_TOOLS_NAND_IMAGE_BUILDER=y
+        BR2_ROOTFS_OVERLAY="{rootfs_overlay}"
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
+        # Convert the board definition to the binary format used by
+        # the sunxi kernels and back: we get the same file, apart from
+        # the blank line bin2fex adds after the last section.
+        self.assertRunOk("fex2bin /root/board.fex /tmp/script.bin")
+        self.assertRunOk("[ -s /tmp/script.bin ]")
+        self.assertRunOk("bin2fex /tmp/script.bin /tmp/board.fex")
+        self.assertRunOk("diff -wB /root/board.fex /tmp/board.fex")
+
+        # sunxi-fexc also converts from stdin to stdout.
+        output, exit_code = \
+            self.emulator.run("sunxi-fexc -O bin < /root/board.fex | "
+                              "cmp - /tmp/script.bin")
+        self.assertEqual(exit_code, 0)
+
+        # A syntax error is reported.
+        self.assertRunOk("sed 's/^\\[target\\]$/[target/' /root/board.fex "
+                         "> /tmp/bad.fex")
+        self.assertRunNotOk("fex2bin /tmp/bad.fex /tmp/bad.bin")
+
+        # Build a raw NAND image: each 16 KiB page is followed by its
+        # 1280 bytes OOB area, with the ECC.
+        self.assertRunOk("dd if=/dev/urandom of=/tmp/data.bin bs=16384 count=4")
+        nand_opts = "-p 16384 -o 1280 -e 0x400000 -c 40/1024"
+        self.assertRunOk(f"sunxi-nand-image-builder {nand_opts} "
+                         "/tmp/data.bin /tmp/nand.img")
+        output, exit_code = self.emulator.run("wc -c < /tmp/nand.img")
+        self.assertEqual(exit_code, 0)
+        size = int(output[0])
+        self.assertGreaterEqual(size, 4 * (16384 + 1280))
+        self.assertEqual(size % (16384 + 1280), 0)
+
+        # The NAND controller doesn't support this ECC strength.
+        self.assertRunNotOk("sunxi-nand-image-builder -p 16384 -o 1280 "
+                            "-e 0x400000 -c 20/1024 /tmp/data.bin /tmp/bad.img")
diff --git a/support/testing/tests/package/test_sunxi_tools/rootfs-overlay/root/board.fex b/support/testing/tests/package/test_sunxi_tools/rootfs-overlay/root/board.fex
new file mode 100644
index 0000000000..bb6760ec62
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_tools/rootfs-overlay/root/board.fex
@@ -0,0 +1,19 @@
+[product]
+version = "100"
+machine = "buildroot"
+
+[target]
+boot_clock = 1008
+dcdc2_vol = 1400
+power_start = 0
+
+[uart_para]
+uart_debug_port = 0
+uart_debug_tx = port:PB22<2><1><default><default>
+uart_debug_rx = port:PB23<2><1><default><default>
+
+[dram_para]
+dram_baseaddr = 0x40000000
+dram_clk = 408
+dram_type = 3
+dram_size = 512
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
