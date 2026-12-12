Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B50C606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g85cBdUp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M3C9o5zY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D96D040CEC;
	Sat, 12 Dec 2026 18:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SKGz3zbiWd2D; Sat, 12 Dec 2026 18:50:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B3FA40B06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101414;
	b=hGte3tyZ7wKuQku+xq7nbTMj6nEn9wcjOlT1WGXyaskLgpFLdG2o5oR8JjRi/cUerJyz
	 iDoN3uyaQRNNpx2LM1DUy1CwdqPHw1RdioPpmOna/ZEI0MSqj4sxfqpbtN5MZk4i+zN0Q
	 sMh9pcpOSs2qSN9ubfOgbPwfGCh+Nict0RI2zpx2WtfVekMXhVj2heu+/gfdtPwy6aV3z
	 SQK1o0fMvXnbMZxvTDwV8BQe6L1tYvS33nRMTCmEih9caDIog7lYKIWtDCH9dzBYgtQtS
	 OnyFmmHUTE4T2NnC36U3COik3ZRi0EK7qYtCL3koAgAvrlR7hsakY/UeytLML7TrmpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fgqMVmGNPaAjkC636iRb5h4UhTAGREEpKqP+U1BK4LM=;
	b=YoTAc0QWV2HU+3re9ci5o5qgvaSYTAWqBYMQ+8J4w6r5ZETFNY9prFcu8QJM7O0BYdkO
	 h9sgvf9sZGAD4zhi0q6ea9aJal74YaYGZrACwj+b4mOJDHiREbN6YTHrVgkcYmrSauqxy
	 zIjQbyPdPDmAkfkCENE4vv0arI6laD6Done8vFPKEx6+hJwQQeWaPobUa4m65+YZDJVek
	 UhRsXPSQnnx4MmE3oSleuR0cE6+Fm2oKxukjU/enaFN7L/BeYVcWc+wSvHmFtx0c1c2dA
	 /R2vOSnLwdxBR4qpNiOu34e/MYERyYrTRnhXGmDsTMdPBv5jI3NsIs+aBcbTGbWze8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101414;
	bh=fgqMVmGNPaAjkC636iRb5h4UhTAGREEpKqP+U1BK4LM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g85cBdUpwn3X+RzX34+/8k9M9aci9lpkWljJOysZSPKFAfTuzOD9dCrzFKIUUUIZI
	 QKL88xcNFNR+t60mvMnI2KQIrVKBmKHK6bDkgM9QKnUKIgq9bJvDo1rhbCxuLyungy
	 ZAWbHxEljMHYVnl6CH0LYRtkcDhJWmzDpLd2OTV/nIAAP+erZK3+nYcWB61gAez3wG
	 MsV/j0ocCEP2rc9/3gVbXnWRonmLcsUzM+43G/l4Q/7KtTmQs8l3mYFvDyVX8SB7NE
	 6JsCZYP4Uuak75Q0+/4u1RdihrSS1uLK/Yrg3KcZz/UShfDf/ewJX/S8/L+Igsucvh
	 R8DJBC93zudAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B3FA40B06;
	Sat, 12 Dec 2026 18:50:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 25C752DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 17C4681239
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9Oio5FRsXdr for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:50:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E56C881223
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=M3C9o5zY
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E56C881223
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:50:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSAaxq0t4PJBKcSAbxcM1Z; Sat, 12 Dec 2026 19:50:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101409; bh=UgWSHDUNc8UvPRZF6cLHF+aEEksNC7a9Y0jCYVHw+Ww=;
 h=From:To:Subject:Date:MIME-Version;
 b=M3C9o5zYuN7xmhTljRKmJXQdFzxXON/rEkCUfPnwBACDwivJD+BF4obB/t0eZh5dy
 KAdOrTt7AyTEb8kamfyzJ51Hku3NTPbEU86vnXba96tqpRTYStBSd1Wl66hBNXalrS
 7l43GQuRzotbshN+oUCMsAjeF2N2pPrhEKO/A1Ikay+J5IVQiKHJCfqRwvkisEbdmr
 PWlODb98VYmtvjWrW0bbrsrQogkdUZ6WzsOx7q3HtoVDSspIaEC0AI2lvvnE9+VpRQ
 oG30FoWloxuUOE0RViWAqUiMt5QnwK1d1mGwti5xKz8X5rtOwlqBeRXYa//Zj1jZZl
 rW2HdcKn1T7yA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:50:08 +0100
