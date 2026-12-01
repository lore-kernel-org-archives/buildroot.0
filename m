Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29798606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ivZ0KC+X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUFjGoQY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03A8440649;
	Tue,  1 Dec 2026 10:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1jxsPsTEksrk; Tue,  1 Dec 2026 10:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB83B4063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122644;
	b=lASBcMEknQ4W5Eea0CQuyHV6sWilMKq/AkcwiFtxw1T49GMpWTBBeEgiHwi5aSxTQPZT
	 8NSkgAShekvwuPcXMiFQP+z56KC/QSsHO09lNcFjTCnWCwH7GPa4RthtuEmllV6Le63D8
	 mnFAOSWMQYIL+t1CZFzgXd47oO11GQ5Z5AFGa8UIQE1YFlhPRXaCL/SRhG9S7n34bt0h8
	 VaMb5PxYWdh53WyGnW5qS0oPQb9JYldwGiqUGYmyQubJuY9jVGHn+J1OPyJ5DmUnvZEKq
	 IbOUnycOFqS86N3hyaalmNSc4PUrPMkPZNc+eRZ0iTq5J1FpKgxy8SSukewrkibCrwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=heiFd+UFbdPRm4SXZqOeWQIn8RruzDSVMSpou6te7EQ=;
	b=PrW06vpKWyq4OLwWAReo1t4QPXlw4c6fop2Iph+1zbTtP+eTY4PqEhwmckIVsAjUix/2
	 j8445zFy1J6h05sbyULiPNixrOCYT5zb8jkhaFSFUc5sFnXVmauDT45lcVcZzh0GaXta5
	 BuO/AjJEzhHfWJMwa1p4n1AnyJNzMZceCQio3woXEZvwC84q4o3whw1zac8dAZCnVW9F4
	 JCIeL19dX5zpgIep6ieQE8CeNH8dhsf0eB4hlJdifv1Ik7vXpoO1i27UjK/GLvxfR9sEE
	 /MFo4tXDDfNxbHxqYEDghnROSwJ6gKIhaLaCedupeQjafV79Pba8y65puUv16G+vWUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796122644;
	bh=heiFd+UFbdPRm4SXZqOeWQIn8RruzDSVMSpou6te7EQ=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ivZ0KC+XmG5qq+B7rdnAr6HHwbpPqJwMqobH5f5miasj6eBDVwiTxb49Bs8Ne4KFx
	 0fv+2YZOBhWIsfYfvEaGSo9G+JcewnoI62VF07Xm3Dn7iS4w5xhnqxtK5kCQaIpgUQ
	 5sIUWOfyaXC/OHULhWr8txNVdI421UvCK7OX4r1wpkPnS3ZHejJ8raevPPX9LBQ1VZ
	 LC5ythPZXlko4cq2Ar07fv8YGxM3KNsmEx7PQpAQvp83ayJ8wvoVG1uCgriq/XOdDz
	 AcOz7xPy1ixJP6x+hD0kAlLGV3Cc35/NfKdEYb/YQfZtbipD4Fn/Hkp1xNl/C84E2I
	 5Ikc2/Djr525g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB83B4063E;
	Tue,  1 Dec 2026 10:57:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 38D1AD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1D6BE60634
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e65CwDJkUYLu for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FDFE605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zUFjGoQY
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3FDFE605DB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:57:20 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so108872365e9.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 02:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796122639; x=1796727439; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gKCwXyfuSRlHf6wfm+6iOxnSRe2jqS6D8hJMVimd1qg=;
 b=zUFjGoQYd4k9PQ6P0Uk1S5tTGisPEfwSlyryRaK/ihhQIyg062Xw0q4wCnWlgcBEGL
 5jCgbhG00jeZj8dTqucjKPIFRa0xl7Ge6VCcjmhoiw/aN5xegeVFK6kJv/MfjxKAagt6
 9SP5UbtNzuKHcNoDJInCbCJuq3nzsmcjLcQ880tJd7Vk34hJEDN9DIBRdl2ro1dtldlq
 rYOIiLg2v9udZ6gs12m3PGPzdVrBnBV2ki/Vgk7d+m15ix81HCU6eJA0ABTfPpeSahHG
 sidxptorgqzTRjwH93AMjwEGVTXushjWVZWsI5SIp8dnEQy0ppyH93fnHrXKf0NOWHee
 e8xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122639; x=1796727439;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gKCwXyfuSRlHf6wfm+6iOxnSRe2jqS6D8hJMVimd1qg=;
 b=MwqgzpUTmJwz926RjsHP7CIg5THhQQrui8MJhJFhjGNmri1F4zNfM1eNrxzCgDwrFL
 eaH3sM/e2NNb7K+p7C/UOI9ix+d3Wx0PtUfFkM5b/+SH4N8PHpYtsfXnZ1pjKAmTaIGW
 yDFNmQ2RmTWFAQ/VCGDvubcsSarR8KmzU+nfml6Qu6C+s4/cHsj668XNwttKnXwwFdrf
 QETaM0WLv2cc2k0QrgbQeS4VZH62E+puELC4YqF9TlrOmU8wMRzgKVG+rjfn6avrYMEz
 AkeaF6YKzwaaaDsDfUG91wswil4eD7VTNQtxq3bY6RBaqveJ1N1/662SM0B0pgePxivP
 FQ/Q==
