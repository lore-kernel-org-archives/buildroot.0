Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F43606A323
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 13:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=osmo26/o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WcuSb8kb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EFF641071;
	Thu, 17 Dec 2026 13:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JbYNpz94anca; Thu, 17 Dec 2026 13:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43F33410A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513688;
	b=gsUj1rgrwO8ZS02ZURVja0tT5ktrngoAliRBBKlczcgWesol08tdNPYW/zG77TNB+plO
	 XYpmr1eJCcxVIf2pRxOuhup5Q6R5x2RxRkWIiWjnFyLQbNExc64Ku5XRd7mqozsnGUa2z
	 S9iLVLllkqfX5zuW1dSsi6tycnaKpMEuqtLXzfvdqHYLTMc3m6LHRXOiN+0WFqBUpOGxf
	 5ByWGIWmgML0Rssb9n06wSoRcsKgH3/J6SSVDOgdpYO2aSGa6lxrsieBLneAkXempW0ZL
	 haMceOwgmyQG94wr+igcKJo3C0yWbJyVhnRdLuhX77p/XzClLLTQ9rLzAh5RbyF/iCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NlPKOjKTJHMceBawlR5vbogsxtZJ/YbKF6nzONGbmDY=;
	b=WQTCQ28jVfsJikQPfb2P4FoKrcVoKFS+EuF96Qm0RTMAxY2jE3U9srOwk5bPNyeehZnW
	 qsLBJD4bAlGxuJxAGWtUUaL+yZ0MmiZdX5swcN8FXd+SaHJ/uFlZVTaXav3qc6IfQv8Ms
	 tpDqBQK+v/s1t6PCmBMY+nh1CzvzXrSCHqChMwghm0KqJ/fqaE9zz8zAZwu2ACLTgAvD3
	 czGeovQiJze4ghZqRgiQO6b3/MuUA6su6irGsD8iCg9YrbWVxRixA3UnXH6WY8BmgAbjv
	 IZilUXl8S5ywyloGk5hfCuSL8HHDA/xmjoR/20Zv2lMIPLpKfTodlc5rJJCdHNASw+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797513688;
	bh=NlPKOjKTJHMceBawlR5vbogsxtZJ/YbKF6nzONGbmDY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=osmo26/odn/azBmCn2YRqE10n3lg7onAxYQo5NakxNYRTI49XdQdErs5BOYsGUTYO
	 sn1g/+zmuXHN9VM/CpZF8qrewYMEJ9FylOvB6l+nTXS6z0sbTL3Dx/6ZL9gmrbi+vY
	 wGMLzJtiStMlVLy8rZpMYGmuGTtOB54paZAOQbJC5+nPdveT2OIkv/d3HvMAZf+aFt
	 c4S5VaA5KFY3OnTcmHldyzvnISzpGs6p1U/ECVSByyQvnKg2s9PHtcAUoCA/Mb+nmI
	 D5rE9aAFAMljySgtH+Ox97maoPhZqWGek27/LfZJusiPf7NmlYXi+i2S+68A+Q0i/L
	 9uPze4rw5qVhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43F33410A2;
	Thu, 17 Dec 2026 13:21:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A080C105
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 926F760F33
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nQ59Z7SMCKza for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 13:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7EF4260AE3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WcuSb8kb
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7EF4260AE3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 13:21:23 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so7337215e9.2
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 05:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797513682; x=1798118482; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zRjpLrz84LOO7CHBlplvANHVpGHeGbF9yBTl23uPXfA=;
 b=WcuSb8kbCFBFHjeRQyTNgGzWiXC1yLSfx/rENAnu7xNCu54KyBdMFWX0PPljIiqMuJ
 7Glv/h383pY83cLKhsfryaddpsdljhN3DQ5Zqo+KbxslmyJM4RsoTFAmff15JW1gpqTB
 k2ozF1f/V49hSJSBWy6eL/EW+7godq+xsUyetKeGw3paJ+lVMntoRdojwgduio8tkUUA
 8i9fAX0WRYAUL9FFRxTSYCkgyPdASNzxVojyny2tZdOGWxH/X89MwnIhJXCYxUf2J3AD
 QpF/Blx5RauQIFuHSmlKe/qU+/hB7YTATXqBslbpyicIkeJm1PDj+ndvGAVqIlGRm16d
 9PCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513682; x=1798118482;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zRjpLrz84LOO7CHBlplvANHVpGHeGbF9yBTl23uPXfA=;
 b=A2IElQjRdm0QgBhaLLaacm1xAF0C98r5ej0qneVF1i42nih/5lU+1h2U5hPzb1H0oM
 oeV0lv+4R3wA+50E5cAOodrAsc+UfRJcEmNOYAFKzq2PiVnF+ICiLoFevRqtg8/DXnsN
 ReRfqaYunbDDdjQXEbhZmk4FeOQG8qurdDAoJXAysozYzQEho5V7G4B+fqVbVvHPcZnT
 8t74PSTXP17NtglldzZJshnsHCALvKh+DokVwj7gIbUcrXJ75ofzfO9Jg6dTAdQww14q
 QSQiq8yTmXK1HDmrsqlhCw4BqAuiScdD7WRLlA2D/0tpSFEGb10+Xxj4S2jPHu8a+sXA
 ShgQ==
