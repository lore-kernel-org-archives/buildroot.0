Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC16606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YVDFv/cl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b299eSxL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDC1280A8C;
	Wed,  9 Dec 2026 10:57:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T1zwRiPwcpny; Wed,  9 Dec 2026 10:57:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D591802F8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796813853;
	b=hhUqRV4GO/ZVqyN3jNiCCOnEHsmgHo9Envtl+e41+sN4jkHn3BVq2g4CPQDafbowcnFV
	 fnVheKKKheqbXRhFAWCm5Gx+qxZR0ZT1H+z9qpPdnZeuzLLVeCaBj0dULoPLbihJHvE/f
	 5fDtMLJqCIh/FrhZz1Xt4bT1DZ0ZeqqyIwO4HnvKSgtEhFULwgBy+DCJxnNxXEDt0Wi3+
	 YN65F/+cwmSvuktwKvl4Muw+rZSUOPJxPHLUXZAbin/Ae5Svt5DyM+1a7t7XE9JQpobzl
	 VHjBgROZY4FNm+kXPBKDrCD8+VjBNskz1fVDP8cSGVuNFa9YqqarVOjpQqJmxOqzxng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796813853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4CpsX9a9ghtmG+8AkSBSey23X3ni7AHJoHz0do5G4Hs=;
	b=HqJHwe1Dcjd5QjqrlnDOTZk0J3491+5U9URJS+DUYbz0+RrU+QvMR4ijqMIntLR0xGRU
	 es9+NIZ1QwjL9QRa7l1lOKJGKPnXSYufSO/DwlpEUv744E1kRfUv3D1LQCvfVODrYXJ7r
	 zZM2XSFTJgJRuA045ZlyMeMa8P++z5/0LgOP0kpjqexGRc72/MmSdThok16pBIL7QsORx
	 yrN4NDzNBSBspGyADLD1NyROpviaLF31uEDzdChqvS8USOvF3IDGaSAmSpellBKAbJbYC
	 sXITYSKxmrOnYVaWbf7mRgEEWB6TVj/dOAI3u9ulS4TEpzNq7tK9jlkmm8g6CvUJFSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796813853;
	bh=4CpsX9a9ghtmG+8AkSBSey23X3ni7AHJoHz0do5G4Hs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=YVDFv/cluz7kJtLmIVFbXFXPziDi88nbZMiyK0ahPdMnX1TzKFDIMzKC8ECzBqqG+
	 LVAfpL43BXIXDtlzCd0Z46Vwk0wO2pKhRkxZ1e0G37gHZ2z2oTVExx8WreWlJIIfOe
	 7o4QilcykMLP22ityISCC3ly0gqiWGSfAWlTSjAW+ZeQ4fwYfeewyDicv6Mqw1xGvG
	 2Uj8/ke+bUXxR3ZQx3hzNL78DrwxZXxmLxWVKbvkTjo2feSB7CqjliQzy0nTPj8+h2
	 jkLT1/3tzHu18mA3WAKj2DgtY1N3FsyluaayC6qY6cK7cssycKgvlCgXUUkVWjc95t
	 AWCbuerpHcWpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D591802F8;
	Wed,  9 Dec 2026 10:57:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62D2E2BD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48C8460828
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjJF4znOVu8h for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C808D6084E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b299eSxL
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C808D6084E
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:22 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso4990135e9.0
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 02:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813841; x=1797418641; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/+CCBIg/H39K42YSdkWA+hGnS7kCPLhMAWCgIMh9LGE=;
 b=b299eSxLXb1+Btvm2M/zNGvg0gQNnqih6sW3/z/M+OGdXBZ6Au/mKZtpIRi1Ys1526
 QuGxb4YoQ+IDuJb3gzbrHP0eAtc7yUNoGq4V1yV2nBKYStWV6nVS660cuMbs33VZYGHe
 ZNWs8Pe59cowNe9WwPxqlHrMg+wj8LUGmiEI/V4TgSzbFAplkDEnwEcjay2zOqDh++bb
 b3spq9U+oCgZaTmjSI0IHaNNU9dNWXmn8u96Da/htK2t7ASW18Rqqa6LtwF80Q0O4fVz
 LUtZhmIHaRtnZEkWSpT6nfTnsSZH7g1lpzIA259nChf40t1UJdpI8abfpgun4i+I+x9A
 trmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813841; x=1797418641;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/+CCBIg/H39K42YSdkWA+hGnS7kCPLhMAWCgIMh9LGE=;
 b=X9+PADD4gqHqve0ZIK5vzwWorpGUZcJt4BnLEqf5x0vElBqPxZUT8OoJf7d+FbitJA
 wDWXU1vwLCcrwyYNCxV7N0bC/rl4Cv8Xzr3+2XylOUgoCcHX9ZsuHwz8IX3/K0IPjHyD
 ErQR5APvUXf6QZaAU62ypu4/dN7DLrWt6fvxp/xPl02skKGczGPeeiLHMupRAp3h1kb7
 ZkTy8lQOSWJ3GNAnKacVJbAH8J+Dl7uBeO/pWE+BE7aIQLJ5zdilC4NfOLXK0X03NH4a
 xvVXbDmIFtxz94wbI2y5xfuhA0AeGY0hCOBdbYUBdEQMK+P1oUdDvLw8e6T/A9gNdTj2
 iMpw==
