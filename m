Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E536606A6B1
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sXtJetTb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxwKwOa7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 559BC605C9;
	Wed, 30 Dec 2026 12:37:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jV11sr4qq7yo; Wed, 30 Dec 2026 12:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E2249606B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634229;
	b=hcxTAckhoCHXkzS+2zl/DFyJGnmMyM11PquvyrJOaY0pAiwFpwtdIQFtXrStWFVRft6V
	 ezQNL+XjOuLAgtS1qBsaDe7IgCUX6cNN6hYietBKdRsrZRVNa5nBlwCM2TEYr3cpCEkBb
	 qvil9pjnFxg9Zbx5/7CFr+VD2a/lRrIzTbFobrqniQ6j3Ic17+foFujH6YrarGfuH05Ll
	 uRS1pZItQf9D/ZpjkAw+jbqp9JP/nn2MjqcuItNLU6waqSQ0YKH2A4K5eVMiX5SKnSWKn
	 zvzXfbJxeiChsHI2YujGcrvchEbO4e2EV0M9KzjrvNix9TUu54bd1TnKPfAgaezU/Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=C3ScxXSwt/B23YhtxIk8CytfuDqfa7LbRlgyKZqyYcI=;
	b=SDW5j2P4aiauMBCWalPy0/kjgoUodFg5ZWqGx/y4OdylJU1VdWHbLtuX3/fpj8Wh9Zx0
	 GQ6WQa3h7nYRJO85r5gYCkK5oKRQXkzr/SL2YNjzR+o7MgmpDQ4eWNVmymt+xJd3iRzCo
	 Gu859DgZTYa5VbHnuaWJMtZQqeUuHp4DN/4CbtBFol9AFHtPeu/jQjtJct6a/kwVRdf9U
	 U7/HHDznEknli7+pKgsKyTzdrXmA4gnUNr0g41S5ibvdI4f8GJmKFM64SGEP3fimBrRhW
	 LDNiEKsGlSmqqC/Bl9HfRTqdEH6Q4S3ghfasqdrSEcJnLahjTS9tRDeHB/tdEWmADNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634229;
	bh=C3ScxXSwt/B23YhtxIk8CytfuDqfa7LbRlgyKZqyYcI=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sXtJetTbs8VGTb7AJYQLqGXjX1k6WOe6Rr7ac+Jyw9IMnA1ZYZcNodFabkSWSZCXH
	 +93QtIHg4m8EcQY2iS98wMEyuY0UuMLGcUoiXOhv1MWeJShNXvYCBDI1lQiBTIdVfj
	 gKQRZfD6XvtdJxume9libc/cTgBNE5uOf9Ih9ViW/2vE4CxcwsBYJZSluqbk1wuSHx
	 H1H4RuEYnlYv+Zvgiryup+JxiFZDfluJ+4FMBs4CVTO3ljgngkujcbBcd9wIpyWDQE
	 0QT6DLPrin/95m5MDmIqWr29jRBqyr/ONeJXUFzkPzuJFp1U1sC9n6NKC1kCl+/MWZ
	 ExX5Lf/Yn+gJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2249606B9;
	Wed, 30 Dec 2026 12:37:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 382CE91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:37:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28E7E80702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:37:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8abVRg8_MhcR for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:37:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9672D80710
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=OxwKwOa7
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9672D80710
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:37:04 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso1462911f8f.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798634223; x=1799239023; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TNDJWcUTpU5gcM2cKuXH2+LZIC21WsnTTsY8NAFKQbg=;
 b=OxwKwOa728MYpSpxWJvQ124RIzoApOEbZzgU+RJysarklqoBNYrX6Er4F/GI5HuGy7
 aFu3t3iyAgNvgEKqm34Bt9Q4izw0zLEqwPEJbgHmbldZNdWgzibJ0F2NdfmBklvA5siD
 TbNJqmm/AZc/X3u8zjy545t5ySPQbcYbuAEKGOHBJ4BI4dhlmFV9ZAc8wKk0ZnGThqUX
 vp1Yo3UzB6Xs5oaO6LPQqZ/mmAURVNw9zFaaN2w5ykKnNUQa3NOAnGktGbDbyDgH4gIr
 6b04xe22EJ6CYYNxaG146Xi+o/zRpDxEIFPsO63KGSqu6biN54ZM0jAG0o8TmqbraYxZ
 NIKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634223; x=1799239023;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TNDJWcUTpU5gcM2cKuXH2+LZIC21WsnTTsY8NAFKQbg=;
 b=moTzgg+NFaAGl+kucb91kpIjFV4DawjmKH34l5N71JrvB3xGqdY3gyvbmBt679tDvv
 ayevztibDANlKLTI4jOuMRG0Vg8uE4oIn1saMOTVahE54WcGxRtI6jmxO+1jb0kO595E
 14Gu2YqtGKaHKt/Vk28OjsluPsiq2DJfIbBRz6QTc7Ck8f4H4kzbl+2KU/WQ1VSxzVmk
 mJw5FWSn/hN2chWJhRb8rjHFTqxVmuOkmQXNg3l43lwaV7qpFoKoD9d05MiZBO+VuwdP
 CUyPhDNWAsl7o7JrxJCnfFGejFJQyMnSCtoCda7mcyZLY1ILsrFYDeTq/INcZVKbbGIC
 qUSA==
