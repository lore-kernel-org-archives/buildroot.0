Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCB3606A338
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 18:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cEg0EWKM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quNdHxpK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 522B7810BF;
	Mon,  7 Dec 2026 18:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EDPT5acTL_uL; Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 965A38101A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667151;
	b=Zwuwvw0N6cVtB88ULuuCWUndL7dWcTUCLBWz642r1oLK2gxR5PVCud4Nk8NOt2sdU8bP
	 uovNwB0lM8YbqK/1teF4TVJ38mwzLPtr1s6d6BYYWz+uKvq2YtRFY/v714S4uVd5GQdzI
	 2+dMNX2/u0AtDcj3MXQDYWJktEqd56EWBJRNQHnD1e2pOq5k53Lo79BWmetHLiR/308h1
	 UNwzGc7/NI65VY+UbuBz3jsRaPg2an91bph5E+Vb8WkHueYnWrmF03swrmN+cSgMVuIVo
	 rZ5WZFDvNOvKpr6xa3qOg4di+hWn4DWNMzgmch1P+5WqJUfDcFujRCJx1pVnhe0daRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=g3S1fNrU2Fu19PW0psE/Yla3dPtaTEDcYO3xHrwdqOA=;
	b=gDHHut8O7ng7Nfcnm1ga/NyQkHZX1zJtQCEBKFr0CuoYaxFRdMpbO7zqc8LXECVxoep2
	 xVAdfhH7+T7oNEHFZSWHit7lKg/+vEFcC7zMJQdNixsVdWdwxMw0ajSE+O7jy8y9qfc7H
	 SVtDd4fxAIDu4jqfJFfypBBMgGALIj84h5VfWEw+lq1haakWvc/ZBXHN+9ozWrrQjL9Vu
	 fF1m+2hD2v4a9FWI6bq7RQp0qIadz89i3TBAYTJoRAfPFT2HsQVZi452UT0N1huJjbci7
	 xLIY5Uhat/VsciMdmAq1x0+1oonQA8Ck1Tomp08BgRYPOCmHow0FheE5ffd6N9V9FtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796667151;
	bh=g3S1fNrU2Fu19PW0psE/Yla3dPtaTEDcYO3xHrwdqOA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cEg0EWKM4H96JRaiRacUwCs87sp1qY9hGgpKm6shkUWZPdxFCksba6IZLTlo3RFtJ
	 4cUHOYEEg2UzD3ObL2XA4hlehFAeN7mGALRmgPmXGzeGsJbUpHYXt9/6yNCRJJG/FV
	 vPiWt5HB5w5c7kTdkGudGuHCCGo4X3IWtz+a390JPTIe0/JvmVxA2LYQIkNOqRd5Xl
	 Kh6Rr3ZM2/6r8p1i+JF7gvMIwPzQP0ShS4aaLE7/abxP3OLCfrP7jusdsh86z6tANP
	 KBlEKaf+XUXQVOGuDj8j5jIR176g2GFe0Z1ZsPlAOQ0FAv5+usXPbivKPUrrQAcX7F
	 oOyPnUeVAiStQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 965A38101A;
	Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D284158
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F4974062A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id caVrVaX2fbR4 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 18:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C76FF4052D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=quNdHxpK
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C76FF4052D
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 18:12:29 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so17447f8f.1
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 10:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667147; x=1797271947; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4nJiauQWc95Nd9WNfb3L2p2Pk4madrNvMRqBSOLgOtw=;
 b=quNdHxpKzlPRo6b5D4lABLHqsXHnERl0OGchJPLWK2PZEZSKeyqI95OiapL/lLKPki
 8HDIE9JzbyV4PR0DIab0iScdcBBmM+UZOozkuf6k4KOTrx11pDB3kW3ExjwLPNAgwfyO
 5PAA7e+peHVq38LKXNRIcqA4Dxy7ChaNuOWblXOfeQoByaJMuK1Zs4hOfls83UsNeqZ+
 nBeF1DMOw6bntB+vnWOB7rbmoyB8A4ct2jswBtDKO1fAFXV8ICcCJBQjXGrCnMv8u/Fz
 ngfRCF0XVkGRyohMNXauEtHjaHh3X2wvh+gCAbwf+GhTehJbPE1nuMOLDNXlJ7dgkMQC
 1plA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667147; x=1797271947;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4nJiauQWc95Nd9WNfb3L2p2Pk4madrNvMRqBSOLgOtw=;
 b=NrgDSeaxqx6LLC8FilxC+9Tq3m1IZr2IpZv/d5LLojur2SCFyphBwSjdQveKlyXMyM
 O9f9dj9pbsjHQmHM3BIWMJ1+ma7DB07uzOOnO6wpbhdpE9bLvSNIYyo+3dWBaeD+KDnb
 2ymfYWqgX3qC9pifqx/EIjPj5hABR6LQOyfnALkNiIQ6eMpec/C9ANoecNS7+UpxHM1B
 wXsWldV4sMDz2geW9OgKl+BauOkXNgg5YvMnBqagMCBXFjqEirBin8MdElMlZy8hZlqw
 k8t4tCe6LHikQuQUu7kJyHG/7pFLiMBRJv3bboduQrARhVtN/eH6OjtVoKTWVM0l12Zn
 AcOg==
