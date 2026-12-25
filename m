Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7913B606A320
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gDYyYTa4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bpveY4ql
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52FBA80DCA;
	Fri, 25 Dec 2026 16:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M6X2nWVc4G99; Fri, 25 Dec 2026 16:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 70F5280C12
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214600;
	b=h8pDKlhCTdpYq4j95Be2LjIY9pUEscLHYmH7UEk4JKCwAcW0BBbjjae4IS/w2MtWLCjI
	 7vJ/IobRZkgSOv7z8WmZLl9QVGPC3tKtX6wEHpbGpUcX5j1lhBlPdWpiYWlXNXK4K/uHG
	 oCa7fp+OUoBCzd7PiL4P2Qk/4vxN4xzpfrWR2YgQusCzJOHgopQkOJqbrztwG8XHHQnHH
	 eb8GJNNHS7BIn8Gb+tScDcO+LtmCNYFP/bqLLTxBWtBy17tRgDYpsBCOqNtXqrnPv91tE
	 9kmSyIHyOHCISi3wdJqCmK9MgbAdtU5ekIdR430Fhq0pMEbK4JKsEg31ciW/eK0TSrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=R/BtN2870vZh/8WtqRQHWc/wwp4Ax3vcyw7acwKu2nA=;
	b=AsJhO2r3bXA0onRyL4PSh/g4jk4Kj1YkqG/PwvclbiGmztMEyHpbrg4RgloQff0THena
	 QnLKTTctom6gGim7YotkQ68spUuzEzILc+UpC/XisHn2sKdwL/nQJQ4EKMfyMacR1bGy4
	 ugGJn1rmLIowX1bD/HDmzxLOOqEtBwIHPm465RclVdqIPEWtpLa1GgOtdLJKfg5qPnFU8
	 uSLKYAZXV4vB21RwzbvtNWB/i4ox3SwFTzf06gjWIndUxUK9W2EYt02w54pNZLFHjcqzU
	 UBgEkRPdx0CdIZTiFJyEKbZ2/cGSbAMK7qjqPEEDDYgW/BLQqiCtTY43ddkmZxEwCdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798214600;
	bh=R/BtN2870vZh/8WtqRQHWc/wwp4Ax3vcyw7acwKu2nA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gDYyYTa4uKnWD9S2ZW+9Ky+f0a8t/CWaNcvcnNaJcZsIHRNfAmX1v7xz7FDCViMmc
	 WDfqK0VmbPcLpQAVgRbFdRAipCIeI3srQGNOyAANWc2MpR5Dq+VbY+dDtlP4kE4J/0
	 IMs69OJBEBeAjgqnO/r9z/MUu0Fm7N3uy10nUQD7+K8Dmd3zC7mkVRDAc/LqgyFqtp
	 LBkDa2obNMnqkvFdttwK420LsZ21eCixQEbF6ODrCMqf4gkQBWH6yKoHOwwQtnsgV6
	 SJvaN7QNnUL70NeEGwpxNmsutFlW066eEPSHrmsQ9rfLXseFNDZBRTfGZUqpi8ggjt
	 pWshua0guyJXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70F5280C12;
	Fri, 25 Dec 2026 16:03:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A67C2FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2C03A400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b-A9_E6pebiK for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:03:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A487A400E2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bpveY4ql
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A487A400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7lBxyNpTct6mh7lBxFbg2; Fri, 25 Dec 2026 17:03:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798214593; bh=fQRmrtedxntgEwRRDV+/uqN1l3oWl1BSvQFjuOuesgc=;
 h=From:Subject:To:Date:MIME-Version:Content-Type;
 b=bpveY4qlgb3IU2sXXo7WWDJvgv+Bxuqm5a+5kx1tzUuOeLYE6OYzYf6RJk90XDeb8
 VDVRe5+7jWcSUns5k0DD2lFwT+vL6YN7rbz4byYofcEI5bTwkAMfQ9HxqjLZBN5Vtr
 3N0leGxlZfGJYV6hLCu+7wT68IU+RhvPFTz33BINENi8ZTCdE4rVMEw5ojyIm0UJV9
 Ah+HGy9ZzVwjHCxSh7XbTGr/FYUrN2UBL7iLciZWY57Gh24S0bhGmK47Lws1evImU7
 wWEbkrDE+d69g3EleIZACyRLr4OgqvijZBT2XSn8I3a3/Fl0bt4/NVNmEaaoFgJcrJ
 rFcaEo2UCCNjQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 25 Dec 2026 17:03:13 +0100