X-Gm-Message-State: AB4q+uEHLoCX2Nx3oWJGSmvFbhUFiRtGPa2iv1sXNwrOj76fXvycuYmm
 PkWxIU9TiMwzkdX8zlkzT0yED7X9zxlPoUTQLzH7z7pbCGE1EBdVv8NYkzfwwqSm
X-Gm-Gg: AZFdTZfWK452uog2xHa6JHqcd+QMg1d+tUVvlscHVt5qxBRDv15ykjNso3u/sQg0kZB
 f9kZMw+0e8T0JKRv9KOZZTeRrOgRDQUSy4C9JycB2/6SIIUrgVXhsW23jDKfwVZEBylWFiEJPnp
 tdzMdioU+K7eASMs+9Q0s+M3wQjxQfd6QuwT9dvOp4LKqXGYRZY0Pqsz3Syaz7Zi7fN07G70vKZ
 fI+uQr6l8YKT5HsZ9hT/GH9yd0x8A+/Ia8XRIyMvcKj9ZTB2NeL+OqCvr8ItVVw8XSq+vVSHx1Q
 CFXGYux30oyhn2xHABvEw1oQ47USK9dNj45KMjhK4KB0MZ4kOFTuxKUutcy0xPFHg2ZEiE9Lt1E
 YvrlCh8mStoowEaCysRxOQlh950ubvrlQd32nmAl46w2Cb7sXfaMYN81ofVGg52rmzj15Lf/xum
 o73RfI20FUbu08Y//A5hBQExZ+9tza2bdcXjcKEiIpMJwnXJFgvBzhuHKBSMXJcy3bIZMcY6bjL
 wVqiPQqncMtfOTV1pw+K3x6iJElYxttPe6RVLULaWqP4TVrxzh6OPLcrkgBcwCJX0S1Rlcijaol
 bjSbKGBgXpAC8Sa9rrjD99qWOR053DfL/OyzIkOiALWUcEEz+246T5qj885NDk4gE+iCmUG/2at
 qBEBX0VvvHLOEcSWLsiXspHr2d+J2J3LOXomUim76Ow68H7ysy9hsVqbZiRw6xfjn
X-Received: by 2002:a05:6000:18a5:b0:4f1:5c65:3444 with SMTP id
 ffacd0b85a97d-4f15c653761mr25991299f8f.16.1798634222781; 
 Wed, 30 Dec 2026 04:37:02 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm54445300f8f.48.2026.12.30.04.37.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:37:02 -0800 (PST)
Date: Wed, 30 Dec 2026 13:37:01 +0100
From: =?iso-8859-1?B?TOlv?= DENIEUL <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vladimir Oltean <olteanv@gmail.com>,
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Message-ID: <azT67SG68c-5VdVH@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH v9] configs/lx2160ardb: new defconfig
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a defconfig for the NXP LX2160A-RDB using upstream components
instead of the NXP BSP forks used by freescale_lx2160ardb_defconfig:

  - TF-A v2.15.0
  - U-Boot 2026.10 (lx2160ardb_tfa_defconfig)
  - Linux 6.18.60 (arm64 defconfig, fsl-lx2160a-rdb.dtb)

