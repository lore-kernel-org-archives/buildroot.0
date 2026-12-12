Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0093D606A32D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dn929I8p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KRsn1z8j
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1D8240CA1;
	Sat, 12 Dec 2026 15:45:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e3Y-y9CcEJ1F; Sat, 12 Dec 2026 15:45:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 06D1A40C2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090309;
	b=n+8+NxdovxIMD6ODlXOWqSVTMnZ41mkBxxnlJgSiVSMOB0923O361J//0rFDPoGMzauZ
	 akUBmLPiSADsq3GXYzVaa14EIjVOMhRgMBMQmR6jD1KgPm2pOdl6HFHv1GaXIIz9Cx8/K
	 X5tOls66LGAs+AQrt6poe+OisJSBU6lpFI5lAzrThplMOVfRUpmEUsC6d2vDc5AijhW5B
	 IgEgmToHDXdnmW3SGQH4OTJxNoyQbsNYABmyc0yDQqg6cIkjKX68PW81Xz/3cQw0FIBlH
	 MZjaPlX1R/8VuHlf1PoWU/bbmKntZv7QRVmcmvEY3yE3L0MeY84l9VgZUcqkUkrCDOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=RsL2JdUcynXWTVI5zYVOtp6kfmRdu+EznMGHcmK8B6I=;
	b=j2Oq6G6RagDkqeCxposQRL+zWZgkLxXSmSQbo0PyKGsocKr5UcjSgWLHJakN+MSacbSa
	 KRZISC81AeFIht6TixV9Z8FYTSPYcYvEHMQuu/O8IVwF98zwK1w1ORm4MDVQgKqHzXpvv
	 WZTZif3IdOjx+gd7NCml5sdchYC53SjN2Chj7fELuOPZtSot/jqWW9m5FXiLtRYVFjWbP
	 KbjTDSTVvG9zJpLgcRFg2NhMB2VtO1tf2uoRNS8qTyeuK3StebS6pprEYP6KaXUrq35/0
	 UvRiloPmNHBazGYiE1UhUnj2MPna8le0TfX732TXW4QnPAz5H8jqwm1q71YVemyTQ0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090309;
	bh=RsL2JdUcynXWTVI5zYVOtp6kfmRdu+EznMGHcmK8B6I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dn929I8pLw5e4Ny62uETN5W/TTJOcr9IoIiiexPnOpMSaLPs3SCgmpo/ClNoeYL4x
	 +NwysbNL4zvdJlL9hiLMEAnCHlXxYSmL4vWweBpWaQtB/zwovtgKi1/ceLNYDrMQJl
	 Jl/v8OhalXU5Oc/arTpaxga0LtlVGg1fQBdnQm0XMKmliautarKkB83LHTGlkdSEup
	 DKjaV76H0g0F8N+/f9a3sO0MnP2PmVKzHz5e6iAjUJEwRR0CPGLOUk4V4055u0LLUD
	 KXVF68SxoVJeEfza9THTx1Y9zJDMFfqnfdAGUyIUNEICVfylevhFrT/dcEpZdxAg97
	 hecIc6Srrc+XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06D1A40C2A;
	Sat, 12 Dec 2026 15:45:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA51AA06
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9AD75606A3
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KV_tpoUxll1g for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CFEC60608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KRsn1z8j
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6CFEC60608
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:45:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPHRxcPhciOfWcPHRxnDw9; Sat, 12 Dec 2026 16:45:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090301; bh=GJch/JbgPJgRS8GxgFHBekZZmEVVcl044tzd/BWdjuY=;
 h=From:To:Subject:Date:MIME-Version;
 b=KRsn1z8jSLVrswH2WPzY+gBgMLMD6HNaX5TqDV27OlmmdUh7F1VhP1TMXfSi+flT7
 iMEUrhChazOIeNtQgiPn7pwN/uGdp5xozsmtM87aU0yrPBGZ8+Udrm4gwAUDJKjgNp
 taOsd8MCc2Y4vGhOmYuA6F+LfeLQqM3t/Sd+9IfykV6ELlaJEpC4aeLGKS0vKLSMlD
 4RhzPLg4e90lWUNdM4DD8Vu8zb+/X3DkIOUXRkuh+a6cO3rI/lASqo9jYj0oC7QD+F
 SMSUuOpkO8aSFMHBNh3GPehLQ0cl3+ETHU552HKkDxBTf5Lt1fauhEMEeTHEsXyj5W
 9XZ8q3BE8VDaA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:58 +0100