X-Gm-Message-State: APuU4Z+Yr9OxceezwqoTYzt2ktKeY0W9yxy/dkRS1G3hTIihJMRZku2w
 +RBhoWdbo30NZ74ZQnwE0t59qrRuDwla4X/L7XhaLpyfN7qED6sw1XdO9s0nrS+APfM=
X-Gm-Gg: AZFdTZdXF0ppvWqvBbeiCFQqUfNiJHvkX7dOPta0wlFAKCrBFXwLfVFTcQThgsBerC4
 8ziu6hBrnnIXGw5B6jT2tczySxZJHuI8DtOyu8ywapqQYLNlqUeUZBGSkLeqoFXRpu7JWaGFHH1
 Ee1kOA4mxW6McRb0kgJvu4IhhghRAMRECDXrmoVhBqJvQPuinXimc3c/IaW/aCjN47EjOlqZuS/
 TkyydKOkPaucAlt8X5uZiVj0ucbB74uO1htn1jn+Egz2ZTNALytJqpenYwaJuSTEI/Fbu1W2o8n
 4UlPmk+xYO683TRXc4DEqXKl4RJC68kJNrJO40JSq0j0A0kZiWHtzO1w7GikG6bNd1IL0yWghR4
 5WoOcBtyBXNR7LPlK7CVyRYpaF1Ce5yVnxR9w8RjHZAv2Fd/1Q5Wgs6VrhR2xzMRNGmv74fv7Dv
 6BvBEqRGJ7VmG6Zh4c8Hx6pabSN+udWFFtyH4WzKqUjrDzWxTlIA+CmJg9tDbX4DROEtWC1r7Th
 pe1sVhlKdiVy7E8WciZXlA5xCjK/233QgiXwGlXL0qsjbRzuk54VZbnSKr6GIaeiB9wN2wrjPXX
 iOSU9v+xRcNZBkCC++Iww9F0vV7Ujf/hg68DnFVZ9Cp60lVa6ISx
X-Received: by 2002:a05:600c:8718:b0:4bb:875b:f23f with SMTP id
 5b1f17b1804b1-4bc0ed406fcmr40311535e9.33.1796813840552; 
 Wed, 09 Dec 2026 02:57:20 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm42066875e9.5.2026.12.09.02.57.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:57:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 11:57:11 +0100
Message-ID: <20261209105712.154171-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
References: <20261116213612.873856-1-angelo.compagnucci@gmail.com>
 <20261209105712.154171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v6 5/5] support/testing: add python-matplotlib
 runtime test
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test uses the same configuration as the python-pyside6 test: Qt6
with the offscreen platform, on an Aarch64 machine. It checks two
backends of matplotlib:

