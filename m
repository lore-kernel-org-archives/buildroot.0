Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA46606A321
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HPTWiljn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sH6ChruH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB32A60AC8;
	Wed, 16 Dec 2026 11:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VgMPQK86hi0t; Wed, 16 Dec 2026 11:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E59FD60AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420313;
	b=WuIFuiYHbZYjpih2tGendjkvtaFOxHczto/tMkwfgnbarNsFJgnuMVulPkV8yKOTQRsf
	 nITU7KgDK2dIX2+57eZCAaV3v6mx9D6cr3lplLhb9objKz0ztfWHQLobgdTnEX0Gj/+3s
	 97KU/E8589Myx2746HC5eh6MFh+Zq7TvFySi/cY+cViq6O4P2imxTJVs05VCe9AdWLH+V
	 3DZIJr9RuOe8+U/MPVAsnfdCvroG2EPylKH2WKU8SEOIYYMRCV4pX3SjJmS81gSS5SZ+a
	 bGqnsGrPMwkgY8VA7qjLSWCJ5s9L3Hps3hKONIA7tM0zH1dqXIDoMZRdhekhFApuk0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tCN8kNlMLMZ4Dd43QyWr7kzAKlvPfk3WrjSBii5A+fQ=;
	b=A1FxS/28MorOqr2biWANDK8R1OZYfvBviz0pfCQezn2KlDgCEZmQwwuedvOXOl8lSpdg
	 MJw1FVSwInQDHamDrgtOVMS1YW1KM+VRhuAMcY/rVkkSjKdk5kRWvnGXMreZ3cGTtatsv
	 1izlJn4njt+whAZQT91g4QQmsLqh1Z0z4UzUAUYWm0PhlreArZVDvhgxiVwAiLfP+gaof
	 SLMFeA/5bO+Gswu++yGS2Pmu7Cf90KK8hWELTSGJIMBVtgRZyP6NL5Euy1vc8sSU13TQh
	 +Ota0WPbV4stV+oES8OdVKduCThI7g8y3XHiXKNW03Md1Kpil5AXdiqJkz3m1igRy+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420313;
	bh=tCN8kNlMLMZ4Dd43QyWr7kzAKlvPfk3WrjSBii5A+fQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HPTWiljnLatLnNWzSfDLc10oPV4NyqPMkkPWKutulH/WdFfU5hj+SdhMuK1Ez6WG5
	 Ceqtyt50LNKJBVOQ8tA1FydIz4mpK9N10/xSxgNtBI8TaCiiBiNNweL9jy2EVq2hlH
	 Lc2exqEmjP2PIT+edm8fm2X6N7iYGF2sQl8GtCgltbiJoMcFoj/So90KKN/cS6q+EI
	 W2EpqkkvtaXPwLiXqgh8ASanSqozIsK8mu85E9Q6ytrt7t4oBcOXYZLWP4PjoSwUTb
	 nq1yHNCvo3BqftPnNbvRPskqmZnyD63lar837obrluPd/1voXi9PV+6lJX8NfPNVvu
	 XlJQWDinKBpuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E59FD60AEA;
	Wed, 16 Dec 2026 11:25:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B51442FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B100401AE
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dhQsYcrUXVB8 for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 86C1940103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=sH6ChruH
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86C1940103
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:09 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1527479f8f.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420307; x=1798025107; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ipFY0STZ4tuddxUHZYVENwparbpvLABVGhe7WWbjrGw=;
 b=sH6ChruHENm/+PAlwGfNqvubDUsC1/0+M3brVx2U7NSGyt3e75sJjLAwJHlR763a+1
 s0N3tXxSgsWBbMIuhMyiXMzHissg6l9aHHyb9tv4b1zxOdhPnGog/QjrE7yGXbDpfsfe
 07SGGLSImGe/KS+QbfnaSXdYUB+hXFz4yVrorje2xC29GA72lokk6REnBC4Ng0SvyDg5
 TBv2MygP7yYDhdVd8TjaKfyNikXO55GtHf47zmGcXUV1UyK5r4ysdixN/79nz6TKCoCC
 qn6ZE9Z9uzXAiD+9wjue+XwCsU4MrH/pGGFBsdB7/7MLVXILTo0MwLNceqPPvkUisABC
 akSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420307; x=1798025107;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ipFY0STZ4tuddxUHZYVENwparbpvLABVGhe7WWbjrGw=;
 b=PGfMM4F60h6gtHkZICq+HFNot7+CPxdEniZXD40cFdFgx7lHtPIstC2wbQaGcYMaha
 mwkwwjmax060wcoxAViCOP3MQl+RwJ67rHamDQedQGRvF2TSl9hVBZagneLKF6YD8RFS
 eUmUU5BhRt3879WiyjXychVCJPjPwZ1dYE/iXWaR/80ggwgnpHml3hiduTLXbKL/P6kT
 FP57aYvoDTF+llGjjWQZFbjacVeND+/KESQPLCR3Gl34fO8Icenw/+VPwV4UDyW7853O
 DyebpReCa9zVzzd8b6wpesusTsofsCR9P4v7+Nct4jyk7K0t4onoqz4DVtJKx55GEiGw
 h04Q==