Message-ID: <179821459310.2182616.16868857570571122643.br-v2-4@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDD6BTbwXQs3TFX4mzs4FLMxGTP+g5uZeg2jM7rYNawO3qi7tYdO5Izw8av0J8ZwC/NMOdRud2LwFZvYppGp6g8LPpqXSFjsb1szYvKt8GqgJANvZ8sl
 UTtLUrOlrsbKqtEw2AN67KJzm4TZpun9bS+62stcZLO+jo0BFteQ9mU2kRfuOXN50771jId863mWNAK63nUc9x8fnmfUJKDrTONAxfx81xrrwUJQh1Y0hoqw
 QnGP9p464cPTv8gcni8mWOPVD9oswFVzM39Su2uLkLP21+iOAFBn5EzYFstW4k94
Subject: [Buildroot] [PATCH v2] support/testing: add a host-sunxi-tools test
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the host tools to convert a board description to script.bin and
back, and check that sunxi-fexc produces the same binary on stdout.

Build a NAND image and check the page and spare area sizes. Also
check that the tools reject a malformed section header and an
unsupported ECC strength.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes in v2:
- Use BRHostPkgTest and run the installed host tools directly.
- Check the exact NAND image size and the diagnostics for invalid input.

Tested with tests.package.test_sunxi_tools.TestHostSunxiTools.

 DEVELOPERS                                    |  2 +
 .../testing/tests/package/test_sunxi_tools.py | 44 +++++++++++++++++++
 .../tests/package/test_sunxi_tools/board.fex  | 19 ++++++++
 3 files changed, 65 insertions(+)
 create mode 100644 support/testing/tests/package/test_sunxi_tools.py
 create mode 100644 support/testing/tests/package/test_sunxi_tools/board.fex

diff --git a/DEVELOPERS b/DEVELOPERS
index 4b1dd996de..456872db5b 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1417,6 +1417,8 @@ F:	support/testing/tests/package/test_python_libconf.py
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
index 0000000000..cbb9502f38
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_tools.py
@@ -0,0 +1,44 @@
+from pathlib import Path
+import subprocess
+
+import infra.basetest
+
+
+class TestHostSunxiTools(infra.basetest.BRHostPkgTest):
+    hostpkgs = ["host-sunxi-tools"]
+    config = infra.basetest.BRHostPkgTest.config + """
+        BR2_PACKAGE_HOST_SUNXI_TOOLS=y
+        """
+
+    def test_run(self):
+        bindir = Path(self.builddir) / "host/bin"
+        board = Path(infra.filepath("tests/package/test_sunxi_tools/board.fex"))
+        script = Path(self.builddir) / "script.bin"
+        output = Path(self.builddir) / "board.fex"
+
+        # bin2fex adds a blank line after the last section.
+        subprocess.run([bindir / "fex2bin", board, script], check=True)
+        subprocess.run([bindir / "bin2fex", script, output], check=True)
+        self.assertEqual(output.read_text().rstrip(), board.read_text().rstrip())
+
+        binary = subprocess.check_output([bindir / "sunxi-fexc", "-O", "bin"],
+                                         input=board.read_bytes())
+        self.assertEqual(binary, script.read_bytes())
+        bad = subprocess.run([bindir / "fex2bin"], input=b"[target\n",
+                             capture_output=True)
+        self.assertNotEqual(bad.returncode, 0)
+        self.assertIn(b"incomplete section", bad.stderr)
+
+        # Each 16 KiB page is followed by 1280 bytes of out-of-band data.
+        data = Path(self.builddir) / "data.bin"
+        image = Path(self.builddir) / "nand.img"
+        data.write_bytes(bytes(range(256)) * 256)
+        cmd = [bindir / "sunxi-nand-image-builder", "-p", "16384",
+               "-o", "1280", "-e", "0x400000", "-c"]
+        subprocess.run(cmd + ["40/1024", data, image], check=True)
+        self.assertEqual(image.stat().st_size, 4 * (16384 + 1280))
+
+        # The controller does not support 20-bit ECC.
+        bad = subprocess.run(cmd + ["20/1024", data, image], capture_output=True)
+        self.assertNotEqual(bad.returncode, 0)
+        self.assertIn(b"Invalid ECC strength", bad.stderr)
diff --git a/support/testing/tests/package/test_sunxi_tools/board.fex b/support/testing/tests/package/test_sunxi_tools/board.fex
new file mode 100644
index 0000000000..bb6760ec62
--- /dev/null
+++ b/support/testing/tests/package/test_sunxi_tools/board.fex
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
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
