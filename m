Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28316606A33A
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TYUdi2w1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWQqtnjw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06A5A60B7C;
	Fri, 18 Dec 2026 11:11:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WL5DTmmqmYCI; Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0144E60F92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592259;
	b=XDm9xr/j/KJjrIX3jiCI19EclZPlBYWXKqXvLXKqJzrfo6yt3OS1yYwtFXKm4xXlQcTb
	 9L3G7hVvdhaMdowfby3eo6o+2rR0+OHoyHd/G2gliKwtJ3aTDMhCwDbt8fE6W3dPcrEUU
	 ROD710bGIK/EtlZwUvq4oc2m68CIZVMZK/a7ByyLFQm3e9kIJUPmSF2yZ/jDXB044Cedj
	 VZ/JlxqSyzPg4EKIaq2iimdRIuRTdMmJPkw16KxAO7L0lWfQjCt4Rz1r940LH8Z6Vk1n6
	 IFXel1qTT6hlIaVgeuoKvt7hws+ILk72DJNOsAqZ8GYDN28YVJS6/yl0PAt63eFJl/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lypJz1XetwUgaWgPLGLBgZ4hP+Zmk51d9OF1Cm6q228=;
	b=tNIvgdpmcOR/dNl7SksRrfJiesgHjovyhZWXm+oqZDhogwvlA4V/UGXNn9iOSFtikiRs
	 vq3GEPTwxHy+njKEof9qJbpdS0rJo5I7YAwCSu1KtFCc+ZoFJWhown1+/3YlFYeowL+hn
	 Oty+U8S/XppE7L74WJ3qHXOeKFT7gEJ6wOwYUQv39y+3uwEy8nzECn9vXTHg4VJHd4+OQ
	 PUog35QrCPa2XTdrqj8dB4RDlhisA1HyFixY+dJc6d5oyXTEqGe2vXEXHSnrgf9sZjiw6
	 AIBL5ZthZr8Uw8i68jMjhx5tazOvPpdeT7p2AGC/LXEzXAJFETzl6ejf4gOdOkEqfjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWQqtnjw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797592259;
	bh=lypJz1XetwUgaWgPLGLBgZ4hP+Zmk51d9OF1Cm6q228=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TYUdi2w1+ypR/LGysBA3EMjrUYF9CY1zBNzlgI7ujcVdZ2nfjunwqVtbIHbWQK4rO
	 w9z7j1f8kHkxDqgoirbqb2wY29FjCPVQp6rnFvXvBHqAeUJ7aPwCZG+ynCcYq7qz3P
	 uN7PMX10gRDLqgw+ZlCMuWx36+halFYuGkWEN5FVt4vwW82oI3bgJW3k3O2m2VOCmL
	 x/1FNH+Nbrtp4BTwMPupiAvv9indvEns9b422HmmN5y/0ilVA/M/HO9+0dZXYS4u9O
	 VAGFFn7WkuMSO1JHjKdAqFP5H79mmOs+bSguwLWQQWc3rd4s3zCEaAj88SwndDJn+k
	 ECmg0VNUZK6GQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0144E60F92;
	Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FEABD3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86F3360B7C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GuqVPpf3lcnt for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F36F60F92
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tWQqtnjw
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5F36F60F92
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:55 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so18009705e9.3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797592254; x=1798197054; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=09GPgPX0dwa9DKAe2sBGmZcKMW1fOOUoT8ha19MdKXk=;
 b=tWQqtnjwv1gcrGGpiIEJrtev7yUMQ1eEazl8FnPWR/9cVn8w4D854VvYrDbSmjLRSn
 Yp2XltGxTX5t0AMpTA0vH98c9QWbBXthe8GE0sln90ewk3fUKZOQ05cosLTc11x3Tcr8
 Hmvqg9DPwynyj3g+E77PcD36aKXva3LKIIRHrRvt0JxUU+H4lpFTWdn4VMZk+5plQ1Ok
 JctE2DcuJd3UK8czsp0gPSoCOwYzRPbEEg9dkCPxHqK1t8ZOTBV9k4zvw4AZaLW7lqsA
 /1W52L5h0ZfDwiNRV3XZVNKlbNeO+ti1IeDdnJOGIxOmxc2GByOlOrlXXKNUwH3kMce/
 xNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592254; x=1798197054;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=09GPgPX0dwa9DKAe2sBGmZcKMW1fOOUoT8ha19MdKXk=;
 b=sybXRjW1BpGTyAddZi11Jjrae14jQ9oCiR7zHiSjAkltCzdUtbagzHHS7Gzfv361bo
 hM2dXXmKrdSUi+9CUNNid8ygSaFm7Bzvjyu3NYdHUIDIpl6LKossfafs5g+qjmgzGfiF
 5iOrsvF4ppQzXakRv4SyO69VyoW7QR8qwKBFqU6F6x4QncGhE7xWLHYua3G+mLBiDkv9
 hC6zsT6ttC7OViL6isHm+JdSrwPMcJS0mVVq68ctxUGp4FTyfZLGeTyqqzPvvI0ikymO
 //hFuc4fjapeMQDOvriepxJIlpY0f9nVr7t4AtPAr8e2+uGT8LRrRJhyptdOkLjZKjgE
 GeTg==
