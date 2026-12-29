Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98253606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l9FReHrF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyGrMyb4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7625A606C7;
	Tue, 29 Dec 2026 14:23:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jZsEz2m98bes; Tue, 29 Dec 2026 14:23:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 69B2D606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554198;
	b=HcSMZ1go7cebXXjjeqZ9TzD3wtjCUvoA6ohI1Z2qf6zLCIwp6suEBkjLl7VonCcsHhCp
	 f8a3JAxgKQU7y5r8ysP7Rnl3eLqqEGm3yXbEKK9JcgFsASWXg7Ycex6ZSTv+czKCJjK5n
	 0j+Q3pGkwzfxjOSnHURUncWRrpJntWokd1WWDe66Bjyd/Cuvl4f+evbONbQqXTrTxjOv1
	 A6KZJXbvFKzdDmQwnvUHOXBWhDNJE783Ucs+RS7iXQ+71UlGDcD62teAsmcOqf7yEQFNG
	 VCbf3pf1rR8UIVfe8QeWLY8v6NhedeuUG2zRGMhVn827gk7nHgwP/vOUjJffkA+LZmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1O6AX5VvCHBGoxzzDt/JGCERCHtNfd70E4d/A4aA318=;
	b=X6aqqJOjXD242lm7EieyGN1eN0Ij5gVKFdzY9IiQig4tNzYFxSsyXSBJolCr/007egcR
	 TRKdKAAriGjJcDlhO0mN68kByLcDByjB7Q9zSdOtjiLygWahzVj3IKNysQ4AHi0ymRENm
	 SDWxYfO7Xtw2Da4e+9YMhJlqnn5wc6eh3NO/6tdgFnFxAOvEKG9djGIeP7IJckdbfTq67
	 wA7g3Buliv1xLLg6sSDk/maVRQXXh1a8uWwDgQN8Eg2VqFmGSi9gsWRIlp21kxIPQWW2/
	 g9Bwbw3SYsQJOCTAHlaKmzipBz2+nZD0Ry4g9KLgcaCFHANfWJjwIt9DMktN4JMStXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554198;
	bh=1O6AX5VvCHBGoxzzDt/JGCERCHtNfd70E4d/A4aA318=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=l9FReHrFRAMGkw/wKlsXUHz9nsaZrc6MCoTEbemsybpQ1HrsjCf6pKetcRoNVe6XB
	 rB+fqlmze0VggtYrIuvc46r439IZ8lEpYENG4kBtz40F2P2xP+orabZ5MptHCDuKJb
	 GdfrOmU0oVog9kzdC6TtkMwenR9ueVnhJ7pGiZEKyr9gXUWdjl+ifOfJEDxR40zn3Y
	 j17P+OmwG9O/zMJTvVk3Sen/R8ZrCZwiDi2ne7KtpCf01/tbXyfZn2axG/W/23OR0p
	 JghTziSXwcE7p4clMUZ6rKLRbRIY0b8rGloiPSRTpUchnVDHR0fsFBa3SVO+WFdqKi
	 UTgRv5ARtBltA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69B2D606CA;
	Tue, 29 Dec 2026 14:23:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 651B92A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5471C80C77
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nyGTf8jKA7ZV for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9126580C75
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jyGrMyb4
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9126580C75
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:07 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so42913465e9.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554185; x=1799158985; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qQSLUy4aFT4SiRm9q/gvoKNx9l2E0ai5oYV5TRJ43Gw=;
 b=jyGrMyb44Y5vQoMV28F18lvrl5b6EBVvnptS0SEe3TDivU+4heJMsmHI015yifqEr7
 NQE410+83hdUPtheKtAKiwNfcLuc2lajlzXYh1Zb/AM3rOwRXE/kanKctbgJYbfXl3jj
 GC18a8l6cFkocUqqZHmsLUyK98ob0EGh45eAEWBgpEA7MnwL0MgnaiQiLxAJSfhJBkaB
 BQCCBuiiCBKlh0E5Fowb+YeLlhu1uSBwzo0h0N9xZ2EQl/BiglvxkAg03X6JdxmOwPzF
 1E/bX4l9l0J20mUhDGVxvK5uEWn1FhnC5mEYBz4SD7lWBlpij2U6HzlBQaecvbuhWAJ4
 zNfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554185; x=1799158985;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qQSLUy4aFT4SiRm9q/gvoKNx9l2E0ai5oYV5TRJ43Gw=;
 b=hpluZC6nB13o9moODRoFlgBX2kI+k4DVz/P693IQLvhUSwYB+wRm/b5i/X2l2HxoSX
 vEBvWDQSztKel4jGtbiHAqfZlORR6yBKj3PFVTOdAdE7nTNRqZVC2Ae/Xm/Gd+rd8lKK
 Rg8LXjK10dHifoKEKG5NlEsmGQFDThDwejGMCaZyGrw0fK26Xyx86zqyvzWtgVmbI/g3
 EZ2PW2kvZKwztTFDlxA5yeI9dXnZWfgPdRzcUNzKsMxtKZTPI0TPkPGJVVz4zdZBQFbS
 +FeCYKTzTq1qYFa8xFFnK1PY/Bz5aY7RddZlNhH6ysrp7xC8QPb1tBlGBYkteOnlQKe6
 dwew==
