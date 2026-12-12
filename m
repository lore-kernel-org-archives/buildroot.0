Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C62606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ilHSPQHY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=F3uG6GdC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E69F981237;
	Sat, 12 Dec 2026 18:49:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W9AlJGOVPqPF; Sat, 12 Dec 2026 18:49:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC5AA81279
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101385;
	b=JaE6AQfeG2qIGvWScgWTsJjassFE9Qfp7fq85/8H2yTtz9o3EPeVX1McLnmVIb0HK7+0
	 pwOwTPPl3vOoztyK5ysuK0801mj8JQdfkFNIWkiKuG6LChJx0cIMCsAnFbhR5LKa24Dno
	 HKbRXvWfMgqhUj5Nkh1W/QzefKEDdxZnst5Dly2Z0W1GyZDugMLHkgUqqWuG5yTBRaN4u
	 vB8YOT8cfKBHqD9+SVQnFc+hKmNY2MaVWJus/NSe3k9m7NwPTunb+bfqvZ7I1un81CvHf
	 aYNwcL2vu4Wlh8x04Wn9tnySgV0leUTrx+xZodqVz0x67t0TOmmpwZ+TvPD5kbfoxNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eoQXu/UozuzpySkEwSYG5hJBsYh+2srZkNDMK/zN7RM=;
	b=kA3zZcTrBKsOHpTWsDPp5ge1K+uiOEHQuw5gSLoeEBzgG8n6Ah5+EVxrQvSAfALJhwZZ
	 fiWpFiPim3P99TvnwMewtYFtg5r0N5m9lol6nd9z7ZDyvGYJImcua5cMNBnhX/28PkPJ0
	 rXiXY+PAX2fAmWuqtf2wzdXMpEq+XLk6JjrIAh/bU0gaEOKqpqP4yLk3CUIxGWK1lfuVq
	 ZgJ35OiDvAIn/52cD2AWrOXyv0/b1CxjQ/CAIxR08I8MXnGyTPyeYoI2JHsJLkK7/QbQ1
	 SF+4Mw3F8zNgaNj+bdMFIi8PQKtCJdLaxrhV1SHcnQbhUk+1VtET9icJAQKSrRASrzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101385;
	bh=eoQXu/UozuzpySkEwSYG5hJBsYh+2srZkNDMK/zN7RM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ilHSPQHYXGN4IJ3OjmY94UgDysC6eOMFllWzDaaHkDDnxXTIrSPRVuIhFcR9LH9kk
	 YQPAUERPue3yTf/1OzNDbTGwEgCxdar+EY8bxUkrroD1GJmbRcZkFMfiv+mbwSM7rw
	 lqSnozz3LInw97FFl9VYMSbLduX9T8RmkMdikaqKNYwiSdTCSyS3yQyLhJ1gh8wmc5
	 Re7WU7A21XEylE+r+NPaI2f8QdyVjGBT+EcpXmRn+AJV7MvSknRhZQJxeBXhlvREUM
	 VaGeSXsDti0IYlkq5ycXeCiFNtQMDiyuCsh3UVmq++rCR3mG08s/Ds/ZPgMleA5g52
	 hYJxgSaaXt2dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC5AA81279;
	Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A8B125E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C3934016D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HofkGIBzvFt2 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E04D4008B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=F3uG6GdC
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E04D4008B
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:42 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSA6xq0haPJBKcSA7xcLxi; Sat, 12 Dec 2026 19:49:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101379; bh=fBhl/5w1nTpkeNmS4/guIhfdCwVBVQkisLMumOPDVgE=;
 h=From:To:Subject:Date:MIME-Version;
 b=F3uG6GdCCXwteX2bZbjZGcGI39B6NEFUlHAMt5NRS2gywpvRSwya9jG/wT18ALOV9
 Acs4/+VqFJLcafkJ2VsVIb9XXTthG/wbeuTyDY5YCfuydpfil5doqk+76qf6hnShgZ
 LKCSUEJLSWLF6wfiC6Rlig3OsamYl2XxCjZXX38MT2Ttzehd7JhGC2NX5UMMgKlx5J
 2T07xDGHSAnE9G6WnBr2XjtVDH9SghAMeMBhiRWsycOw5HDwxgDbGQofRgWI3n3NHU
 Zb4V7cXuUByYmkqia3aFs7ufKyhVJUIv4UtkBXcdSpwfkxOv+LRtU2Sk2/4+R1pONm
 7wJNzruzMaglQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:36 +0100
