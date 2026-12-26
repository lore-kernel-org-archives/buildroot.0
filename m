Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C4F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qrz8XNAo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfWDtX1f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3ABB980733;
	Sat, 26 Dec 2026 11:36:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 64ssAho1nqGv; Sat, 26 Dec 2026 11:36:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 41D3780969
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285006;
	b=LVpWLkBHz4YcccasF8nkhpyfVgh81OdXtoUp4spFsttoQPUiK/Op4A+igu4Kfz9Fq5m1
	 UMkOxRIwAzk/hDXR/95b3OoxS1chdfuTulEIMtefTrrjeBafXvgveZR3MSFLu66egfRou
	 Y3H2hg9zSgUbyM6WvaErb3RquifzNre8wwfdrrRkSx/EqHuB5/oRtk2Ys9+B2XXfOVLxC
	 CKj7tJsQPZSgvx+JaTg5/LkTrWTNFGjBZcY4AuxmuqTXGC/NeDmpVAOQhP+YKU6pC+FYg
	 TIrgrsj4PtO0MkYiqE8FLHxpf4Kmk3SUsIW8aVWJ6s8FUVjpoVNAUlod5zYSYC44nQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pwWKrstJLbLAG+91DFvXcf66Oq1naOQafc3Fo7PHXm4=;
	b=tBG3FVAWVgwHykCf2h72USmQh4CLZpECvJFmSzzPMV1jYAyfYoLgGhRexviRlA0m07dV
	 rGkpuYVgBBII8W1hNehfRy1iwl3r5sM8MPLnUGJaoBlX2bmNubVGLzMqAeF5/u5VjgZEh
	 r6VVrNs3kM4epAbz+/TEAu1CbxctogFqFJw4/RtXaHONRtmOhr5CC4bUrGmHU6BnFbaHt
	 QTxma5+pL9ubrG2Ylu1ge4Gz3KuhS0yG6DWT2iANfMRSRps1YRIJyLdRBk8SHy7B/DiAf
	 tctiGHSdeHD8g0kRV5m50O7VK5KjZLXTUUYSpNjrrGKBhjydYIIFqPUAItGlpgyr5oQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285006;
	bh=pwWKrstJLbLAG+91DFvXcf66Oq1naOQafc3Fo7PHXm4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qrz8XNAo21wK9FXhJ6JSoI/9lU9QRDU20qTfImSmw72mPLspgL5iGfIciH9NX2a0D
	 JcJGgLZkJ3nzml1Er1/IqF8B9JmSL1nIXV5lDMPBNHKzVCCk6p8bzesS6n/nGshG1T
	 a0oT3Qp9lCdCPS0hLB9/8ZGwMpM9Kwd7lhT1nQ5tBc05lhxy7kZnqer28V/aIevY0M
	 z7qzq4QOlM/qpCKhqxDNKT076iB9Wz/Fe8JNdBQGrkKkeXmKfHLuwngn12Hy+naPFi
	 QIbzJz/UTWp7oP1FAC7CWMZdqMFhSF2J/7MeG1wwVI5Qlm6xLmBbiKF+el3u5Ny7Lr
	 VFmE/7km7LTPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41D3780969;
	Sat, 26 Dec 2026 11:36:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FC346C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7153960608
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HDTIxlgdcNWe for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:36:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3750960602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=zfWDtX1f
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3750960602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:41 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so34055665e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 03:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798285000; x=1798889800; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iAHX2ZWJwUp0TonR27uIynxq9gE1uK/zD+0WE0+r7UI=;
 b=zfWDtX1fq9jEWDLmIh+lrhRtPCMMd3GA7ay0Nx1lwKddxaLURGKTL3JM55BTqnHajL
 os2/R0BJZDz+bl1EWgwMBjLPreq6k2NUzmp/7EuUHmneBdvCvJIlwn8WeuytqOAozcE8
 NPFbQKcC1bqS0DUqBAGKUyNHviPQPcRJ2+6K+9UHjD8qlaAb6EuoHx47criCUo/x7m2o
 X3k7ciInA6prKRxsBVEnpKDxO7DeNi2fjUbZP+0fm/Capry17WDP+FK8+19B1bZbXAbd
 72ATP1ugA/Z++2uws9ofaptwRdWmqXuU8my99DmyrXI++CRs9rUMZZDlIpFFEvlRF3i7
 5wlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798285000; x=1798889800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iAHX2ZWJwUp0TonR27uIynxq9gE1uK/zD+0WE0+r7UI=;
 b=HOStyVVwluzXCV2dpxMum2pnescsaTfBL0c5Jt88vcfhK/k9q/7dZj6yCDMoFK3fAq
 kh4nIs8rUF+SJcdB8hXLrXykCL/nNfowMklOEKs98tDhz8BBfZXySpFHaAU4QTfKH5Ve
 kaEodDi8z8GHYU/stp2GsldD5QE4IpNYOkzTAbeLEmhAVDanoZfg5Oedy5atGbe51aKr
 Q4mhmwF6B7Ew+3g6H2PVHBSvd2pO9p9UVpVu8rKfke+hN65qJ5G4QelEaNBIt4OV+RuU
 l5s0lSpfuFIzAZHtKslo8T+SPUdjsrn6SU1ZzpDY+yaiJx/igI3t7XFdbeJQiVysbjch
 g6fQ==
