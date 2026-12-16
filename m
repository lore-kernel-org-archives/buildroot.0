Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D3606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rdDdB0KG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnbWw0C7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86138821A5;
	Wed, 16 Dec 2026 13:28:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4tfAGbNKdPaq; Wed, 16 Dec 2026 13:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 677FF821B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427715;
	b=Lduxk53Qe3q8mGgaqgSdfHbsTIo8r6nGIAkrqQWMvHp26tswWmOm2n0+6rMi2F/+rFtt
	 kaDTY6+s7LVUXG6DmjTPKvYvrZ6lBw9jYJGf641qXjcGR2NEbAwJ8qJr9zcpmfZarJ9JH
	 X5V49wDceqM/EArdd58+lhoulMq4YI5uwyKkVcw0MUlZNXPdLQr6zayxy/MBxRPKNme4r
	 /0fJceYTvkT9u+RRK7ZfoeM1n1AtuiuWqxTxPNoxKwLA3xs1FmBcoHrTok6p7PrGW/3xq
	 k7hT7P0ZOiJRN6SU/uxvpj8G30mp+geIp3TNKG8lrLMZdj2zPhnpAbNWC0sjVeg7IpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YQf/U0r5e+AU1Oy3KCk1eV9nez1AvdfRdPvI+4edxfY=;
	b=bIRRvKC1Zux2Lgb9iPL46Xo0EEKUYQibeWx7tjpINP04kpvJyIRC5l+mEm4ArpU5mRxh
	 HfRbblg1Vky0uxhpuSRe38OuovdcEIFs94UskqjjfMOrvZVlcsEOIeGKgFU+f1nVBP+Jr
	 8NAn8o/TBJnEZtFyggH/C979kBzfjGbBb5WlYHZM5bt/sieKENLChir6c7nBmrCWDAFtw
	 C47I0uykz4+oQSptp7YCdAmA4lxKgGsAnq2zMqUiTguK2PF+DU5Btd5VblbIaY/Bsg7eC
	 XbqFRStfF8dIPjxKg1aknb2NFF0GeF52cn0O4BKk37xYrxBAbOG+jBgR0XURqk7r2gA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427715;
	bh=YQf/U0r5e+AU1Oy3KCk1eV9nez1AvdfRdPvI+4edxfY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=rdDdB0KG1hOv5Y10Pq0dezA8XSn3d2uDsH2yhOwtgKqvkq15hUwfUeUtstQjh1YCW
	 2xeNGMkaF/z4VtcULPkBtty3h4LDCP6Iy8EKv1Jo1kQhjHHFX5yzFfbpWjsoy5SN/H
	 vlsAy0T1zZV37bbpizgIXooygniuzyIo/x/lhdzBv0BaX+3uGyo3g2Il2XvAnuZgzU
	 oKhBYVFCR4LuWMykh3+Bz8xF7E7+yMn7Lkq1bgMJA/Tht0dIGGJ0W0hP68DW9TF0Aq
	 kMJD+BHs+m/YOfsvfT0m72Yor+jvxGu4QWfzTXUrWm1ayLtieVCuScuTT96N+ogqgk
	 kdpsq+6NrSFDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 677FF821B7;
	Wed, 16 Dec 2026 13:28:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E8611BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 43F2240B1B
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aoRdgUa6enKh for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4176B40AC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WnbWw0C7
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4176B40AC9
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:28:30 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso17224045e9.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 05:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797427709; x=1798032509; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NSkZ6XQVswqmGnj+zenZT+RKnegakgyhqxbpzCMICRY=;
 b=WnbWw0C7defaj1C+TBDu3pLUdAv91uAonvtx3LLrD+w+hmMBwnnlv/kZ0HfDjMbKG4
 jTA/6hMAbAWU3+a86Zb8x4N6U9SqGESkPn8Vy5d+B7ATpo5cM4v7FW8N1Fq7/oPbxB4d
 WcXmA3S9CD7ArpXN/z9ohOGPrigZjkKq/gc9gkET2V29k7EQZL6pxJOBj8aZLuplz+qj
 R1w8oCi9PankgUtb6VJN/1i0FyNHiAXJSk8Xv4BclJxURsoBtOy/IApIsEaDdsKbfq+x
 Qvtur4IXFka6X4k4gJ6DipDd8zBhCz4W1zg7tAuf5AxnQ3qLnzJlKFmqvKMda10rL4hK
 bheA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797427709; x=1798032509;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NSkZ6XQVswqmGnj+zenZT+RKnegakgyhqxbpzCMICRY=;
 b=QIvuYo0GbYMloYtm7jIaq0GtOej7LhfdeEc/JtIatfwrHgQ686MmdR3rWgkC5U7EZ1
 7HF2AKJBi91dCOjRWudhxNEVsu3fRMqmCXt1d3M7wIxjVkgyYcwplZRveSq66e02IkhL
 a0z4Ts92wC+QJjFqeoICp0exezmCtWj02b5/sc7P7kRf1LNzkqXFNfpPl3gY4I2b/Tnr
 iMFjzwfB8IG9Jt74erfOpbQZV0Ya7t8VRkfnAWSQdDSdw1GvtMl+b2LMAjrSD9IFmNUt
 04xM5nn+cQ1+a7OWCvLDDho545F99Ch/P/XTOPpyXVhD5LH5zzUN8ha4j/2YCLJEuseX
 io0A==
