Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCBD606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KU9vnjgO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c4p2QQky
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A4CD80F5E;
	Sun, 13 Dec 2026 22:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gnr0HCubmlf7; Sun, 13 Dec 2026 22:04:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 476CF80F36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199444;
	b=q7P/FktgkWBvohPuVLAuu7QRvchXi3e2zVlD/GFyUq+sH13NDKxIuEbP9+sMSijGGNWh
	 VZfHMlQseWSRd9e5o8oQnglhpCKNRVUuHxPa12HRTn8LkAZ1QRP9tl9sbNtB6bIDrnuTa
	 CJ9pvqSkOLTcxd4x3gjEC/KHxkShG6jgYd8SXULuyoPX8u+062FXA9m2VGESaN5gKbT8F
	 45WExQ5yKsRu5uN4+nv51DF9AmNhm7OJM/Ar8z2vGod/WbjC5lPeFLIuLXa+VMQnPk4Fz
	 NUxa/Etc2Gj4SJedlIbhlPTVgvp+I0aicrjo5Hs5Ghcgyu39Qug1dNinYxPZ7A9S2Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JEs8EhsPA+oMup6TRXQDoade051ihJ2GxtynTYqsehI=;
	b=QxDz0NfRiBavKoV0NnZsxKih8iL0MmQWGh7ab36JkoStF9OpoEXE312j5lbUmlvyk9Wk
	 2RznOwUfGBmyw7EpJ9YBsZvI7+ZkI0W+MMZI67UMVE2oWFAj5nocNB0T9KtMRxSSEGUJn
	 f7aUdNIJGGLSgBjEU1wE02XfGt7G/otIXaYcog7w01Wa3ENQDvBC9EJCoemqCE50b9GuA
	 H3TaJ3xTSrQx+UM3FseL+FWX+MrjPwaWgkCtR+3+Z+20XNVowRBL+sDWXTZvqVsPpU+wx
	 wdYV9nyRVFtmoWY10yVije5WItGwEwXlYDnfuwJW4bOji4YdgHM1HuYQxnIKrLKYtCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c4p2QQky;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199444;
	bh=JEs8EhsPA+oMup6TRXQDoade051ihJ2GxtynTYqsehI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KU9vnjgO3HtioX706YHAe+NsOm5zYFmr6eKpGNghoy8yWj3XEVl2BPleYZawnjili
	 5zhD3jxkRIhxjlX/nfcH37oioNrg3TPfck7fa7/hfD0hO+IvtYaXC4ye6ys/Piykg7
	 EUrpYvSCTR16B9PiI/iBPjR+K5y0AT3NkgYbG/LfPji+I6cuimbyI2/vNTyXfQYZKS
	 x5QKYFk0QBX8y2u1PnQl3owLds/Ma7Nuz7DIzfThCnNoSNdJ0EZjOaNyUIdgWUlJeg
	 7Di0vmUZhR5oBKVQRZU01exOG24ew+toRog8pYVlo3HfZ7JJ6xUkVbfQyekE5E28nZ
	 e0YgBvkPzuorQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 476CF80F36;
	Sun, 13 Dec 2026 22:04:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CCC63F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C93C180F36
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YyHLIpySfWBF for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC32B80F65
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=c4p2QQky
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC32B80F65
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfixYDUsW41bcrfjxfQgD; Sun, 13 Dec 2026 23:03:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199439; bh=6rHmD7P0j3kLKR/Dbqj582oQVVM3Vz7qwfTe1FjP07g=;
 h=From:To:Subject:Date:MIME-Version;
 b=c4p2QQkyMnM21chXw9C3/BfjiUweiYeO/h+syVSGhzm/aBGXztTELMTaasnXhsAzf
 GDN7O2sDAe8xCbJ0EzQg0oZ0m4MYy4yeo0K6b3PelcX1jPwyH/XwwixJ0l0Vz1RwSJ
 WVHF0lhS4+4iSma11NAl7/syS8CY2FnOePH6ei81/OuqRW/Mo+D5bkrqv6dKf37f7q
 A0r3ruHkVEKg5nVpP9Ge0mpzBYdD7LDm0aXGpVyPLhtuu38Ec36acvfBXllVHX7UOo
 ZKzCE6q97WAxJXPEXmiADLWRSs60E254BEZS/GXZBxVIx/OUBA/l5/e5++z5INhqNi
 TOy/ciEO/btiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:56 +0100