X-Gm-Message-State: APuU4Z9J5znwXxdA/o8El43pUKaSv8NcFSiUk6Yrx9hQ//K6UDXGt0bi
 a2Qms5LtrxlEKm/boXHJZMMf0si+darsPF7u1L/KugU0p4Eh+ckjV/mdPbIFrVpt
X-Gm-Gg: AZFdTZdsN3p7266MigcvhvFxMW36YdrSOcNkXvbvVS+f8h4Jq5QaXEE5ByvDKRuuPU8
 +UDvoJYOKEKzaBIApOCByQG6ahuFuSRgJMf4HqZrvryujZUxOeqc9RjrJUG5jzFogQQdEceRGkX
 0CmI/xSGE5N649bkLlZjzLEyWPhuoQrKD5k1cXNpT9eDc8vuCF37Skh7mPFtB0Ki4JLJOKXmAvT
 Zg473cOZL0DNqRHHlFge0q9dZQgzyVC/UV5uZOvPjs1TCeTfOG0F18bR9YUcqYJzbrrtZ9eAsnr
 cmMMVEWbZ3BpH2EoxVNOOZQoyeFxzXpe8c7id4UvQpsSadEnmwwIsgAXL/Jhdg2LD33IHSY3KyU
 Wo2WMglmPPUnVI5WXF/GXJTtO/jibsrLCQxUZg/D9SVMkVjbRpW5PF5ADxQSRDGIymucyfL/LgC
 nKq4SGIw5J87tRqDfZCygm+1GDr3XyPns5wUVxYFwUfRBdsbpEjTEQ5Fi1CiXDhAkHXPXA25xZM
 hmrD57oocJVlvSWxO2mhjAwp2ClR+jVk0PrlOXOBRw7Ir2vywz+BS4ak7+L7d3XKn7HLwkp8WpC
 I8eB0sG/yFI8Jte4FsliWFxYCm4fW3TH/nRWW49qGAcb5tMvy5DKsy9EOQaGa8tNkc7PK3MkeCO
 d7SPVbdOVThMLhuqh9BvPYWirwAvSLA2I7AkeMdJYTQ==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id
 5b1f17b1804b1-4bb88938d38mr748613395e9.30.1796122638752; 
 Tue, 01 Dec 2026 02:57:18 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbcf2c9e64sm15093775e9.3.2026.12.01.02.57.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:57:18 -0800 (PST)
Date: Tue, 1 Dec 2026 11:57:17 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <ad609a94783ebad6e9fd42bf51f77633bf172b57.1796121869.git.leo.denieul.yoshino@gmail.com>
References: <cover.1796121869.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1796121869.git.leo.denieul.yoshino@gmail.com>
Subject: [Buildroot] [PATCH v2 2/2] board/freescale/lx2160a-rdb: add secure
 boot support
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When NXP secure boot is enabled, use the signed BL2 and DDR FIP
(bl2_sd_sec.pbl, ddr_fip_sec.bin) in the SD card image, add the hash
of the mbed TLS archive needed for X.509 and document the secure boot
build in the readme.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---
Changes v1 -> v2:
  - post-build.sh reads the signed image names from the new
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE and
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE
    options instead of assuming them (suggested by Vincent Jardin)
  - readme: the signed images no longer need to be listed in
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES

 .../arm-trusted-firmware.hash                 |  2 ++
 board/freescale/lx2160a-rdb/post-build.sh     |  9 +++++
 board/freescale/lx2160a-rdb/readme.txt        | 36 +++++++++++++++++++
 3 files changed, 47 insertions(+)