This avoids depending on NXP BSP release tags, which are not updated
as often as the upstream projects.

The RCW, U-Boot environment and configuration fragment are shared with
board/freescale/lx2160ardb/. board/freescale/lx2160ardb-upstream/
contains the hashes of the upstream components, its own genimage.cfg
(without the retimer firmware), and the post-build script and
extlinux.conf from lx2160ardb, so that the post-build script picks
this genimage.cfg.

Mainline U-Boot has no loader for the Inphi IN112525 retimer firmware,
so qoriq-firmware-inphi is not selected and the firmware is not
written to the SD card. As a consequence, the 25GbE/50GbE/100GbE ports
are not functional.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---
Changes v8 -> v9:
- rebase on master, now that freescale_lx2160ardb_defconfig is merged
- rename the directory to board/freescale/lx2160ardb-upstream/
- rename the defconfig to lx2160ardb_defconfig, following the
  convention that defconfigs without the freescale_ prefix use
  upstream components
- use the Bootlin external toolchain (aarch64 glibc stable), and drop
  the linux-headers hash that is no longer needed
- follow the move of the shared files to
  board/freescale/common/layerscape/
- freescale_lx2160ardb_defconfig is left unchanged; I can send a
  separate patch to migrate it to the Bootlin external toolchain if
  wanted
---
 DEVELOPERS                                    |  2 +
 .../lx2160ardb-upstream/extlinux.conf         |  1 +
 .../lx2160ardb-upstream/genimage.cfg          | 40 +++++++++++++
 .../arm-trusted-firmware.hash                 |  2 +
 .../patches/linux/linux.hash                  |  2 +
 .../patches/uboot/uboot.hash                  |  2 +
 .../lx2160ardb-upstream/post-build.sh         | 11 ++++
 .../freescale/lx2160ardb-upstream/readme.txt  | 46 +++++++++++++++
 configs/lx2160ardb_defconfig                  | 57 +++++++++++++++++++
 9 files changed, 163 insertions(+)
 create mode 120000 board/freescale/lx2160ardb-upstream/extlinux.conf
 create mode 100644 board/freescale/lx2160ardb-upstream/genimage.cfg
 create mode 100644 board/freescale/lx2160ardb-upstream/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 100644 board/freescale/lx2160ardb-upstream/patches/linux/linux.hash
 create mode 100644 board/freescale/lx2160ardb-upstream/patches/uboot/uboot.hash
 create mode 100755 board/freescale/lx2160ardb-upstream/post-build.sh
 create mode 100644 board/freescale/lx2160ardb-upstream/readme.txt
 create mode 100644 configs/lx2160ardb_defconfig

diff --git a/DEVELOPERS b/DEVELOPERS
index 900221c5ce..a820a6dbc5 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2244,7 +2244,9 @@ F:	boot/afboot-stm32/
 N:	Leo Denieul <leo.denieul.yoshino@gmail.com>
 F:	board/freescale/common/layerscape/
 F:	board/freescale/lx2160ardb/
+F:	board/freescale/lx2160ardb-upstream/
 F:	configs/freescale_lx2160ardb_defconfig
+F:	configs/lx2160ardb_defconfig
 
 N:	Leon Anavi <leon.anavi@konsulko.com>
 F:	board/olimex/a10_olinuxino
