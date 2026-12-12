Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51057606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RLQOMn+J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lP1bj0Vj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3222340CD5;
	Sat, 12 Dec 2026 18:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5TERmGVxgsIt; Sat, 12 Dec 2026 18:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3676040B2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101386;
	b=GDoENpcXMtkY9U0RTu75fVzrWrj44HOf+R6nuzKs1Fs37vZrD+tuTkyTQS/J23jk64NC
	 UnkfQx3g+4A1goHVnGnZ0JxS3yNZkoOhfmqZyfAyFIf2q4PoHuMAZwImRK3Xfzfu08/aS
	 wOp4tZnT1llvmMJzWInlpr8nQjIXFJ35Y6y0QRAcGKjEUuC8JbdSYBOZiQe4ZhlSdE61W
	 RC4XT/Zt4dHXDRId8LESx6NkQXanwg2eNJuR0+6assmMt6DrBU+YjSbiuipOYB0ENpPhW
	 y99qpAVXpFNOl0Ype8RWVFn933UpaAZL9J2HfWWdGuABg/gRN0Aa0U+BmDWZv3SyE9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=i5Mlxmw7ZBxglP5u0GyMsp5kB/0ESsHEfyboT8+nmks=;
	b=Kzyf+/3XLt9XuCbCVZgmsRfBu5HtVK7hayyurjMppBkNJYkgIxVaor6eW1MLVpPmWV8b
	 T8sCY793E+2re9mK2MRI5KJB2Qvl42XGlvEEcTRw9kByw0U7JfNb6Sr7sIV4heuKWV+pY
	 4o2g5JhkmdH3vIJngGysLapqspAVkrYLFQ9uSjw9oxkiXhdJP4u6ZzneBUwBNOGA55bVG
	 A2uhtmzftVgNCT/4PWqC7FhB4G7kYBjwgFmdRQzMZKAjM3MhNWB6idhaN5+DfKamgJoe4
	 GG4IuVl+FsHZ4nGpVzpMr7LG8ExcpLBij82oVnEYUuIEStiEC0wIo4GJR7H2BypDMNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101386;
	bh=i5Mlxmw7ZBxglP5u0GyMsp5kB/0ESsHEfyboT8+nmks=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RLQOMn+JPrr5lur6FXVKtvdeL2Kf8jEtpYwgSqi/birjbRiQDrJ3CMdTBafEcm43/
	 jocSsQo4/6f+B4iKSJ6GyjaI2+czxglJ/w7NcIp5tqt2T8qdBqEZ6NnlIm6gZrFKT7
	 IG0Jp1JvF4K5c7RUPlqWv5ruSNuK8z4eUON3C3m6MuXQ5Xs6ItTT6zL60tPw+jmwIp
	 TGebsmAhkXvVBZrxGO8nSmRRLDMTH4ZnW8AU23nINYLha19YAjfYV8qQ4l+RLYzGqg
	 nIUoyKeE/6cs0jvWY9o9G4ABbENZwiMyTVxt712PnQACXima3op5Y6SyAzfvtlBEVy
	 7IotreO9uRdlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3676040B2E;
	Sat, 12 Dec 2026 18:49:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F0CA2DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90EFA4008B
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6Wza-hSPuMD for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 581A74004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lP1bj0Vj
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 581A74004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:41 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSA6xq0haPJBKcSA7xcLxf; Sat, 12 Dec 2026 19:49:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101379; bh=S2zQxdvEJM/fb0OuKi6UxFL/cyBNcByZgGCB5vir5oc=;
 h=From:To:Subject:Date:MIME-Version;
 b=lP1bj0VjXUmIVfqipPh8rAp1loMBq9nzaCvef0r+viwXx+meRCCBO+fA3wdLc8+n9
 5jF6W9Yt9gGPbnXcQSY0gNKhI7VmqOPkoJUhHV9+auVPuvdcVK5cvRyeWOuw9GTZSL
 89yfJY0A5HCc74VPQIZmUpg5nl6piepmTbhcoZcsYyBjTFk4j0RRIRBJGGUFLzzzC6
 OovOdKd3esQQL8CJPo94SaqD8K++c08/TchUDdxlprVHiDc2NOsjjIssls/9TUQb1o
 7PFLF5TUUs7TDr/RmZd50NsgdUSgm8WIy0ZJbrDElXg0tAF/2H/5mVATufBgALgIeX
 qhvcocIq+I31A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:34 +0100
Message-ID: <a07782f30836a432815f13c978b5b6753bdd32c1.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGX1pvqM+I9mLIURi6wJQpI20cfJ0HqPO314GBdvCXW1UbNNpTiF7/eiic4hxAgcLSX/Dje3AEXlZySNNgjgBZu2R5qlSKmrK4y9bY9slUzIX2ki2Ceh
 JKrHnAls47/OjdjknHmTD04Uyu01XqWBxTy1IuGISz5E0REIXCbsH2DcvV7pS9g0D+zy/4sgstCx353zZSY4aMJLLGKGMiZ5hOf9xgZEL70z5enmUBI0nFEk
Subject: [Buildroot] [PATCH 05/12] support/testing: add liblo runtime test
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

Send an OpenSound Control message with oscsend to oscdump, over UDP
and TCP, and check that oscdump receives it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                  |  1 +
 support/testing/tests/package/test_liblo.py | 41 +++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 support/testing/tests/package/test_liblo.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 9492ad0ed7..039afa5ffe 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1398,6 +1398,7 @@ F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_erlang_jiffy.py
 F:	support/testing/tests/package/test_libfuse3.py
+F:	support/testing/tests/package/test_liblo.py
 F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
diff --git a/support/testing/tests/package/test_liblo.py b/support/testing/tests/package/test_liblo.py
new file mode 100644
index 0000000000..4d25f53e71
--- /dev/null
+++ b/support/testing/tests/package/test_liblo.py
@@ -0,0 +1,41 @@
+import os
+
+import infra.basetest
+
+
+class TestLiblo(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_LIBLO=y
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
+        port = 7770
+        log = "/tmp/oscdump.log"
+
+        # Start an OSC server dumping the messages it receives, over
+        # UDP (given a port, the default) and TCP (given a URL).
+        for proto, server in [("udp", f"{port}"), ("tcp", f"osc.tcp://:{port}")]:
+            self.assertRunOk(f"oscdump -L {server} > {log} 2>&1 &")
+            self.assertRunOk("sleep 1")
+
+            url = f"osc.{proto}://127.0.0.1:{port}/"
+            cmd = f"oscsend {url} /buildroot/test ifsT 42 3.5 hello"
+            self.assertRunOk(cmd)
+            self.assertRunOk("sleep 1")
+
+            output, exit_code = self.emulator.run(f"cat {log}")
+            self.assertEqual(exit_code, 0)
+            text = "\n".join(output)
+            self.assertIn("/buildroot/test ifsT 42 3.5", text)
+            self.assertIn("\"hello\"", text)
+
+            self.assertRunOk("kill $!; wait $! || true")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
