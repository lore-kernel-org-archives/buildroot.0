Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EA5606A329
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OZDMDyzM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqIyI6EE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F39E40BB6;
	Thu, 10 Dec 2026 15:11:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MsI76AYSf67c; Thu, 10 Dec 2026 15:11:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EC48940BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915488;
	b=dE/E9lcU58J8l0r4wZ2qS/THyF7gv7cZB24WE2d1D9gmPcd6W6f6EhIDMHRuehqWdDbo
	 UTXc3C8+ud+mfMcnMwVs/lepcI5ArgYA0vM9lqI5UENQMkzTS/MhOmvPtqMqkKOXf8gHB
	 26wz1BUqayzTw9GnW7c5A9txbHvnZKxhlB/Q/4AxeZ/r8HuW4Cw5/W8Va6JHCQbfTmMQR
	 3u+zav6VUvfQZ9/Lim+T0/Bgx5cWyNfdk1NA2a0Ruyz6mBC54I+Lh0qwRZvY+cqKa5pQ6
	 XhqPCDIFZLcfyJV9x8T9lFyW89liEMhNPSdDyro/6ZtTNzS29mm11QQ/ekDAlRyAtlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nVpc6/LAetxn/O2+gaXMkYiyxIgbZBwRfsRtePP5afs=;
	b=McUmK7j/z50FohknAT4BfHqOaCzxSOhR+NNtapzNsQn03IE+yWLz05Aeucpr3kGjOdk+
	 oTGX43mEznKrRfWqR3qsTIDRYpHgzvScy+gkk4jmv3ecEeVtIPgYPKIf0qIXZjnAwZL4H
	 VAqgrHZHGbjgBxPdH2FIJoRCht4LFZK7m1/xTmRJx+tFQTNuQg9qUEkewfpR+2YjQXPog
	 DogxVB1LdR/qg7KgIG4S+xqAVXAK+TyWIHIWyqxjln/eLHMa8H4Lth9wrkJ7fwT/cQtWo
	 XHevQjxMNfvAJ5nGPkarITTcNlgXzwcSwa+44uIrDKuJNkVHNWsLFhLr6iOSmJ2pv4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915488;
	bh=nVpc6/LAetxn/O2+gaXMkYiyxIgbZBwRfsRtePP5afs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=OZDMDyzMLg3iUTZm2dBhDFyFQnyvy/s2YldseYeAHWucenQ33sopbIliEftEwEpTn
	 aeGwv/Pb4I12E4OQpqg/+uW4P6jbkvWSuqNLKU9d5YniT+zzGp3xQnf7fDQYHmU1Xx
	 AjQ0QYgebTwVmH8iuJKNnuCCf/ZzbBu1zU6AR/OY3kY0u1cFuemXv+n0rEZUh5OlCS
	 lLF3zbnJg1qwEpqNplwCr7Ce46cpt8mZXBsVJfA31NC0CUkBdbccDWC93A3WirZEXj
	 32wuxoK84EOt+r5k6THFJV76qruT83znC5CuCE9GwLPqi/VESyZA9pSE+yseZR1Lrk
	 1G8H8vr2Xcv4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC48940BC4;
	Thu, 10 Dec 2026 15:11:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4661B426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4457F60AA4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C_5DuHWrKgKU for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 30ABD60A9C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bqIyI6EE
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 30ABD60A9C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so11887105e9.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915481; x=1797520281; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BBnG4jdfJqppayAqsWFRtiuEwzWsiymlE3KuXPJT1EA=;
 b=bqIyI6EE+weAK5BDLEzZrKv9ClJykvKmDNHFUjXRv8gZ57ZX2y5UTc+AHSQhh3ceZR
 GOMqUfb8aA9RgfeWNqJ4hJQF419QlMOjcGpYa+PDlwq0A3gk6zaJcHeLB+B/MMUZ22pW
 SYl/DcK4i+UViMMdBGrvxCG+mmLh+AXSZFzMUyp9Wo+2fNwHWTmCEU50xmLFDn87fbAK
 mWwfciac90VsfMAfSGR5APZ6F02rglPRP7diZZ3K/CMoBKZL02Sd09f1NMmmSiCp/Vhs
 /xtyLAC4rX7yjwgWquxdNMC3/bE1cVlNU8jQsFGcYcyV/24Q4by4tyThkUk2FBccSCym
 LRTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915481; x=1797520281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BBnG4jdfJqppayAqsWFRtiuEwzWsiymlE3KuXPJT1EA=;
 b=oV0zSVz5N1AiSNb2BJbRRR68y3om6wOwZcdBRCADkq/nZaJ6olWIiU+h3C6BaE8cEG
 Dr4kq++ZtQ2VI/KZLlpJCF/1/aRkbHwNJfj6dbsRrSWSd4y4WBq0rNO6XiRPggCOgQLv
 oXT/Up4PnxI2yTGsd91ub6JL1XpluV45t6MOWUHMI6ltAfaCjGWNpCKNkZMqxgMDs0un
 ziZaUBDSIulBxnM8c1Rpvty9jbCsldNp7X2PbBa0v07Lx3BAx4oJ4i7NhJRnNGH/3tqi
 7tjOm1Pl6rKjSbVrcpnIDXn7K+G/6Md+aQbRgKJ8M9kheLxHzHBtDnbruaekhCAKlE4S
 ifNw==