Message-ID: <de8c12ebb4e3a345cffb6b6e21b163a7ab2bb385.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN2yk7e79u3XB+gf18NeyLDu2VBMNYw2GFreEe6ymSyCYAtPDrB1bbSe5JXQW1BMENjqWZjQvHfjzDfBRltB+0cN/46PtROZoeBUvqTKJkQ26kvCMsM0
 32hAUMhGeC9VdDrN+m9y7R3lUA0aJRDJKmfILTKldGt8yQCuhVoig0VVz9noQhzIy523IWtjky1oDZj0Y1cRCBcARJSB+mkA5UEEAq+LqfHFdlwtUfAVPNQX
Subject: [Buildroot] [PATCH 12/12] support/testing: add zlib-ng runtime test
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

Use zlib-ng as zlib provider, and pigz as zlib user: check that
libz.so is zlib-ng, compress and decompress in gzip and zlib formats,
check interoperability with the BusyBox gzip and gunzip applets, and
that corrupted data is detected.

The test runs on an ARM926EJ-S, that has no FPU, so it also checks
that zlib-ng doesn't use VFP instructions.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 support/testing/tests/package/test_zlib_ng.py | 53 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 support/testing/tests/package/test_zlib_ng.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 70a52fc242..12ffd16bca 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1420,6 +1420,7 @@ F:	support/testing/tests/package/test_util_linux.py
 F:	support/testing/tests/package/test_util_linux/
 F:	support/testing/tests/package/test_vim.py
 F:	support/testing/tests/package/test_wireshark.py
+F:	support/testing/tests/package/test_zlib_ng.py
 F:	toolchain/
 
 N:	Graeme Smecher <gsmecher@threespeedlogic.com>
diff --git a/support/testing/tests/package/test_zlib_ng.py b/support/testing/tests/package/test_zlib_ng.py
new file mode 100644
index 0000000000..607aad2480
--- /dev/null
+++ b/support/testing/tests/package/test_zlib_ng.py
@@ -0,0 +1,53 @@
+import os
+
+import infra.basetest
+
+
+class TestZlibNg(infra.basetest.BRTest):
+    # zlib-ng is built with the zlib compatible API, so it provides
+    # libz.so for the programs using zlib, like pigz.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_ZLIB=y
+        BR2_PACKAGE_ZLIB_NG=y
+        BR2_PACKAGE_PIGZ=y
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
+        # The zlib library is the one from zlib-ng.
+        self.assertRunOk("grep -q zlib-ng /usr/lib/libz.so.1")
+
+        data = "/tmp/data.txt"
+        self.assertRunOk(f"seq 1 20000 > {data}")
+        self.assertRunOk(f"md5sum {data} > /tmp/data.md5")
+
+        # Round trip in gzip format, also decompressing with BusyBox
+        # gunzip, which has its own inflate implementation.
+        self.assertRunOk(f"pigz -9 -k {data}")
+        self.assertRunOk(f"pigz -t {data}.gz")
+        self.assertRunOk(f"gunzip -c {data}.gz | md5sum | cut -d' ' -f1 > /tmp/a.md5")
+        self.assertRunOk("[ \"$(cat /tmp/a.md5)\" = \"$(cut -d' ' -f1 /tmp/data.md5)\" ]")
+
+        # And the other way round: compress with BusyBox gzip,
+        # decompress with pigz.
+        self.assertRunOk(f"gzip -c {data} > /tmp/bb.gz")
+        self.assertRunOk("pigz -dc /tmp/bb.gz | md5sum | cut -d' ' -f1 > /tmp/b.md5")
+        self.assertRunOk("[ \"$(cat /tmp/b.md5)\" = \"$(cut -d' ' -f1 /tmp/data.md5)\" ]")
+
+        # Round trip in zlib format.
+        self.assertRunOk(f"pigz -z -c {data} > /tmp/data.zz")
+        self.assertRunOk("pigz -dz -c /tmp/data.zz | md5sum | cut -d' ' -f1 > /tmp/z.md5")
+        self.assertRunOk("[ \"$(cat /tmp/z.md5)\" = \"$(cut -d' ' -f1 /tmp/data.md5)\" ]")
+
+        # Corrupted data must be detected.
+        self.assertRunOk(f"cp {data}.gz /tmp/bad.gz")
+        self.assertRunOk("printf 'XXXX' | dd of=/tmp/bad.gz bs=1 seek=100 conv=notrunc")
+        self.assertRunNotOk("pigz -t /tmp/bad.gz")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