X-Gm-Message-State: AB4q+uExTYlUGqZVj/QENOpunK+/ZSdohqxkBX+uzjP9FKSRxgpqomrK
 xTnS7bo88N3zCiq03hXcY7Aal+h1UmIkJqbQcB12FizFs8pDwKiu8EOOEMu73Vqm
X-Gm-Gg: AZFdTZdo4+qSCFRSrrcfUCJc7u39Q0P/ZoRcZlw9lU3gL+phf5oFiKFA/st4wp3OOxg
 D9KL6BqyoPE3pavsdiDyA+6BVe7aMuGq4e2t5pf+h6viWt8M90BZ4Oj09/igYlM1zbq+QAGZwhZ
 npgJW2pwcMOtoh+bYlfYgTr6H5T5G+Po92h5pKgyANH5APqpFbM4olPuAwL8nrZGue4M0vOwFV5
 DFxOENu4zxHzCR7EoxTUK00tl54q9oLdCOnKIBRO2aHTmU5jfXVoy1xrlF7FP7PkD5qk0wRUNjc
 j58ZySAWt4HzxSBRQEBPpwORFmTdlCUMy1Jh5N6sAWDIqLNWON3ETGSD2yFRRdxDb8Sa6bm8Cj0
 W8hTh0S6/VnU/fvIcpPmWlL1+xx88/2SO+d8c1ZHaLCwmjqi78xkBqZFtxfF7HeTLJUDQHDIaUg
 rbV8Z7vN98k5tVPJPQ3EK3hPS3LVNcnp2VthArBfL5q/Osrh+VkUMXl2xMTWCI4J6h1XC6H8JHw
 6LwAI2aBTbvjVrIpHeBzWbzI8zQle4bRbPtR/isq7SuShMJ7n5bVNkTWXEcugCzuFouclJ7kQkW
 l7mlBjGkZ3A6mYJq7K1iR3HWHvTXBMC1iZhD1qRWhapMMaN8ZI9Bzus+rYEDGCXIMfzhz46qvPi
 V+TSSOV7XnhN2iB3AVw==
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr226779365e9.12.1798284999857; 
 Sat, 26 Dec 2026 03:36:39 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm527951995e9.14.2026.12.26.03.36.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:36:39 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 12:36:35 +0100
Message-ID: <20261226113637.2904687-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 2/3] configs/sipeed_lichee_rv*: add hashes
 for Linux/opensbi/u-boot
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

And enable BR2_DOWNLOAD_FORCE_CHECK_HASHES.