X-Gm-Message-State: AB4q+uEGpJF61v/LtEUq5uX24xr0BI9xHYikKk/5YQg+nTVxK+22aDvT
 J1aQg2nlSbR/zDIqYYbUivGemklH4xWlwbFfi60n8I/7onT/ltqIS1DB3cidP9X5
X-Gm-Gg: AZFdTZfbFw6iFG0JN68UB5nqTy2yl0Tn5IQN2ysIB9565/zzh6AoJSXTWpHwJnkIhO2
 GwQJ5/S5XQHtGasH+CX04hF4aHgQy8hYQVxKr2Ah3CVlxJRyogXFFxNB52xjm+1f0LlzwW37078
 KBjV1R6WQNU711HXvubZzM/LUmUBCC4zmhzrZ9w2pcP2yz6QG3nbGWUcg6xJ+otq512tePuB/Cs
 j6K7hglHE6ED0rTDm6EbihkzACCMba2k4f0iMT1s847I7gByZg9GbQSZzfD4JJ9ajAV53xTU74L
 MecWeNXw29wt2Oi/XN5Hg9yBH4BG7nJ3of38ejXZSNaa6mesllZaBX8HdjdvrY/aGZwTFjXHuxN
 koeTcx36k9YingLgV0+V0VdyOa+F6xeS2D6BVcz4rfS+HzFI1wHVTLZYMspUy/MwKwLiRuMptXo
 KVo+wDy1r+53naNuh4dcce9JmPmLbY6JnwbPqln8vlHIpzcwMY8DktmdKDV2BUEv4XecnE14gFY
 xItj3VvBsdxlx1p8tnapi7CPRxnylFyVIEUuuq1fZEoRrUOiHpvvwDrJoUKv4w8m5+nUedrPXmE
 efPErHLCctj25fDgo0t/UA/oZSnZCkg3+q/SqYaUl2wZcsbczH6fopo02X86fOTDeC8pkzl/
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr366434555e9.12.1798554185481; 
 Tue, 29 Dec 2026 06:23:05 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.23.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:23:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:50 +0100
Message-ID: <20261229142250.562226-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 6/6] support/testing: add python-matplotlib
 Qt6 runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test draws a plot with QtAgg, the Qt backend of matplotlib. It
checks that matplotlib uses the PySide6 bindings.

Qt6 is built without OpenGL, and runs with the offscreen platform
plugin. So the test needs no display.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v7 -> v8:
  - Test only the Qt6 display. The test without Qt is now a separate
    patch [Thomas Petazzoni]
  - Build Qt6 without OpenGL

Changes v6 -> v7:
  - Raise the timeout to 120 seconds. On the first run, matplotlib
    builds its font cache, and on a loaded host the script takes more
    than 60 seconds
  - The test needs "package/python-matplotlib: bump to version
    3.11.2", sent in a separate series