X-Gm-Message-State: AB4q+uEuSqa89sryZc9xy5hN9h7HzP9LHZqNHVlmMHZWDeTrz8CbvTv7
 TyP9+Sxxuln1nn7mG5mPbjSvoltaK+sfowGIuk9adiLPFoG+OSCFLXdJtRxTf3l2
X-Gm-Gg: AZFdTZf9E5pD7Puh1hjOcr0qGio5b/2Fydzc3fQsrZ+COfjimEYkar7jEkoSTeawshC
 pshel82qXOXgpC4f9R3yeAdzoeSJBJ7JCubveCfjsSCma/o4W1TFyOmfCdge8OQAGYZQRFe5LCr
 hzzW1CNBoY4X11brFOmgsabw4/pE8uu05VNpCiboAoW5PtXOE6aicvitBVswFi/t9HiGhg/BR1/
 4f8W5WWA+tIGQix4rQ35UMIGMZB4HrxnVWTcNvzzEAHi2z7yYViqOi3i6tDsRzqMd3UsfA1faVi
 B65S1bvN6D7LKkdVSxEGp+MzRiB47MUCOSVj3v8YZ24Ny/IQguoDt6bruOrWyGK5R4MZRC0IEj1
 W3Y6LzceEIRqdWWLkyRdy0FS/qlCVZ8OTUvqtiE7ho5G6lncGmxyd8d8BbavaP8LNW0b8hsZUEO
 ZSBPaCVPeMOhTRYYx8t/0+VkVxRxDWZXPm68fC+No+c4cI4H9uW24znptAvpiWY/+LvsgJ4MTGI
 zy7HBOhF3BPRvLkVTn0e1qykgtvgKqxcxM5wHUmLENvOKjjHo1XIW0gquxairRCbZKJKCtXj4zm
 NYvauKam6N4gcLv04aHEgXy7iQ/ju1c9XVqGblUCkC7GV2AGrgIjpmJ52rhu5SCNHU83j6UBPA=
 =
X-Received: by 2002:a05:600c:e549:20b0:4bb:efbd:20fb with SMTP id
 5b1f17b1804b1-4bd92e4bf95mr35953765e9.32.1797427709066; 
 Wed, 16 Dec 2026 05:28:29 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm161711425e9.7.2026.12.16.05.28.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:28:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 14:28:21 +0100
Message-ID: <20261216132823.2581281-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 4/6] support/testing: add ext4 dm-verity test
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