- Agg, the default one, which draws to PNG and SVG files;
- QtAgg, the Qt backend, which must find the PySide6 bindings.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v5 -> v6:
  - No change

Changes v4 -> v5:
  - New patch: a runtime test of matplotlib with Qt6, based on the
    python-pyside6 test. It was already in the second v4, sent by
    mistake

 DEVELOPERS                                    |  2 +
 .../tests/package/sample_python_matplotlib.py | 39 +++++++++++++++
 .../tests/package/test_python_matplotlib.py   | 48 +++++++++++++++++++
 3 files changed, 89 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_matplotlib.py
 create mode 100644 support/testing/tests/package/test_python_matplotlib.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 4cf5ce24f4..68806a0666 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -270,7 +270,9 @@ F:	package/sshguard/
 F:	package/sunwait/
 F:	package/sysdig/
 F:	package/uthash/
+F:	support/testing/tests/package/sample_python_matplotlib.py
 F:	support/testing/tests/package/sample_python_pyside6.py
+F:	support/testing/tests/package/test_python_matplotlib.py
 F:	support/testing/tests/package/test_python_pyside6.py
 F:	support/testing/tests/package/test_qt6.py
 F:	support/testing/tests/package/test_qt6/
diff --git a/support/testing/tests/package/sample_python_matplotlib.py b/support/testing/tests/package/sample_python_matplotlib.py
new file mode 100644
index 0000000000..beb84da680
--- /dev/null
+++ b/support/testing/tests/package/sample_python_matplotlib.py
@@ -0,0 +1,39 @@
+import os
+
+import matplotlib
+
+
+def plot(name):
+    import matplotlib.pyplot as plt
+    fig, ax = plt.subplots()
+    ax.plot([1, 2, 3], [1, 4, 9])
+    fig.canvas.draw()
+    fig.savefig(name)
+    assert os.path.getsize(name) > 0
+    return fig
+
+
+def test_agg():
+    # The default backend, with no display
+    matplotlib.use("Agg")
+    fig = plot("/tmp/plot.png")
+    assert type(fig.canvas).__name__ == "FigureCanvasAgg"
+    plot("/tmp/plot.svg")
+
+
+def test_qtagg():
+    # Without DISPLAY, matplotlib takes the system for headless, and
+    # refuses the Qt backend. With a QApplication running, it accepts it.
+    from PySide6.QtWidgets import QApplication
+    app = QApplication([])
+    matplotlib.use("QtAgg")
+    from matplotlib.backends.qt_compat import QT_API
+    assert QT_API == "PySide6"
+    fig = plot("/tmp/plot-qt.png")
+    assert type(fig.canvas).__name__ == "FigureCanvasQTAgg"
+    QApplication.shutdown(app)
+
+
+if __name__ == "__main__":
+    test_agg()
+    test_qtagg()
diff --git a/support/testing/tests/package/test_python_matplotlib.py b/support/testing/tests/package/test_python_matplotlib.py
new file mode 100644
index 0000000000..de07c1975b
--- /dev/null
+++ b/support/testing/tests/package/test_python_matplotlib.py
@@ -0,0 +1,48 @@
+import os
+
+from tests.package.test_python import TestPythonPackageBase
+
+
+# gitlab-runner: 2xlarge
+class TestPythonPy3MatplotlibQt6(TestPythonPackageBase):
+    __test__ = True
+    # The same configuration as the python-pyside6 test:
+    # - Aarch64, to have more than 256 MB of memory;
+    # - an ext4 root filesystem on a virtio disk, not a cpio initrd.
+    #   The image is big, and this saves memory.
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
+        BR2_PACKAGE_MESA3D=y
+        BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SOFTPIPE=y
+        BR2_PACKAGE_MESA3D_OPENGL_EGL=y
+        BR2_PACKAGE_MESA3D_OPENGL_ES=y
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
+    sample_scripts = ["tests/package/sample_python_matplotlib.py"]
+    timeout = 60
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