Message-ID: <49437d67353774fad270c8bfc095cfae3e9927a6.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH/q6bIgJtWtflaS0mNOUg4ZVkchpsaSaS3K+wnR9LZz2vyc59C/fVrMcEYAYtWdthA6nxUeM46O4M/UC9Fzu3ajlzulM+nVljoBeyyhYYo0XQZM1uWs
 bxq/XpjQsQt5fM3jQbkOByR0BxhOhkyF76ecFXDZ7j3K+y8wgf+9aOd8MfMm6X4NXmzBRtXifkZYvTX/EmKvUKwhcfW+WB/hVXZoBaQEv2UuoGHKAjiTztc0
 ByHeRYrEY9/WPs8mucyFHstKbuiFaxzCRHRm37KoVOJ8ZB6DW9MDcip+34/cbbC6f61g0KEBM50rT8aH5DfDV7whLVQ9+uSSVCGSCEXKUFU=
Subject: [Buildroot] [PATCH v7 12/17] support/testing: test_dotnet_runtime:
 allow additional emulator options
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

Add an emulator_options attribute, appended to the options of the
emulator of all the architectures, so that the tests based on these
classes can add devices, like a display.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 .../testing/tests/package/test_dotnet_runtime.py   | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/support/testing/tests/package/test_dotnet_runtime.py b/support/testing/tests/package/test_dotnet_runtime.py
index d0382bb521..eacae1bcfc 100644
--- a/support/testing/tests/package/test_dotnet_runtime.py
+++ b/support/testing/tests/package/test_dotnet_runtime.py
@@ -17,6 +17,10 @@ class TestDotnetRuntimeBase(infra.basetest.BRTest):
         # BR2_TARGET_ROOTFS_TAR is not set
         """
 
+    # Additional options for the emulator, for the tests based on
+    # these classes
+    emulator_options = []
+
     bootlin_config = \
         """
         BR2_TOOLCHAIN_EXTERNAL=y
@@ -96,7 +100,7 @@ class TestDotnetRuntimeArm(TestDotnetRuntimeBase):
         img = os.path.join(self.builddir, "images", "rootfs.cpio")
         self.emulator.boot(arch="armv7",
                            kernel="builtin",
-                           options=["-m", "512M", "-initrd", img])
+                           options=["-m", "512M", "-initrd", img] + self.emulator_options)
         self.emulator.login()
 
 
@@ -123,7 +127,7 @@ class TestDotnetRuntimeAarch64(TestDotnetRuntimeBase):
                            kernel=kernel,
                            kernel_cmdline=["console=ttyAMA0"],
                            options=["-M", "virt", "-cpu", "cortex-a57",
-                                    "-m", "1G", "-initrd", img])
+                                    "-m", "1G", "-initrd", img] + self.emulator_options)
         self.emulator.login()
 
 
@@ -153,7 +157,7 @@ class TestDotnetRuntimeX8664(TestDotnetRuntimeBase):
                            # A CPU with AVX2 and without AVX-512, like many
                            # real ones: the runtime has code paths for both.
                            options=["-cpu", "Haswell",
-                                    "-m", "1G", "-initrd", img])
+                                    "-m", "1G", "-initrd", img] + self.emulator_options)
         self.emulator.login()
 
 
@@ -188,7 +192,7 @@ class TestDotnetRuntimeRiscv64(TestDotnetRuntimeBase):
                            kernel=kernel,
                            kernel_cmdline=["console=ttyS0"],
                            options=["-M", "virt", "-bios", bios,
-                                    "-m", "1G", "-initrd", img])
+                                    "-m", "1G", "-initrd", img] + self.emulator_options)
         self.emulator.login()
 
 
@@ -230,7 +234,7 @@ class TestDotnetRuntimeLoongarch64(TestDotnetRuntimeBase):
                            kernel=kernel,
                            kernel_cmdline=["console=ttyS0"],
                            options=["-M", "virt", "-m", "1G",
-                                    "-initrd", img])
+                                    "-initrd", img] + self.emulator_options)
         self.emulator.login()
 
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