X-Gm-Message-State: AB4q+uHZkpvXPy8EBo/Az+DDWdtlz/7KIR9+XGD/suVmKMM3NToP9KHk
 30Y+x9WiCASae6swOqHclFS/dNBiCMd6M2k9WE8R4pBhhhdpWC9Q6TlFOm4QotYJ
X-Gm-Gg: AZFdTZdMhqXgChCRnPx1RuSkr+PqQK1K445drgsgkWGDWMbOVZXT+OexiiZRlwvlaOI
 nLiib5iOyCJ9bTuoEorJ1VyCTM7Ruh/5ZVMqHPY1nDV6s90C+zteG2MuUo8S/FgxE06xZpC8IBH
 CRfRSTSVI4ZY5vb56Q7RUroFOgxb0mWkgjq8OmTGjjBQHZXgWa/fpxUXN/2UUyzCNBmQ3kvgyTs
 Y972t+OU5lNSCaFXaauRoFZlBtpsAK+56Y7dg0BwyYPLzbfiWgcJHKpwRFjD/4BMmeIM4W6Kf0G
 VGTzwx5iT9/sT83wogbxe8iBAkXkUS3LQVZFjlfeovl5pO41s12C21kbvmHMegDUpbR9h6ugFsV
 msqp0MyQI4aNfGmmZfEy1+LGCInTcsFZbQBAmdzwhjXoT29uVg7XI8mkVqWkLKskTZrV7PIcYQk
 +RYBXzFQciS8oYnViPsHI+Ye2j1ModfMqPOh4ExjZ9soaXSn7efMgapHYDsELW8+6PzowuFukFV
 poV7NgaFf2dMHu7Cz0I1d/FW30ODuHSj31NNR0kxFznoDyiQ8Z4WZOHyyWJfh/kJZHm/1RscoeR
 7estaR85bNglAS0xsnF6JiW9zlHcXzMCWj+KN1mXej+oq4X2+FSu3NMarVPvB/QOrBGxqY5vO+N
 omISbzIvUlISeB6luPA==
X-Received: by 2002:a05:600c:c173:b0:4bc:3a74:5ccf with SMTP id
 5b1f17b1804b1-4bd9e0b4a18mr71295745e9.17.1797592253290; 
 Fri, 18 Dec 2026 03:10:53 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm313846565e9.7.2026.12.18.03.10.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:10:43 +0100
Message-ID: <20261218111044.2029305-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
References: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 4/5] support/testing: add ext4 dm-verity test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

Build an ext4 root filesystem with its verity hash tree, check it with
veritysetup and boot it through dm-verity, like TestSquashfsVerity.

The filesystem uses 4096-byte blocks: mke2fs picks 1024 bytes on small
filesystems, and dm-verity then refuses to mount it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- none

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