Message-ID: <7af72e70efdb2ebb4c803bc4d56631ec6f84e96d.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGX1pvqM+I9mLIURi6wJQpI20cfJ0HqPO314GBdvCXW1UbNNpTiF7/eiic4hxAgcLSX/Dje3AEXlZySNNgjgBZu2R5qlSKmrK4y9bY9slUzIX2ki2Ceh
 JKrHnAls47/OjdjknHmTD04Uyu01XqWBxTy1IuGISz5E0REIXCbsH2DcvV7pS9g0D+zy/4sgstCx353zZSY4aMJLLGKGMiZ5hOf9xgZEL70z5enmUBI0nFEk
Subject: [Buildroot] [PATCH 07/12] support/testing: add mmc-utils runtime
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Decode the CID, CSD and SCR registers of the SD card emulated by the
MMC controller of the qemu vexpress-a9 machine.

The commands sending requests to the card through the MMC ioctl
interface are not tested, they time out on this emulated controller.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 .../testing/tests/package/test_mmc_utils.py   | 52 +++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 support/testing/tests/package/test_mmc_utils.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 71721355d3..3310be987c 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1404,6 +1404,7 @@ F:	support/testing/tests/package/test_libnvme.py
 F:	support/testing/tests/package/test_libnvme/
 F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
+F:	support/testing/tests/package/test_mmc_utils.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_python_libconf.py
diff --git a/support/testing/tests/package/test_mmc_utils.py b/support/testing/tests/package/test_mmc_utils.py
new file mode 100644
index 0000000000..cf58f50f59
--- /dev/null
+++ b/support/testing/tests/package/test_mmc_utils.py
@@ -0,0 +1,52 @@
+import os
+
+import infra.basetest
+
+
+class TestMmcUtils(infra.basetest.BRTest):
+    # mmc-utils is tested on an SD card emulated by the MMC controller
+    # of the qemu vexpress-a9 machine.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_MMC_UTILS=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        sd_img = os.path.join(self.builddir, "images", "sd.img")
+        with open(sd_img, "wb") as f:
+            f.truncate(64 * 1024 * 1024)
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file,
+                                    "-drive", f"file={sd_img},if=sd,format=raw"])
+        self.emulator.login()
+
+        self.assertRunOk("[ -b /dev/mmcblk0 ]")
+        output, exit_code = self.emulator.run("echo /sys/class/mmc_host/mmc0/mmc0:*")
+        self.assertEqual(exit_code, 0)
+        card = output[0]
+        output, exit_code = self.emulator.run(f"cat {card}/type")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["SD"])
+
+        # Decode the card registers exported in sysfs.
+        output, exit_code = self.emulator.run(f"mmc cid read {card}")
+        self.assertEqual(exit_code, 0)
+        text = "\n".join(output)
+        self.assertIn("product: 'QEMU!'", text)
+        self.assertIn("serial: 0xdeadbeef", text)
+
+        output, exit_code = self.emulator.run(f"mmc csd read {card}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("capacity: 64.00Mbyte (67108864 bytes", "\n".join(output))
+
+        output, exit_code = self.emulator.run(f"mmc scr read {card}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("bus widths:", "\n".join(output))
+
+        # The commands sending requests to the card through the MMC
+        # ioctl interface are not tested: they time out on the MMC
+        # controller emulated by qemu.
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