diff --git a/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 367a03c1ce..24c30057e3 100644
--- a/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,4 @@
 # Locally computed
 sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
+# From https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-3.6.7:
+sha256  a7e8bcbec0e6f761b4af24f25677626b35f762f68eef79c08677a363212d11f6  mbedtls-3.6.7.tar.bz2
diff --git a/board/freescale/lx2160a-rdb/post-build.sh b/board/freescale/lx2160a-rdb/post-build.sh
index 4042bf9c7e..656cf7f38c 100755
--- a/board/freescale/lx2160a-rdb/post-build.sh
+++ b/board/freescale/lx2160a-rdb/post-build.sh
@@ -9,3 +9,12 @@ ln -sf dpc-usxgmii.dtb "$TARGET_DIR/boot/dpc.dtb"
 ln -sf dpl-eth.19.dtb "$TARGET_DIR/boot/dpl.dtb"
 sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf" > "$TARGET_DIR/boot/extlinux/extlinux.conf"
 sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg" > "$BINARIES_DIR/genimage.cfg"
+
+if grep -q "^BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT=y" "$BR2_CONFIG"; then
+    bl2_image=$(sed -n 's/^BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE="\(.*\)"$/\1/p' "$BR2_CONFIG")
+    ddr_image=$(sed -n 's/^BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE="\(.*\)"$/\1/p' "$BR2_CONFIG")
+    sed -i -e "s/\"bl2_sd.pbl\"/\"${bl2_image}\"/" "$BINARIES_DIR/genimage.cfg"
+    if [ -n "$ddr_image" ]; then
+        sed -i -e "s/\"fip_ddr.bin\"/\"${ddr_image}\"/" "$BINARIES_DIR/genimage.cfg"
+    fi
+fi
diff --git a/board/freescale/lx2160a-rdb/readme.txt b/board/freescale/lx2160a-rdb/readme.txt
index f0c03a5958..6cedec3c3a 100644
--- a/board/freescale/lx2160a-rdb/readme.txt
+++ b/board/freescale/lx2160a-rdb/readme.txt
@@ -39,6 +39,42 @@ board/freescale/lx2160ardb/readme.txt.
 For details about the medium image layout, see the definition in
 board/freescale/lx2160a-rdb/genimage.cfg.
 
+Secure boot
+===========
+
+With BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT=y, TF-A signs the
+boot images with the NXP Code Signing Tool (host-qoriq-cst):
+  - the PBI and BL2 get a CSF header signed with the SRK key; the
+    BootROM checks it against the SRKH fuses;
+  - BL31, BL33 and the DDR PHY firmware get X.509 certificates; BL2
+    checks them against the ROT key hash embedded in BL2.
+
+The signed BL2 and DDR FIP are installed automatically, under the names
+set by BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE (default
+bl2_sd_sec.pbl) and BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE
+(default ddr_fip_sec.bin). There is no need to add them to
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES.
+
+Set the keys to use:
+  - BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_KEYS_DIR: directory
+    containing srk.pri and srk.pub;
+  - BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509_KEYS_DIR:
+    directory containing rot.pem, trusted_world.pem,
+    non_trusted_world.pem, bl31.pem, bl33.pem and ddr.pem.
+
+If these directories are empty, development keys are generated in the
+TF-A build directory. For the CSF headers, custom CST input files can
+be used instead of the SRK keys directory.
+
+The post-build script then puts the signed images in sdcard.img.
+
+When changing any of these options, rebuild TF-A from scratch:
+
+  make arm-trusted-firmware-dirclean && make
+
+While the ITS fuse is not blown, a BootROM authentication failure is not
+fatal: the board still boots, with the SNVS in Non-Secure state.
+
 Known limitations
 =================
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
