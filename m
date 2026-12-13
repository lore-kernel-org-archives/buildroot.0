Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442AB606A329
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dSbNFV+p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LWhR5Jtb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2024D80E7E;
	Sun, 13 Dec 2026 22:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JLIEjauItpYC; Sun, 13 Dec 2026 22:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19C5380E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199463;
	b=ilQa+chLakQFo3EaE6gFN6wvNxMli1WB7e71IolIlMWGGIBo5ZYs5vMo1/nxG/IaS0xY
	 FThOAlHqZgYx6mEtb51jQutLYN8a2cRXJnLFbJvCWfofL3qhLsrF+FtfWkwLGXTi8HMKK
	 a81z+gICeWfoCkq6Ijqg8zYk/T9UEw9H88Nbnz5V3/jEbTMhzZsoVchEC4hPo19xE+NP+
	 OCWIauyo3lCybWzW8kQiWbRDCIYlts6FEBidMVUqhFZY2K/yx3ndjXrZnimJPNER5fK2w
	 A1VbB6oVc6lJ3hbsFtpQSf0JFHdEsXUnhv3J6H0RbS/kTRmlZfsBf2yjs0EdF5Ytj9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YporQn6Ou5C5PmJnRhrVbY1pjGCrrFNMzErnfpn1mbw=;
	b=CtB4afs9pI/VYrh6fgXnv4EkVHos226sBtzeRdb4FU6oGuANFMf+oQGE22yF4Neto9/N
	 IaadMYXRYt3qDW5NsA7QD9xaD388sJm/XmDXQvijTBvz/9HxJ198C2glfneSc8OcZoRtj
	 bnFM1CtsFgt6mI/LEEyyzCVPLu5RpKl8k0tKRPEOTOw+p+hsgbTeVgBRysvFoeuZ2ucsA
	 EzSuh6oaVVT+yNLjJ6h5pJ/rmM7HVxNc/TI4RJUfC4rX3138EpRzdY3bUZIyGJfZkHLQU
	 +E+eUdw11AQoWHAl6ppnDk/345PWvEzF56zYNEQgP3wKhtK9PX9qpJ8AhwaRudxMvJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LWhR5Jtb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199463;
	bh=YporQn6Ou5C5PmJnRhrVbY1pjGCrrFNMzErnfpn1mbw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dSbNFV+p7OLRIyVijm+jB7AGrDSmdN4yf5vswIFttPjZ4nSwim5TKMl33HEJRu6aj
	 zvMZEPUDlfH5CxvMxoDxB2N8I6kSwc16ybvkRg4klx0WOpiuMGRO5MzmpgGlesoHN0
	 CTb1E5QRK7JkBvqqJrWxSiaM9a/1dmn241qdreqJNeNIGNu/05M0bhqoSdGFLjJIEG
	 +jamBZAgNOcO7a8/3Fl7iwSAAB4mNvQ6QkJjSgCilBGWpX3626pFDBU0DVgEgDZZr2
	 2MUT70x/XnsPDm1jlyHLn9kyYkhDwJxWgF+sPU2YKtAW9rv0iZCl1iDSu+fDcVUnxi
	 LgRckhIH3YESA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19C5380E9C;
	Sun, 13 Dec 2026 22:04:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5527F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B3AE80E7E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EJRRDh5hb20e for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CDB780E9C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LWhR5Jtb
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8CDB780E9C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:20 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crg3xYDdmW41bcrg4xfQjB; Sun, 13 Dec 2026 23:04:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199460; bh=Q6VfB31gc8/XtkuidhpSA8U0w+La15bJzMivNFlUxvk=;
 h=From:To:Subject:Date:MIME-Version;
 b=LWhR5JtbAtobw2CDzMf/loCPfuaRkR4B/9UhBdaHqT9UKYzlJuT/sZWj6hm3OBkfP
 5CJaBVH2YnxhJsWwwqHUt28APfPimTpVon2ZVQhfO8aNP9eWiR9YoT7+6gpoNCoCs3
 DSioqfwfxMrnR5E0wDhn+bWiIUwtmo86Kfhgv/xodbpRSlzZ/DS9SqpxOXfqsmJQsR
 m51R4McnkHMKMjV97uzTc8+XFxmIJiBylbkX+nHbbGl4k4LZ2rfi4BYVZqWf27BrTm
 UtKQXz2K97Fc5zHxMNOhMqn9HueNcmW0CbN/+SbBEN6cZp+N9ROV8pde3uOPMb+TEV
 6eyYwdX792feg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:04:18 +0100
Message-ID: <74121bb093792006ec814e16d321a667a3ed2e30.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBjkzEJD1bOWJ3ec22VXY0mwy6LZP3ZtDOqzk5c7wQ3jZbHcF1Lt6TajK99P/1rhWeAFupYOC+v2JpD7krftJDl4GdXtcf/QXGO8/dhEor86peaVr2jU
 /UR8XZ1M10QXyIr9uTNIYkYPHFwKbhjjqWkakNujawH3YBmyhWxuWw5s3UeEDnRs372JMhMdydTggAgbHKwYXHwokbTg0EhXhBfbAoVuSwakpUMu1fA1Ras+
 d+dmjpJczvXOEJhMdcqpdz89hW1bUPxF/qvCgq5M6KedIK18nnmAWuMkqZcCr2EwIk9khNgZqGGmaBBvU9kX9MzGpzHI0C1UtxPdpMAIwnA=
Subject: [Buildroot] [PATCH v7 16/17] support/testing: test_avalonia: add
 avalonia-src variants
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

Test Avalonia built from source. Its managed assemblies are the same
for all the architectures, so it is tested on ARM, with glibc and with
musl, on which only the variant built from source is available, with
both variants of the .NET runtime, on aarch64, and on riscv64 and
loongarch64, that only have the .NET runtime built from source.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 .../testing/tests/package/test_avalonia.py    | 116 ++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/support/testing/tests/package/test_avalonia.py b/support/testing/tests/package/test_avalonia.py
index 1f5fda763e..ffedbc69ba 100644
--- a/support/testing/tests/package/test_avalonia.py
+++ b/support/testing/tests/package/test_avalonia.py
@@ -294,3 +294,119 @@ class TestAvaloniaSrcLoongarch64Musl(TestAvaloniaLoongarch64):
 
     def test_run(self):
         self.check_avalonia()
+
+
+# Avalonia built from source (avalonia-src). The managed assemblies are
+# the same for all the architectures: they are tested on ARM, on which
+# the pre-built Avalonia doesn't work with musl, with both variants of
+# the .NET runtime, on aarch64, and on the architectures that only have
+# the .NET runtime built from source.
+class TestAvaloniaFromSrcBinArmGlibc(TestAvaloniaArm):
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaFromSrcBinArmMusl(TestAvaloniaArm):
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaFromSrcBinAarch64Glibc(TestAvaloniaAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaFromSrcSrcArmMusl(TestAvaloniaArm):
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaFromSrcSrcRiscv64Glibc(TestAvaloniaRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaFromSrcSrcRiscv64Musl(TestAvaloniaRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaFromSrcSrcLoongarch64Glibc(TestAvaloniaLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.base_config + \
+        AvaloniaBase.config + \
+        TestAvaloniaLoongarch64.kernel_config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_GLIBC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaFromSrcSrcLoongarch64Musl(TestAvaloniaLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.base_config + \
+        AvaloniaBase.config + \
+        TestAvaloniaLoongarch64.kernel_config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_MUSL=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        BR2_PACKAGE_AVALONIA_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
