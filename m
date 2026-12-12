Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505B2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G3C+bTpt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oDNbbGtx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BCDF812BA;
	Sat, 12 Dec 2026 18:49:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2dEj2Fpskt4W; Sat, 12 Dec 2026 18:49:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31C7281E58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101389;
	b=fuAXnETdEYgrCJ6sb9NErkNVOId7KuYl7OZAYDwzPpGmVIdmHYhKY+tl1LmpP15RLuAa
	 E6g61hMr5BnhU5H2IQRuOAUiC0XZhkcp6sPfcOtm6bbsNoGadiLw6E/+U1wNScam4y4Gk
	 cCw7+7oaM21AdA4O91oC1Kyl10RKcX4MxFip5TyTwS/KS6at9OhsR/9QpD7irkp2bFJ18
	 yJTs6sFskiYqa/mRlaeh8BY7jitaYlyQ3xmUHf5k533F84J+wFTj5o4/2vNBeBVxa9zpP
	 Ig+K25nRHAP8fB/gW/SkU01w5yQqTLO04BEvBEm1IR7nX0rSOFUUSTQLQNk7N2Vhjgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mqXlzXW3xvv71a2ogz50TsXszDeLKMPj/4sGSIedBtM=;
	b=rNrraiPRdR0HoaVvnBBYCDiWBODsdQ5e13EabdydrKrdImYiLQXqtO6ekzyKwrDs5jlX
	 Uv2JCi3Mw58teL8GL/WMYsUkUF+REzqe84viT9A74ZzyKP2M5uDU8bcWd5K5RDlv2Oe/B
	 r0AXiXjkP16vIGfE9aMgU1/Ue99YwYXFhj9bQwcHF7eS4SAYqWKzGcNpWjd/N5VWafbmJ
	 EMQSiy/tNpsdgZsELlNTk+Bg+TqBnvsQTFqSnNgzSyaqqs+kti3H+Q9i1qIxkDqgLqPGf
	 i6yTChgt6Gt857caCp8et87DtzVfaAmdHiw/s0PnbLNajyT0Y1ugzxEkXDalmW6iR8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oDNbbGtx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101389;
	bh=mqXlzXW3xvv71a2ogz50TsXszDeLKMPj/4sGSIedBtM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G3C+bTptbIlPqD51IjxSYwDjoHiWc1qqqrZnWv/tfdt40n9Ge04+u1/T2vV41dDWY
	 Uht8fPhDne309sF5Hp+2KfT/dBZsUnnFEi8N7v26S5dn082F7s7+s5it6LVmb059iF
	 g04glLmiOOxlrQa5oueoP+c+nJK4lJF4BT2WsJ5buA7vTqEGcbVpGP9wfynFLlQPUQ
	 RL3yZ8UUvNGr8ygCHYKy16mpnqvG77fTKCUrHYW8dkPa7xnf+zVJ1PZwmq68mh35fe
	 nkxdpRIov6rCCY0ERZ7TrjsIKwIwy8Zn2cNZsc0Am/H3Ms4OxxSrVtPIxNM6CwiBTM
	 wyZUSZIrtmf/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31C7281E58;
	Sat, 12 Dec 2026 18:49:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 42FF825E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28EB681237
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aPKNLe0wfISm for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B5FF812FA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oDNbbGtx
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B5FF812FA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:41 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSA6xq0haPJBKcSA7xcLxk; Sat, 12 Dec 2026 19:49:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101379; bh=8HHZRgkppPZ0DJmZtY44zmydbJFokrkI2PCpIV0yMXM=;
 h=From:To:Subject:Date:MIME-Version;
 b=oDNbbGtx2s2Hx5RNsNKEJEDzbtopR6xk3dCEakdPNFF3GVzTyb0qTdPe2L3+W7NPl
 mkQ1+lg09vzF1rHzcPlXdQlqueVzR8UhJLeOatN6lExQIgxW+2NAJhMZLnQ2KmJQe3
 RfeEnXaIB1Yho1FooxTS10E2rloDSOoM2AP4drsbQtHeP9ajpyL1/1luHctCuG8BE4
 7ve3GVhhbc7nIuemukXdE2qsQs4uzIbGmmkzM0aui7NwFTW4BTAYSxxni4E7kW+SsV
 QGVBjQ6EtKwBgra1F8RPLeu2Hk6wENR+UyuSTAU74DupHWbg2e7Xz2dJlQ6cLOHp8a
 +TfBWxBNreolA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:38 +0100
Message-ID: <a84b4a174aee06b6162818f152df82f2ccf1c170.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGX1pvqM+I9mLIURi6wJQpI20cfJ0HqPO314GBdvCXW1UbNNpTiF7/eiic4hxAgcLSX/Dje3AEXlZySNNgjgBZu2R5qlSKmrK4y9bY9slUzIX2ki2Ceh
 JKrHnAls47/OjdjknHmTD04Uyu01XqWBxTy1IuGISz5E0REIXCbsH2DcvV7pS9g0D+zy/4sgstCx353zZSY4aMJLLGKGMiZ5hOf9xgZEL70z5enmUBI0nFEk