The hashes are shared by both defconfigs, as the overlay.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Reviewed-by: Kanak Shilledar <kanak.shilledar@axis.com>
Tested-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- drop the linux-headers hash, the Bootlin toolchain is now used

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261102152258.1948796-6-angelo.compagnucci@gmail.com/

 .checkpackageignore                                 | 2 --
 board/sipeed/lichee_rv/patches/linux/linux.hash     | 2 ++
 board/sipeed/lichee_rv/patches/opensbi/opensbi.hash | 2 ++
 board/sipeed/lichee_rv/patches/uboot/uboot.hash     | 2 ++
 configs/sipeed_lichee_rv_defconfig                  | 2 ++
 configs/sipeed_lichee_rv_dock_defconfig             | 2 ++
 6 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 board/sipeed/lichee_rv/patches/linux/linux.hash
 create mode 100644 board/sipeed/lichee_rv/patches/opensbi/opensbi.hash
 create mode 100644 board/sipeed/lichee_rv/patches/uboot/uboot.hash

diff --git a/.checkpackageignore b/.checkpackageignore
index d2ed16d680..71b97c36d3 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -118,8 +118,6 @@ configs/olpc_xo175_defconfig lib_defconfig.ForceCheckHash
 configs/olpc_xo1_defconfig lib_defconfig.ForceCheckHash
 configs/orangepi_pc2_defconfig lib_defconfig.ForceCheckHash
 configs/orangepi_zero_plus_defconfig lib_defconfig.ForceCheckHash
-configs/sipeed_lichee_rv_defconfig lib_defconfig.ForceCheckHash
-configs/sipeed_lichee_rv_dock_defconfig lib_defconfig.ForceCheckHash
 configs/sipeed_licheepi_nano_defconfig lib_defconfig.ForceCheckHash
 configs/sipeed_maix_bit_defconfig lib_defconfig.ForceCheckHash
 configs/sipeed_maix_bit_sdcard_defconfig lib_defconfig.ForceCheckHash
diff --git a/board/sipeed/lichee_rv/patches/linux/linux.hash b/board/sipeed/lichee_rv/patches/linux/linux.hash
new file mode 100644
index 0000000000..a5e2b5fc40
--- /dev/null
+++ b/board/sipeed/lichee_rv/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
+sha256  3c2f44ef6acc021a7ad444d9a2e6ec1ef488ff09368793d0004a6080f69d621e  linux-6.18.60.tar.xz
diff --git a/board/sipeed/lichee_rv/patches/opensbi/opensbi.hash b/board/sipeed/lichee_rv/patches/opensbi/opensbi.hash
new file mode 100644
index 0000000000..5e2e695bc1
--- /dev/null
+++ b/board/sipeed/lichee_rv/patches/opensbi/opensbi.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  fb1ae61a85e966322101acb1c982f84d9eaafc4de7dd474a7d7546d9bb321c6f  opensbi-1.8.1.tar.gz
diff --git a/board/sipeed/lichee_rv/patches/uboot/uboot.hash b/board/sipeed/lichee_rv/patches/uboot/uboot.hash
new file mode 100644
index 0000000000..7d05185938
--- /dev/null
+++ b/board/sipeed/lichee_rv/patches/uboot/uboot.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  36db7c20b179f03aa29009565c6b34380d5629fd5c57ed110244594d9930dfed  uboot-2e89b706f5c956a70c989cd31665f1429e9a0b48.tar.gz
diff --git a/configs/sipeed_lichee_rv_defconfig b/configs/sipeed_lichee_rv_defconfig
index 7b896c795b..15f7a1275f 100644
--- a/configs/sipeed_lichee_rv_defconfig
+++ b/configs/sipeed_lichee_rv_defconfig
@@ -2,6 +2,8 @@ BR2_riscv=y
 BR2_TOOLCHAIN_EXTERNAL=y
 BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
 BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/sipeed/lichee_rv/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/sipeed/lichee_rv/genimage.cfg"
diff --git a/configs/sipeed_lichee_rv_dock_defconfig b/configs/sipeed_lichee_rv_dock_defconfig
index 639002b078..c82d27888f 100644
--- a/configs/sipeed_lichee_rv_dock_defconfig
+++ b/configs/sipeed_lichee_rv_dock_defconfig
@@ -2,6 +2,8 @@ BR2_riscv=y
 BR2_TOOLCHAIN_EXTERNAL=y
 BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
 BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/sipeed/lichee_rv/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay board/sipeed/lichee_rv_dock/overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