Changes v5 -> v6:
  - No change

Changes v4 -> v5:
  - New patch: a runtime test of matplotlib with Qt6, based on the
    python-pyside6 test. It was already in the second v4, sent by
    mistake

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261210151112.2421995-6-angelo.compagnucci@gmail.com/

 DEVELOPERS                                         |  1 +
 .../tests/package/sample_python_matplotlib_qt6.py  | 24 +++++++++++++
 .../tests/package/test_python_matplotlib.py        | 41 ++++++++++++++++++++++
 3 files changed, 66 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 9565b850d4..900221c5ce 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -282,6 +282,7 @@ F:	package/sysdig/
 F:	package/uthash/
 F:	support/misc/Vagrantfile
 F:	support/testing/tests/package/sample_python_matplotlib.py
+F:	support/testing/tests/package/sample_python_matplotlib_qt6.py
 F:	support/testing/tests/package/sample_python_pyside6.py
 F:	support/testing/tests/package/test_python_matplotlib.py
 F:	support/testing/tests/package/test_python_pyside6.py
diff --git a/support/testing/tests/package/sample_python_matplotlib_qt6.py b/support/testing/tests/package/sample_python_matplotlib_qt6.py
new file mode 100644
index 0000000000..1822c3d634
--- /dev/null
+++ b/support/testing/tests/package/sample_python_matplotlib_qt6.py
@@ -0,0 +1,24 @@
+import os
+
+import matplotlib
+from PySide6.QtWidgets import QApplication
+
+# The test has no X11 or Wayland display: Qt draws with its "offscreen"
+# platform. When matplotlib finds no display, it refuses to load a Qt
+# backend, unless a QApplication already exists. So create it first.
+app = QApplication([])
+matplotlib.use("QtAgg")
+
+import matplotlib.pyplot as plt  # noqa: E402
+from matplotlib.backends.qt_compat import QT_API  # noqa: E402
+
+assert QT_API == "PySide6"
+
+fig, ax = plt.subplots()
+ax.plot([1, 2, 3], [1, 4, 9])
+assert type(fig.canvas).__name__ == "FigureCanvasQTAgg"
+fig.canvas.draw()
+fig.savefig("/tmp/plot.png")
+assert os.path.getsize("/tmp/plot.png") > 0
+
+QApplication.shutdown(app)
diff --git a/support/testing/tests/package/test_python_matplotlib.py b/support/testing/tests/package/test_python_matplotlib.py
index 4a9fa01ea8..6ccd3800ee 100644
--- a/support/testing/tests/package/test_python_matplotlib.py
+++ b/support/testing/tests/package/test_python_matplotlib.py
@@ -29,3 +29,44 @@ class TestPythonPy3Matplotlib(TestPythonPackageBase):
                            options=["-drive", f"file={ext2_file},if=scsi,format=raw"],
                            kernel_cmdline=["rootwait", "root=/dev/sda"])
         self.emulator.login()
+
+
+# gitlab-runner: 2xlarge
+class TestPythonPy3MatplotlibQt6(TestPythonPackageBase):
+    __test__ = True
+    # Aarch64, to have more than 256 MB of memory. An ext4 root
+    # filesystem on a virtio disk, not a cpio initrd: the image is big,
+    # and this saves memory.
+    config = \
+        """
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.1.81"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_PACKAGE_QT6=y
+        BR2_PACKAGE_QT6BASE_DEFAULT_QPA="offscreen"
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_MATPLOTLIB=y
+        BR2_PACKAGE_PYTHON_MATPLOTLIB_QT=y
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_4=y
+        BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+    sample_scripts = ["tests/package/sample_python_matplotlib_qt6.py"]
+    # On the first run, matplotlib builds its font cache.
+    timeout = 120
+
+    def login(self):
+        drive = os.path.join(self.builddir, "images", "rootfs.ext4")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kern,
+                           kernel_cmdline=["root=/dev/vda console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57", "-m", "512M",
+                                    "-drive", f"file={drive},if=virtio,format=raw"])
+        self.emulator.login()
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