X-Gm-Message-State: AB4q+uGu4ZtuPby6hhv4qb9bs1E3cSyvXsOlqelfSf8bST4d52mK/Y5H
 24Ka9NSVSwLO0nK7GVBcXy9vTVJWE+7/8/jKaBVpHIao59wWv6iNi7TOOw2h4oSo
X-Gm-Gg: AZFdTZde8I6GBUIryrLD4yh34jdMNQpsRcTCcwCgDxZvmZkZ1JkkeotF09/pW9KlkmF
 wq6+bwtXtFZsbjjrqoQiuAIHXL+CQz98QL87GEPyuw8Pm/PJJ6JG2f38u5KD7oA2yhcbwB0cOMu
 t6wQq/TaWsrw0V0C+c9Zfob3/64V3Rjh6UTC8W7MOfbi4/SueHAvPgmgUEVPYRYqaQbfpbUZj1W
 xWUNDoNdZ5W2o0rASajVYm/n95b7R5i6XbmgGv/x1SEhuOZf02JK1cWnL+wDHDJ8fsy/FI9MfiE
 vRnCAIAZja2Jh1Ne2utq7pWBdgt5Bt3SiribqHh8vQhVgh5aWXGmvl+ffLIXv9qgmI9leWqEmTi
 zr+wNitd3AdSjL/hwGOpVBvdw6o0NeZZqeZ9bONTSOHdbBYuaZjT91nuubm4v59YtOyJrucm0YO
 59tYfBEKbGmz1emNUBDb35JlWjTGhAG8bZQoSP76GhawWaxoveulIF6NYgEC3ABJVZDQZQrS+o/
 SlGpjtkCUgQRXxOEJfWccHbw1148c/F7E1zdbgYRm1R8bn0eP+IPxWutGXq3leTVCCwYr1uEGWS
 dsD+87NW0NdCFNodZM7sfcphPpQ9ZWZIQJk0y1fI0bF6W0aiLwQSPPdUXzuK8VDD9mPdcBvxFKV
 jQb2tlWVEmfRoQ2WSei2kja50eOak3Or85w==
X-Received: by 2002:a05:6000:1885:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4ea7f66b576mr3633250f8f.35.1797420307196; 
 Wed, 16 Dec 2026 03:25:07 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:25:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:55 +0100
Message-ID: <20261216112456.1333587-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/5] support/testing: add ext4 dm-verity test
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build an ext4 root filesystem with its verity hash tree, check it with
veritysetup and boot it through dm-verity, like TestSquashfsVerity.

The filesystem uses 4096-byte blocks: mke2fs picks 1024 bytes on small
filesystems, and dm-verity then refuses to mount it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 support/testing/tests/fs/test_ext.py          | 93 +++++++++++++++++++
 .../tests/fs/test_ext/genimage-verity.cfg     | 14 +++
 .../tests/fs/test_ext/linux-verity.fragment   |  5 +
 3 files changed, 112 insertions(+)
 create mode 100644 support/testing/tests/fs/test_ext/genimage-verity.cfg
 create mode 100644 support/testing/tests/fs/test_ext/linux-verity.fragment

diff --git a/support/testing/tests/fs/test_ext.py b/support/testing/tests/fs/test_ext.py
index 7612ad2b30..ea6d296fd6 100644
--- a/support/testing/tests/fs/test_ext.py
+++ b/support/testing/tests/fs/test_ext.py
@@ -1,4 +1,5 @@
 import os
+import re
 
 import infra.basetest
 
@@ -102,3 +103,95 @@ class TestExt4(infra.basetest.BRTest):
         exit_code = boot_img_and_check_fs_type(self.emulator,
                                                self.builddir, "ext4")
         self.assertEqual(exit_code, 0)