X-Gm-Message-State: AB4q+uHAwW7wnmzrRUdIOCxnhrTw+HxOigChtTGSUH90rXkebeZaY94s
 e/r2KaM9ea9ZvODEEAvrQV2MhcoH1jzp+w1ZiwHoUukqzDD316s9RQ24QBzs3y9I
X-Gm-Gg: AZFdTZdjJ/9nQUOr9WjsAS/7fvQhpWLTvJSW6//b1MDWTRPp5nX7zVPXXX19J//DtK0
 n6GuQqjXaNa8YKfRpu/c4lTPwgQNGksj3zyVYaXlRQWqspJy+qeKyZxnMydNDq2lwDz1NKZMcI6
 IBHQoPmB+DpF+IqMTpAzkvRa1Ip2u4aHWdEl33r5tbO7ONfgzm7wqTZ62jcTUVmMMxdsD83UW6y
 /0Ch7tydQyAZboTAg+FC5G5s1WN2vEp+/07uLuvbpWfbkaB5uetrKeJWXOFMuZcx9bLtYNyYYXI
 akjWhZqYhNlU5s+2qjHooblI8C871aHWSGHDelVJRMtfgDRhebCk9LQyzNtZF9R0HUN2s8exPce
 VkH0C2aqUxD+7PxdfAjmJ0Ps1RUb1aU1s8+w+nJZGqnUF2WuN2bhsbghHBRp2qQexBq2g9HlR6e
 pFxtRXkqo99+vvd+TRlCNog+gM4GGNSf+LuQCigB2rYWXlzXiVCYgPZX8Mqdx+LxcYrJ4WfKQum
 B1+GWZraabXYVKftinIsECemiRdZnVoqnprbw6w6JQx63DpJ4Y6crvwaQhCpfzUtuotMDCY74as
 AZ+8y212yLomRA40nGhGZRiUgAjGVubKCsLH3hZFckeluNOvKhDwh9+Z2innZNpxCVycxQXE
X-Received: by 2002:a05:6000:3107:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4d1e8611e95mr25558969f8f.18.1796667147184; 
 Mon, 07 Dec 2026 10:12:27 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm25331734f8f.49.2026.12.07.10.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:12:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Jean-Paul Etienne <fractalclone@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon,  7 Dec 2026 19:12:21 +0100
Message-ID: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new defconfigs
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Luckfox Pico Mini A and B, two small
boards with the Rockchip RV1103. The A boots from the microSD card, the
B from its 128MB SPI NAND with a UBIFS root filesystem, and it is
flashed in maskrom mode with rkdeveloptool.

It depends on the rockchip-rkdeveloptool package from the ROCK-PI 4B
series by Jean-Paul Etienne:

  https://patchwork.buildroot.org/project/buildroot/patch/20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com/

The RV1103/RV1106 is not supported in mainline yet. In Linux, the
devicetrees from Simon Glass and the peripheral support from Vladislav
Leonov are still under review. The U-Boot series from Simon Glass is
deferred on patchwork, and with the current situation between Simon
and the U-Boot project I don't expect it to be merged soon.