X-Gm-Message-State: APuU4Z8uPS8BJwrhUP8D4J0B/k0O/prjBTvrPMQwTFdTHZd8x9gKVAWB
 ffWRXHdOBYRghfw6XHIhpklERY3kfLXdVKPI+tdkMwj8m0ZdPbowQpCYjF29V7Yq+pg=
X-Gm-Gg: AZFdTZekBDljaF/GdGd0w/bxF7CQo+WfPwowJ4vMPFlkDbCKUXE5tszSykrX/UKwkKo
 xmcEWgYnj9UsyEGrddKw8YpHqizoh0BCmlitKMWgYgLd8d9UN/GmHJLAKqJiCTJg99G2zJJJxzS
 p6MV4cdfq2reTtznmZANeW6GVTkx3ynqWGoSRUNWtMUWx7W0KJio91Blvuft6dcrEUJ0YxssZ2o
 uxxFgPbJTcylzanUbrsrlbkw8vieaOlTLqBSXjsCe5E7CKCX9SyDpSKIY162UOt9DcyJdzgGXUj
 GBAkeG7wMRI0ld1f+SeYNGEc0j1yPZM2QRKcATHsQzwfEWa7BF4zQ+zv/lcoIl5BmjIJQLT9mnH
 EdedUOVQr3zS3fBhUDrGcH6ITUXd6b58oHwk2PZ/EF1mIVKTo0irFSK8KZOq05cAK/gF0Qb3Qtr
 oGaCyq6FryEP7KMZnKBa6scVv7EQZMIfOgbqxpwoYaaD+HVCG4xNXYZHTjiUCQdpRDiN9YU37xl
 ahI33O1ecTHA5XJz4GZr6hx9B/VUpJkY5076KrQMbSgRs3wJEOgul86iHYJi26xwPKxlFNt/vaN
 9w4jRCVjgplX7nLVOcHCox7Cb5Tlt/Wy9UlHyrbFBmJfIiHgoyzDSY7G169HcbaP/uQxRGDr
X-Received: by 2002:a05:600c:a46:b0:4a7:76fa:87e9 with SMTP id
 5b1f17b1804b1-4bc0ed2911amr117457695e9.21.1796915481166; 
 Thu, 10 Dec 2026 07:11:21 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm63857315e9.14.2026.12.10.07.11.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:11:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:11:12 +0100
Message-ID: <20261210151112.2421995-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v7 5/5] support/testing: add python-matplotlib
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test uses the same configuration as the python-pyside6 test: Qt6
with the offscreen platform, on an Aarch64 machine. It checks two
backends of matplotlib:

- Agg, the default one, which draws to PNG and SVG files;
- QtAgg, the Qt backend, which must find the PySide6 bindings.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 DEVELOPERS                                    |  2 +
 .../tests/package/sample_python_matplotlib.py | 39 +++++++++++++++
 .../tests/package/test_python_matplotlib.py   | 48 +++++++++++++++++++
 3 files changed, 89 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_matplotlib.py
 create mode 100644 support/testing/tests/package/test_python_matplotlib.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 29d7e54b10..4ecdc4286c 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -272,7 +272,9 @@ F:	package/sshguard/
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
index 0000000000..dcda162843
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