+
+
+class TestExt4Verity(infra.basetest.BRTest):
+    kernel_fragment = \
+        infra.filepath("tests/fs/test_ext/linux-verity.fragment")
+    genimage_config = \
+        infra.filepath("tests/fs/test_ext/genimage-verity.cfg")
+    hash_algo = "sha384"
+    # dm-verity needs a filesystem block size of at least 4096 bytes
+    config = \
+        f"""
+        BR2_aarch64=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.52"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{kernel_fragment}"
+        BR2_TARGET_ROOTFS_EXT2=y
+        BR2_TARGET_ROOTFS_EXT2_4=y
+        BR2_TARGET_ROOTFS_EXT2_MKFS_OPTIONS="-O ^64bit -b 4096"
+        BR2_TARGET_ROOTFS_EXT2_VERITY=y
+        BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS="--hash {hash_algo}"
+        BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
+        BR2_ROOTFS_POST_SCRIPT_ARGS="-c {genimage_config}"
+        BR2_PACKAGE_CRYPTSETUP=y
+        BR2_PACKAGE_HOST_GENIMAGE=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self) -> None:
+        img = os.path.join(self.builddir, "images", "rootfs.ext2")
+        hash_img = f"{img}.verity"
+        root_hash_file = f"{hash_img}.root-hash"
+        verify_cmd = [
+            "host/sbin/veritysetup", "verify",
+            "--root-hash-file", root_hash_file, img, hash_img
+        ]
+        infra.run_cmd_on_host(self.builddir, verify_cmd)
+
+        dump_cmd = ["host/sbin/veritysetup", "dump", hash_img]
+        out = infra.run_cmd_on_host(self.builddir, dump_cmd)
+        params = dict()
+        for line in out.splitlines():
+            m = re.match(r"^(.*):\s+(\S+)", line)
+            if m is None:
+                continue
+            params[m.group(1)] = m.group(2)
+
+        data_block_size = int(params["Data block size"])
+        data_blocks = int(params["Data blocks"])
+        sector_size = 512  # default
+        data_sectors = data_blocks * data_block_size // sector_size
+        hash_algorithm = params["Hash algorithm"]
+        hash_start_block = 1  # skip header
+        hash_block_size = int(params["Hash block size"])
+        salt = params["Salt"]
+        with open(root_hash_file) as fh:
+            root_hash = fh.read()
+
+        # check if setting --hash in
+        # BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS worked
+        self.assertEqual(hash_algorithm, self.hash_algo)
+
+        disk_img = os.path.join(self.builddir, "images", "disk.img")
+        kern = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(
+            arch="aarch64",
+            kernel=kern,
+            kernel_cmdline=[
+                "console=ttyAMA0",
+                "root=/dev/dm-0",
+                "rootfstype=ext4",
+                "ro",
+                f'dm-mod.create="verity,,,ro,0 {data_sectors} verity 1 '
+                f'/dev/vda1 /dev/vda2 {data_block_size} {hash_block_size} '
+                f'{data_blocks} {hash_start_block} {hash_algorithm} '
+                f'{root_hash} {salt}"',
+            ],
+            options=[
+                "-M", "virt", "-cpu", "cortex-a57", "-m", "256M",
+                "-drive", f"file={disk_img},if=virtio,format=raw",
+            ])
+        self.emulator.login()
+
+        self.assertRunOk("mount | grep '/dev/root on / type ext4 (ro'")
+        out, ret = self.emulator.run("dmsetup info verity", 5)
+        self.assertEqual(ret, 0)
+        state = next(filter(lambda s: s.startswith("State:"), out))
+        self.assertRegex(state, r"^State:\s+ACTIVE \(READ-ONLY\)$")
diff --git a/support/testing/tests/fs/test_ext/genimage-verity.cfg b/support/testing/tests/fs/test_ext/genimage-verity.cfg
new file mode 100644
index 0000000000..fd76e9bd15
--- /dev/null
+++ b/support/testing/tests/fs/test_ext/genimage-verity.cfg
@@ -0,0 +1,14 @@
+image disk.img {
+	hdimage {
+	}
+
+	partition root {
+		partition-type = 0x83
+		image = "rootfs.ext4"
+	}
+
+	partition verity {
+		partition-type = 0x83
+		image = "rootfs.ext2.verity"
+	}
+}
diff --git a/support/testing/tests/fs/test_ext/linux-verity.fragment b/support/testing/tests/fs/test_ext/linux-verity.fragment
new file mode 100644
index 0000000000..289a013911
--- /dev/null
+++ b/support/testing/tests/fs/test_ext/linux-verity.fragment
@@ -0,0 +1,5 @@
+CONFIG_MD=y
+CONFIG_BLK_DEV_DM=y
+CONFIG_DM_VERITY=y
+CONFIG_DM_INIT=y
+CONFIG_CRYPTO_SHA512=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