diff --git a/board/freescale/lx2160ardb-upstream/extlinux.conf b/board/freescale/lx2160ardb-upstream/extlinux.conf
new file mode 120000
index 0000000000..bc68bcfca3
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/extlinux.conf
@@ -0,0 +1 @@
+../lx2160ardb/extlinux.conf
\ No newline at end of file
diff --git a/board/freescale/lx2160ardb-upstream/genimage.cfg b/board/freescale/lx2160ardb-upstream/genimage.cfg
new file mode 100644
index 0000000000..060bc28c0b
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/genimage.cfg
@@ -0,0 +1,40 @@
+image sdcard.img {
+	/* Primary GPT table needs to be moved to a region which does not */
+	/* collide with the RCW/PBI location */
+	hdimage {
+		partition-table-type = "gpt"
+		gpt-location = 6M
+	}
+
+	partition rcw {
+		offset = 4K
+		in-partition-table = "no"
+		image = "bl2_sd.pbl"
+	}
+
+	partition u-boot {
+		offset = 1M
+		in-partition-table = "no"
+		image = "fip.bin"
+	}
+
+	partition u-boot-environment {
+		in-partition-table = "no"
+		image = "uboot-env.bin"
+		offset = 5M
+	}
+
+	/* Offset must match PLAT_DDR_FIP_OFFSET from ATF */
+	partition ddr-phy {
+		in-partition-table = "no"
+		image = "fip_ddr.bin"
+		offset = 8M
+	}
+
+	partition rootfs {
+		bootable = "true"
+		image = "rootfs.ext4"
+		partition-type-uuid = root-arm64
+		partition-uuid = %PARTUUID%
+	}
+}
diff --git a/board/freescale/lx2160ardb-upstream/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/freescale/lx2160ardb-upstream/patches/arm-trusted-firmware/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..367a03c1ce
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -0,0 +1,2 @@
+# Locally computed
+sha256  b807d8bf190b7c46b4260729b4bbe2f7df83cd1086edcb181d66595ae6598d23  arm-trusted-firmware-v2.15.0-git4.tar.gz
diff --git a/board/freescale/lx2160ardb-upstream/patches/linux/linux.hash b/board/freescale/lx2160ardb-upstream/patches/linux/linux.hash
new file mode 100644
index 0000000000..a5e2b5fc40
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
+sha256  3c2f44ef6acc021a7ad444d9a2e6ec1ef488ff09368793d0004a6080f69d621e  linux-6.18.60.tar.xz
diff --git a/board/freescale/lx2160ardb-upstream/patches/uboot/uboot.hash b/board/freescale/lx2160ardb-upstream/patches/uboot/uboot.hash
new file mode 100644
index 0000000000..b535557b88
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/patches/uboot/uboot.hash
@@ -0,0 +1,2 @@
+# Locally computed
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/board/freescale/lx2160ardb-upstream/post-build.sh b/board/freescale/lx2160ardb-upstream/post-build.sh
new file mode 100755
index 0000000000..4042bf9c7e
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/post-build.sh
@@ -0,0 +1,11 @@
+#!/bin/sh
+
+BOARD_DIR="$(dirname "$0")"
+PARTUUID="$("$HOST_DIR/bin/uuidgen")"
+
+install -d "$TARGET_DIR/boot/extlinux/"
+# Default DPL and DPC selections for mcinitcmd
+ln -sf dpc-usxgmii.dtb "$TARGET_DIR/boot/dpc.dtb"
+ln -sf dpl-eth.19.dtb "$TARGET_DIR/boot/dpl.dtb"
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf" > "$TARGET_DIR/boot/extlinux/extlinux.conf"
+sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg" > "$BINARIES_DIR/genimage.cfg"
diff --git a/board/freescale/lx2160ardb-upstream/readme.txt b/board/freescale/lx2160ardb-upstream/readme.txt
new file mode 100644
index 0000000000..a6b840f226
--- /dev/null
+++ b/board/freescale/lx2160ardb-upstream/readme.txt
@@ -0,0 +1,46 @@
+******************************************
+NXP LX2160ARDB (upstream TF-A/U-Boot/Linux)
+******************************************
+
+This file documents the Buildroot support for the LX2160A Reference Design
+Board, using upstream versions of TF-A, U-Boot and Linux instead of the NXP
+BSP forks used by freescale_lx2160ardb_defconfig.
+
+The upstream components are:
+  - arm-trusted-firmware, v2.15.0
+  - uboot, 2026.10 (lx2160ardb_tfa_defconfig)
+  - linux, 6.18.60 (arm64 defconfig, fsl-lx2160a-rdb.dtb)
+
+The board files (RCW, U-Boot environment and configuration fragment) are
+shared with freescale_lx2160ardb_defconfig and live in
+board/freescale/lx2160ardb/. This directory only contains what differs:
+the hashes of the upstream components and the SD card layout.
+
+Build
+=====
+
+First, configure Buildroot for the LX2160ARDB board:
+
+  make lx2160ardb_defconfig
+
+Build all components:
+
+  make
+
+You will find in output/images/ the same files as described in
+board/freescale/lx2160ardb/readme.txt, except in112525-phy-ucode.txt.
+
+Create a bootable SD card and boot the board
+============================================
+
+The procedure is identical to freescale_lx2160ardb_defconfig, see
+board/freescale/lx2160ardb/readme.txt.
+
+For details about the medium image layout, see the definition in
+board/freescale/lx2160ardb-upstream/genimage.cfg.
+
+Known limitations
+=================
+
+Mainline U-Boot cannot load the firmware of the Inphi IN112525 retimer,
+so the 25GbE/50GbE/100GbE ports are not functional.
diff --git a/configs/lx2160ardb_defconfig b/configs/lx2160ardb_defconfig
new file mode 100644
index 0000000000..d573890d30
--- /dev/null
+++ b/configs/lx2160ardb_defconfig
@@ -0,0 +1,57 @@
+BR2_cortex_a72=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/freescale/lx2160ardb-upstream/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="lx2160ardb"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
+BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+BR2_ROOTFS_OVERLAY="board/freescale/common/layerscape/rootfs-overlay"
+BR2_ROOTFS_POST_BUILD_SCRIPT="board/freescale/lx2160ardb-upstream/post-build.sh"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
+BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.60"
+BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="freescale/fsl-lx2160a-rdb"
+BR2_LINUX_KERNEL_INSTALL_TARGET=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
+BR2_TARGET_ROOTFS_CPIO=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.15.0"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="lx2160ardb"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_FIP=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_RCW=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_UBOOT_AS_BL33=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_ADDITIONAL_VARIABLES="BOOT_MODE=sd"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES="fip.bin bl2_sd.pbl"
+BR2_TARGET_UBOOT=y
+BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
+BR2_TARGET_UBOOT_BOARD_DEFCONFIG="lx2160ardb_tfa"
+BR2_TARGET_UBOOT_CONFIG_FRAGMENT_FILES="board/freescale/lx2160ardb/uboot.config"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
+BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
+BR2_PACKAGE_HOST_GENIMAGE=y
+BR2_PACKAGE_HOST_QORIQ_RCW=y
+BR2_PACKAGE_HOST_QORIQ_RCW_CUSTOM_PATH="board/freescale/lx2160ardb/rcw_2200_750_3200_19_5_2_sd.rcw"
+BR2_PACKAGE_HOST_UBOOT_TOOLS=y
+BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE=y
+BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE_SOURCE="board/freescale/lx2160ardb/uboot-env.txt board/freescale/common/layerscape/env-dpaa2.txt"
+BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE_SIZE="0x2000"
+BR2_PACKAGE_QORIQ_DDR_PHY_BINARY=y
+BR2_PACKAGE_QORIQ_MC_BINARY=y
+BR2_PACKAGE_QORIQ_MC_BINARY_TARGET_LX2160A=y
+BR2_PACKAGE_QORIQ_MC_BINARY_TARGET_INSTALL_PATH="boot"
+BR2_PACKAGE_QORIQ_MC_UTILS=y
+BR2_PACKAGE_QORIQ_MC_UTILS_DPC_INTREE="lx2160a/LX2160A-RDB/dpc-usxgmii lx2160a/LX2160A-RDB/dpc-warn"
+BR2_PACKAGE_QORIQ_MC_UTILS_DPL_INTREE="lx2160a/LX2160A-RDB/dpl-2dpni lx2160a/LX2160A-RDB/dpl-eth.19"
+BR2_PACKAGE_QORIQ_MC_UTILS_TARGET_INSTALL_PATH="boot"
+BR2_PACKAGE_QORIQ_RESTOOL=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