X-Gm-Message-State: AB4q+uERa7hNlDbN8U9TKbxMt7HtukIBM1zhIH6+L0Y2c+EN430NfdhC
 9jk9QCOckJJBFRM/KrRfPGNEjoHQc0lmvRJBEkNybSjQOBiB2OTmLU1jrIwB7BDc
X-Gm-Gg: AZFdTZfbrFyusoiLoKVNZszGSkfUZvjyNxka4/YXhjHBPpBqPAh5NfF3Hl8PwY1aSGO
 f0Khc0AQVc8gwcchh1Gj97MwUhOE45dh6MQjVdGjQNkOyRUwwybryiKfQyiFCwfuhBSSlpO84QJ
 izpfteEfETApKSafyzSn/AU0Yrc88wyQP3Q9pro6+OWGSyr6KYJxN39pr893OUb+fIepjl3nUUc
 BtqPouj6AESjGL5nbMI4RkxgzkqV0z5JX9Nx/Vexa1iDTqvWFAloqrmob0Iat/heI5VqC8/f1XQ
 2rz5tFxp+0dR1zAG+gOq1Er8v9ni7OhBWMftedxG1ipVXDkjs3HbKwdAM8KKyDqOeCOdK+OL3yA
 MG40p2iZL2Ol6fMsmBBKR6LxmIvG6vEi5Z+XUVDxC/DTm617TtCQjfBpU54G/7cP8Mf1nS2ZS11
 6nqkt0SNiHTnKi3IZYuebAm0647YhQxt0lnUC9rnXiY3glMPd+8HtWUavGUHo85NVpbd69kzMZs
 JWU/YIhl164AI0UjZfS9r99zFeoKOAyRbSgl9blCk6aghPoxKH4epqMQppktnDVhF8h0EkUvBHb
 Jyf9C++bmi6fLHme6+AQxkzbAJ6YLG7IpMAPJUgB+ncZjlI1gexPsvEV7mGHg8rQnMVpRDjTgvJ
 PwQRsD9Uv1sw4zMGIMw==
X-Received: by 2002:a05:600c:5544:b0:4bd:a21f:745b with SMTP id
 5b1f17b1804b1-4bda21f7565mr8003605e9.15.1797513681679; 
 Thu, 17 Dec 2026 05:21:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283edsm11846446f8f.42.2026.12.17.05.21.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:21:21 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Thu, 17 Dec 2026 14:21:18 +0100
Message-ID: <20261217132118.3887587-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217132118.3887587-1-angelo.compagnucci@gmail.com>
References: <20261217132118.3887587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/3] support/testing: add runtime tests for
 the /etc overlayfs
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the /etc overlayfs with the busybox, sysvinit and systemd init
systems, with a read-only ext4 root filesystem and a second ext4 disk
as the persistent device: the original init runs as PID 1, /etc is an
overlay whose changes are stored on the persistent device and survive
a reboot, and the original /etc is exposed read-only. Also check that
the system still boots, with a read-only /etc, without the persistent
device.

The kernel configuration disables overlayfs, to check that the option
enables it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- rebased on master (DEVELOPERS conflict)

 DEVELOPERS                                    |   1 +
 .../testing/tests/init/test_overlayfs_etc.py  | 128 ++++++++++++++++++
 .../linux-no-overlayfs.fragment               |   2 +
 3 files changed, 131 insertions(+)
 create mode 100644 support/testing/tests/init/test_overlayfs_etc.py
 create mode 100644 support/testing/tests/init/test_overlayfs_etc/linux-no-overlayfs.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 26544d7bce..ff29b77f70 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -270,6 +270,7 @@ F:	package/sshguard/
 F:	package/sunwait/
 F:	package/sysdig/
 F:	package/uthash/
+F:	support/testing/tests/init/test_overlayfs_etc.py
 F:	support/testing/tests/package/test_qt6.py
 F:	support/testing/tests/package/test_qt6/
 