Message-ID: <64c4d3015dd6a5bed1edc1ed3bc777ded46f2a6d.1797090186.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMvfLsO+rk7Mp2pKMvSSr7/wLN7RdB0suVwuzwlYeo7KPk4F0VklaFCNVXQIlCMwYWMlvsLNHV/g+WZgYsHQKspfH1DVhN4K+Yv9RrKRL3u7L4Edlb34
 xVWXh/4rgwu6CXspk9ixjZdFeMb+S1kM9KSMaZG3Fy9F9AYVhz/AM2YGsI0x1Kq568RTJYfWlTIpLy6yxxEq810HWSKCIILCL/1YdMUqAQFyFtuws4yn2Z2r
Subject: [Buildroot] [PATCH 5/8] support/testing: add libnss runtime test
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

Use certutil, linked against libnss and libnspr, to create a
certificate database, generate a self-signed EC certificate, verify
it, export it in PEM format, delete it and import it back.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                   |  1 +
 support/testing/tests/package/test_libnss.py | 64 ++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 support/testing/tests/package/test_libnss.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 8a25750997..07d50ca303 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1393,6 +1393,7 @@ F:	package/zlib-ng/
 F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
+F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_libnss.py b/support/testing/tests/package/test_libnss.py
new file mode 100644
index 0000000000..16b1a37280
--- /dev/null
+++ b/support/testing/tests/package/test_libnss.py
@@ -0,0 +1,64 @@
+import os
+
+import infra.basetest
+
+
+class TestLibNss(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_LIBNSS=y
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
+        db = "sql:/root/nssdb"
+
+        # certutil is linked against libnss and libnspr.
+        self.assertRunOk("ls /usr/lib/libnspr4.so /usr/lib/libnss3.so")
+        output, exit_code = self.emulator.run("certutil -H 2>&1")
+        self.assertIn("certutil", "\n".join(output))
+
+        # Create a certificate database without password.
+        self.assertRunOk("mkdir -p /root/nssdb")
+        self.assertRunOk(f"certutil -N --empty-password -d {db}")
+        self.assertRunOk("ls /root/nssdb/cert9.db /root/nssdb/key4.db")
+
+        # Generate a self-signed certificate with an EC key (fast
+        # enough under emulation), using random data as key seed.
+        self.assertRunOk("dd if=/dev/urandom of=/tmp/noise bs=64 count=1")
+        cmd = f"certutil -S -d {db} -n brtest -s 'CN=Buildroot Test,O=Buildroot' " + \
+            "-x -t 'P,,' -k ec -q nistp256 -v 12 -z /tmp/noise"
+        self.assertRunOk(cmd, timeout=60)
+
+        # The certificate and its private key are in the database.
+        output, exit_code = self.emulator.run(f"certutil -L -d {db}")
+        self.assertEqual(exit_code, 0)
+        self.assertTrue(any(line.startswith("brtest") for line in output))
+
+        output, exit_code = self.emulator.run(f"certutil -K -d {db}")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("brtest", "\n".join(output))
+
+        output, exit_code = self.emulator.run(f"certutil -L -d {db} -n brtest")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("Subject: \"CN=Buildroot Test,O=Buildroot\"", "\n".join(output))
+
+        # Verify it as a trusted SSL server certificate.
+        output, exit_code = self.emulator.run(f"certutil -V -d {db} -n brtest -u V")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("certificate is valid", "\n".join(output))
+
+        # Export it in ASCII (PEM), delete it, and import it back.
+        self.assertRunOk(f"certutil -L -d {db} -n brtest -a > /tmp/brtest.pem")
+        self.assertRunOk("grep -q 'BEGIN CERTIFICATE' /tmp/brtest.pem")
+        self.assertRunOk(f"certutil -D -d {db} -n brtest")
+        self.assertRunNotOk(f"certutil -L -d {db} -n brtest")
+        self.assertRunOk(f"certutil -A -d {db} -n brtest -t 'P,,' -a -i /tmp/brtest.pem")
+        self.assertRunOk(f"certutil -L -d {db} -n brtest")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