Subject: [Buildroot] [PATCH 09/12] support/testing: add qt5 runtime test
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

Run a QML file with qmlscene from qt5declarative, with the software
renderer of Qt Quick and the offscreen platform, so no OpenGL and no
display are needed. It checks JavaScript, JSON, Qt Quick items and
timers.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 support/testing/tests/package/test_qt5.py     | 40 ++++++++++++++++++
 .../test_qt5/rootfs-overlay/root/test_qt5.qml | 42 +++++++++++++++++++
 3 files changed, 84 insertions(+)
 create mode 100644 support/testing/tests/package/test_qt5.py
 create mode 100644 support/testing/tests/package/test_qt5/rootfs-overlay/root/test_qt5.qml

diff --git a/DEVELOPERS b/DEVELOPERS
index c52d3e8f33..ba6b7c9f31 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1409,6 +1409,8 @@ F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_putty.py
 F:	support/testing/tests/package/test_python_libconf.py
+F:	support/testing/tests/package/test_qt5.py
+F:	support/testing/tests/package/test_qt5/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_qt5.py b/support/testing/tests/package/test_qt5.py
new file mode 100644
index 0000000000..48d69a6ee4
--- /dev/null
+++ b/support/testing/tests/package/test_qt5.py
@@ -0,0 +1,40 @@
+import os
+
+import infra.basetest
+
+
+class TestQt5(infra.basetest.BRTest):
+    # The QML file runs with qmlscene from qt5declarative. It uses the
+    # software renderer of Qt Quick and the offscreen platform, so no
+    # OpenGL and no display are needed.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        f"""
+        BR2_PACKAGE_QT5=y
+        BR2_PACKAGE_QT5BASE_GUI=y
+        BR2_PACKAGE_QT5BASE_DEFAULT_QPA="offscreen"
+        BR2_PACKAGE_QT5DECLARATIVE=y
+        BR2_PACKAGE_QT5DECLARATIVE_QUICK=y
+        BR2_ROOTFS_OVERLAY="{infra.filepath("tests/package/test_qt5/rootfs-overlay")}"
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_4=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        ext2_file = os.path.join(self.builddir, "images", "rootfs.ext2")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-drive", f"file={ext2_file},if=scsi,format=raw"],
+                           kernel_cmdline=["rootwait", "root=/dev/sda"])
+        self.emulator.login()
+
+        # The libraries and the platform plugin are installed.
+        self.assertRunOk("ls /usr/lib/libQt5Core.so.5 /usr/lib/libQt5Gui.so.5 /usr/lib/libQt5Quick.so.5")
+        self.assertRunOk("ls /usr/lib/qt/plugins/platforms/libqoffscreen.so")
+
+        cmd = "QT_QUICK_BACKEND=software qmlscene /root/test_qt5.qml 2>&1"
+        output, exit_code = self.emulator.run(cmd, timeout=120)
+        for check in ["js", "json", "quick", "timer"]:
+            self.assertIn(f"qml: PASS {check}", output)
+        self.assertEqual(exit_code, 0, output)
diff --git a/support/testing/tests/package/test_qt5/rootfs-overlay/root/test_qt5.qml b/support/testing/tests/package/test_qt5/rootfs-overlay/root/test_qt5.qml
new file mode 100644
index 0000000000..5ff69b6142
--- /dev/null
+++ b/support/testing/tests/package/test_qt5/rootfs-overlay/root/test_qt5.qml
@@ -0,0 +1,42 @@
+import QtQuick 2.15
+import QtQuick.Window 2.15
+
+// Each check prints "PASS <name>" or "FAIL <name>". qmlscene exits
+// with 1 when a check fails, with 0 when all of them pass.
+Window {
+    id: root
+    width: 64
+    height: 64
+    visible: true
+
+    property bool failed: false
+
+    function check(name, ok) {
+        console.log((ok ? "PASS " : "FAIL ") + name)
+        if (!ok)
+            failed = true
+    }
+
+    Rectangle {
+        id: rect
+        width: 32
+        height: 16
+        color: "red"
+    }
+
+    Timer {
+        id: timer
+        interval: 100
+        onTriggered: {
+            root.check("timer", true)
+            Qt.exit(root.failed ? 1 : 0)
+        }
+    }
+
+    Component.onCompleted: {
+        check("js", [1, 2, 3].map(function(x) { return x * 2 }).join(",") === "2,4,6")
+        check("json", JSON.parse('{"a": 42}').a === 42)
+        check("quick", rect.width * rect.height === 512 && Qt.colorEqual(rect.color, "#ff0000"))
+        timer.start()
+    }
+}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