To boot these boards with something else than the old vendor kernel
and bootloader, I collected those series in a branch of my Linux and
U-Boot forks:

  https://github.com/angeloc/linux/tree/luckfox-pico-mini
  https://github.com/angeloc/u-boot/tree/luckfox-pico-mini

I know that personal forks in defconfigs are not recommended, but I
couldn't find another way. The Linux branch follows the 7.3.x stable
releases, and I will switch the defconfigs to mainline when the series
are merged.

Patch 1 adds three rkdeveloptool fixes, sent upstream, that are needed
to pack the RV1106 USB loader. Patch 2 lets rockchip-rkbin pack it, to
flash the SPI NAND of the B.

The Pico Mini A only differs from the B by the flash. I tested its
defconfig on a Pico Mini B with an erased SPI NAND, which then boots
from the microSD card as a Pico Mini A.

Angelo Compagnucci (4):
  package/rockchip-rkdeveloptool: fix RV1106 packing
  package/rockchip-rkbin: add a USB loader option
  configs/luckfox_pico_mini_b: new defconfig
  configs/luckfox_pico_mini_a: new defconfig

 DEVELOPERS                                    |   3 +
 board/luckfox/pico-mini/a/extlinux.conf       |   4 +
 board/luckfox/pico-mini/a/genimage.cfg        |  23 +++
 board/luckfox/pico-mini/a/post-build.sh       |   5 +
 board/luckfox/pico-mini/a/u-boot.fragment     |   4 +
 board/luckfox/pico-mini/b/boot.its            |  43 ++++++
 board/luckfox/pico-mini/b/flash-spinand.sh    |  35 +++++
 board/luckfox/pico-mini/b/post-image.sh       |   8 +
 board/luckfox/pico-mini/b/u-boot-env.txt      |   2 +
 board/luckfox/pico-mini/b/u-boot.fragment     |   1 +
 board/luckfox/pico-mini/linux.config          |  44 ++++++
 .../pico-mini/patches/linux/linux.hash        |   3 +
 .../pico-mini/patches/uboot/uboot.hash        |   3 +
 board/luckfox/pico-mini/readme.txt            | 138 ++++++++++++++++++
 configs/luckfox_pico_mini_a_defconfig         |  42 ++++++
 configs/luckfox_pico_mini_b_defconfig         |  45 ++++++
 package/rockchip-rkbin/Config.in              |  20 +++
 package/rockchip-rkbin/rockchip-rkbin.mk      |  25 ++++
 .../0001-pack-support-the-RC4_OFF-flag.patch  | 126 ++++++++++++++++
 ...-fix-the-parsing-of-the-loader-names.patch |  39 +++++
 ...supported-keys-of-the-OUTPUT-section.patch |  53 +++++++
 21 files changed, 666 insertions(+)
 create mode 100644 board/luckfox/pico-mini/a/extlinux.conf
 create mode 100644 board/luckfox/pico-mini/a/genimage.cfg
 create mode 100755 board/luckfox/pico-mini/a/post-build.sh
 create mode 100644 board/luckfox/pico-mini/a/u-boot.fragment
 create mode 100644 board/luckfox/pico-mini/b/boot.its
 create mode 100755 board/luckfox/pico-mini/b/flash-spinand.sh
 create mode 100755 board/luckfox/pico-mini/b/post-image.sh
 create mode 100644 board/luckfox/pico-mini/b/u-boot-env.txt
 create mode 100644 board/luckfox/pico-mini/b/u-boot.fragment
 create mode 100644 board/luckfox/pico-mini/linux.config
 create mode 100644 board/luckfox/pico-mini/patches/linux/linux.hash
 create mode 100644 board/luckfox/pico-mini/patches/uboot/uboot.hash
 create mode 100644 board/luckfox/pico-mini/readme.txt
 create mode 100644 configs/luckfox_pico_mini_a_defconfig
 create mode 100644 configs/luckfox_pico_mini_b_defconfig
 create mode 100644 package/rockchip-rkdeveloptool/0001-pack-support-the-RC4_OFF-flag.patch
 create mode 100644 package/rockchip-rkdeveloptool/0002-pack-fix-the-parsing-of-the-loader-names.patch
 create mode 100644 package/rockchip-rkdeveloptool/0003-pack-skip-the-unsupported-keys-of-the-OUTPUT-section.patch

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