diff --git a/support/testing/tests/init/test_overlayfs_etc.py b/support/testing/tests/init/test_overlayfs_etc.py
new file mode 100644
index 0000000000..7b258c8793
--- /dev/null
+++ b/support/testing/tests/init/test_overlayfs_etc.py
@@ -0,0 +1,128 @@
+import os
+import subprocess
+
+import infra.basetest
+
+
+class InitSystemOverlayfsEtcBase(infra.basetest.BRTest):
+    # The kernel fragment disables overlayfs, to check that
+    # BR2_ROOTFS_OVERLAYFS_ETC enables it.
+    kern_frag = infra.filepath(
+        "tests/init/test_overlayfs_etc/linux-no-overlayfs.fragment")
+    config = \
+        f"""
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        # BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW is not set
+        BR2_ROOTFS_OVERLAYFS_ETC=y
+        BR2_ROOTFS_OVERLAYFS_ETC_DEVICE="/dev/vdb"
+        BR2_ROOTFS_OVERLAYFS_ETC_EXPOSE_LOWER=y
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.60"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{kern_frag}"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_4=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def create_data_disk(self):
+        disk = os.path.join(self.builddir, "images", "data.ext4")
+        subprocess.check_call(
+            ["dd", "if=/dev/zero", f"of={disk}", "bs=1M", "count=32"],
+            stdout=self.emulator.logfile, stderr=self.emulator.logfile)
+        mkfs = os.path.join(self.builddir, "host", "sbin", "mkfs.ext4")
+        subprocess.check_call(
+            [mkfs, "-F", "-q", disk],
+            stdout=self.emulator.logfile, stderr=self.emulator.logfile)
+        return disk
+
+    def boot(self, data_disk):
+        rootfs = os.path.join(self.builddir, "images", "rootfs.ext2")
+        kernel = os.path.join(self.builddir, "images", "Image")
+        options = ["-M", "virt", "-cpu", "cortex-a57", "-m", "256M",
+                   "-drive", f"file={rootfs},if=virtio,format=raw"]
+        if data_disk:
+            options += ["-drive", f"file={data_disk},if=virtio,format=raw"]
+        self.emulator.boot(arch="aarch64",
+                           kernel=kernel,
+                           kernel_cmdline=["root=/dev/vda", "ro", "rootwait",
+                                           "console=ttyAMA0"],
+                           options=options)
+        self.emulator.login()
+
+    def check_common(self):
+        # The original init runs as PID 1, after the pre-init
+        self.assertRunOk("cmp /proc/1/exe /usr/libexec/overlayfs-etc/init")
+        # The root filesystem stays read-only
+        self.assertRunOk("grep -q '^/dev/root / ext4 ro' /proc/mounts")
+        self.assertRunNotOk("touch /usr/foo")
+
+    def check_overlay(self):
+        disk = self.create_data_disk()
+
+        self.boot(disk)
+        self.check_common()
+
+        # /etc is an overlay with its upper on the persistent device
+        self.assertRunOk("grep -q '^overlay-etc /etc overlay ' /proc/mounts")
+        self.assertRunOk("grep -q '^/dev/vdb /data ext4 ' /proc/mounts")
+
+        self.assertRunOk("echo foobar >/etc/br-test")
+        self.assertRunOk("test -e /data/overlay-etc/upper/br-test")
+
+        # The original /etc is exposed read-only
+        self.assertRunOk("cmp /data/overlay-etc/lower/passwd /etc/passwd")
+        self.assertRunNotOk("test -e /data/overlay-etc/lower/br-test")
+        self.assertRunNotOk("touch /data/overlay-etc/lower/foo")
+
+        # The changes persist across boots
+        self.assertRunOk("sync")
+        self.emulator.stop()
+        self.boot(disk)
+        out, exit_code = self.emulator.run("cat /etc/br-test")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(out[0], "foobar")
+
+
+class TestInitSystemOverlayfsEtcBusybox(InitSystemOverlayfsEtcBase):
+    config = InitSystemOverlayfsEtcBase.config
+
+    def test_run(self):
+        self.check_overlay()
+
+
+class TestInitSystemOverlayfsEtcSysv(InitSystemOverlayfsEtcBase):
+    config = InitSystemOverlayfsEtcBase.config + \
+        """
+        BR2_INIT_SYSV=y
+        """
+
+    def test_run(self):
+        self.check_overlay()
+
+
+class TestInitSystemOverlayfsEtcSystemd(InitSystemOverlayfsEtcBase):
+    config = InitSystemOverlayfsEtcBase.config + \
+        """
+        BR2_INIT_SYSTEMD=y
+        """
+
+    def test_run(self):
+        self.check_overlay()
+
+
+class TestInitSystemOverlayfsEtcNoDevice(InitSystemOverlayfsEtcBase):
+    config = InitSystemOverlayfsEtcBase.config
+
+    def test_run(self):
+        # Without the persistent device, the system still boots, with
+        # the read-only /etc
+        self.boot(None)
+        self.check_common()
+        self.assertRunNotOk("grep -q ' /etc overlay ' /proc/mounts")
+        self.assertRunNotOk("touch /etc/foo")
diff --git a/support/testing/tests/init/test_overlayfs_etc/linux-no-overlayfs.fragment b/support/testing/tests/init/test_overlayfs_etc/linux-no-overlayfs.fragment
new file mode 100644
index 0000000000..f59e353141
--- /dev/null
+++ b/support/testing/tests/init/test_overlayfs_etc/linux-no-overlayfs.fragment
@@ -0,0 +1,2 @@
+# Disabled here, to check that BR2_ROOTFS_OVERLAYFS_ETC enables it
+# CONFIG_OVERLAY_FS is not set
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
