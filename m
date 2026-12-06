Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12185606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U0Fi5jXZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLIe+8/l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B370B8102F;
	Sun,  6 Dec 2026 21:17:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6NpOJlwwusLL; Sun,  6 Dec 2026 21:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACE5080F85
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591862;
	b=nNvdZ4g4HZ1hKkN7a4qTX3nEs27yBlKjX6cj40UbykXbm4yYZ8g/ACiQGVdPGjtEww/S
	 twKObLhcLyCAqGegizqmpW4VKeCwaRkuyQ1oGAhVa4cVq6deFYbOU4i9Gm5+KjuxaU6OK
	 3kQUSYuEmaTjmdycwI7f35kKysgB6hoa4Gimn13tUSR+HA+E3W1gUpG46x806HoOJKfzq
	 MKov5bqQTHpkICNpSajMH9i4LDLDfHGJ5o+ZiiHj3Km8T58D+3B4e5HA69GQYEKWbsQoF
	 NPUjp6IOYF5Lj1ofavh1sSDsK4dFkHG+I4M4l3bwUe20anzffBULLn8RoNJuyKe2+6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591862;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EBa8tL9VqELkbKQ45/9odGG4ji0jIDPSfDvUuGkqbeM=;
	b=bSZtZ2KduG63T/FuKCxYjsBjezTav4xDTrtSox2s3YDr/5PgMM/xAs+1Jm+j1pEVnYlX
	 tsj5ufxEzk5pDyvYFKYsdbnZ/LEpQzqR+58f2O64ZypDecNKSdSyNvdtyEtyEFhc46NJw
	 56GJQ2YElkisn/G4q9e43aGVF0AvMjzvko0a+SscWvsZohZBT2OpTTXsYDov1ABn4cLv9
	 SpKOJNWPedQV9SLSfxrQoHSc81ul1YwaDscp3kBpzg9ylMTjiCY+hbDLbug+Z1gU7ds7Y
	 KfL6I1nyy8EXwPK3ur7AwteXUnxSvNtO0ZlAMZh3ErLMUxo+p578pK+g3xpNx3m4YFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591862;
	bh=EBa8tL9VqELkbKQ45/9odGG4ji0jIDPSfDvUuGkqbeM=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=U0Fi5jXZHPraEU3QPnmjqnDDgqK7csDa3Uz9R37KKkqkofn+VdVZP7+kD3CWSxttb
	 D0Zh73yjLb0g1eRtOWLLS4Lh4zPt6Z2X6WDwq09rLPN14UXtxqGIRPZw+Iy/ddnA8Q
	 r8x64YsdnUzw2G+11enuN9Jg9s/orv8EOcnqjptWpey5S18TWSmwCs4DgjsJCvG0rl
	 zjhNTMyeUhUlEXY8dm/sAiR4UJZEDs1cz6wT9sOvqmh3EfMfaOVt8Jhv1p8oJ2Y1s4
	 t5BJjVuvf/8P4tayLSK+UtMK4MfAydOWVRoBEanyjV812Ix9hsEo5ctKXSQ5n/tojq
	 qL+sYYJhvrDwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACE5080F85;
	Sun,  6 Dec 2026 21:17:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D51CD31F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C6D11400AF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BLM1JvpXIPW1 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:17:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D90440079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=dLIe+8/l
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D90440079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:39 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c554097da5fso166264566b.0
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 13:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796591857; x=1797196657; darn=buildroot.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dfBwU6j8v24Ccb0uuSSDcIScIXn9EOuxGZMC5EfJxbM=;
 b=dLIe+8/lf0BdBG1pSnqKBACsm5KykJyGlhyFTgz2Ix93tgf5d0J+d0L93/Hm1VtTVs
 hH1/eexwVdbPGB2dnx9Zim/tXLYYmSwO4XO+I7szn39Hji7r+IuLt2/9Fkj8QFJYH2qx
 uOnHJkGDB7If7xfX5xZTOeihhzrdZZjKJHMN74UqJzV53XeKKrclZKpv+cSxGcjq+7sg
 9/7z/lyS95Qamu/It32y2YQLLdlSPGowuqA04QorPmHxbLAfOj0yX6b3XoCHxmKgvRpZ
 DNvNaRkxpcm0Ni1EiuP80ItbiVWACPFwTFhhfNSFZnyz8TgTIratCjv+7w0f2f+lb4gJ
 tFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796591857; x=1797196657;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dfBwU6j8v24Ccb0uuSSDcIScIXn9EOuxGZMC5EfJxbM=;
 b=ZF+9tNVqFgjKwH5spdMHOqak8jNY1eB7O2WG/e/Kh4ttjVDw5fKcRx5Oj1EgkQSlpP
 F8DOs2HrCVyxhR7OYnMI1JYt/FLCh1w30WltMGFAZ1Oj51aISLQbyDfoQjSuZOixNtwX
 qTGCeoFUDP/4wbg8dHCxOpAxE+/K4masell6A1+IFs73Ii/Zq+w+DgaWZIG2I5pMfVR+
 eBvL0pv/kihXpAYyRnG3MSUBLrBaAu3Ib5VT4dTLeOSWrur+qcdB7gjWuzbr7vItx+Tx
 2Bjar9+2YbF64Sz01F+dcfwBudZQswZmpGMbfvFQsRILT+T8EJaaMFov327P8uO2fUcQ
 WewQ==
X-Gm-Message-State: APuU4Z+VjkRv4i7TM3Ul8hToaTv5z23AoEgJX0rN0XHygX4Eltz6pDK5
 MyEVWkPF7g1Zp7cFDTSbdHxgd4uyhc3Dwqy0iUpoRr8SlVjr8NOwos7Fh5F8TA==
X-Gm-Gg: AZFdTZfyjQfQDVIBfQsrTt3+z/MIoIBP0P6GI+kLgs7sWfRciPfSLsfIimaVJvWVXPZ
 WfukVnZEtjucIovMyoCEmaEjJEgy5W/i2+ddWNiUyDrKBvWoJvL0mW/4wCJcoxA5eQnjkmgfeUJ
 QdS9JrJ7Q5sBWvh1MgSSWxwdabYFfsEHCIjnROb/KZFhQ2O+ioYxfCV6Yq26ofCdgzT87hqcBcK
 iVjRzpf/3MYHY1iIMrphwSOR1UM5d12uSGNDLTRGp+brMTh5B+N7WSxv+PgSmENK2IQNp0TqC9c
 NgdDOTvIGhid+6yyjwzA089tbp4bwMUpXJ01xYt7dMihoYXIL9OUTbY+8RS5z8mKkWJME46VWyh
 Qu/rAavovyk+Nuz6MBYMSaQxUMeT1ikr3LGWe9C5LMPNGV1TeTqw66fZiDpYKXuapDxYbVzdEDN
 WaMY8w0Y6LDEiuGL87YttqaJQs2mODFZDdOrxyFupJojZFNoRuzjq502tFC8+TjOAw1Jl7OV6Lv
 4TrWxWkx38ue22WLwEa7TxQvu5jQGzN5ztwb2DUsl3r2TgmWWxsaSthw+Q8LDZqjvmAlSzYJIgx
 FcXGwLd01mvsLfgxpDhQa9DlGuETF86zRaSapAtwA/Rk1UR+YMv+er4NZ2flFpmeiY78woo=
X-Received: by 2002:a17:907:3f10:b0:c55:53d9:bd53 with SMTP id
 a640c23a62f3a-c5553d9c286mr98800766b.31.1796591857239; 
 Sun, 06 Dec 2026 13:17:37 -0800 (PST)
Received: from [10.100.0.17] ([102.117.150.74])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c52748bf380sm272405666b.24.2026.12.06.13.17.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:17:36 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Sun, 06 Dec 2026 22:17:16 +0100
Message-Id: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBQFf4V0bU1bXsWV8TcIC2gvcBUoaYFoC
 P9uwY0mLic5M2clDiyCI5dgJRYWdGgGD+EpIKothwYoas9EMJGwjKfUGvWgI9KoolLJLKq1zMJ
 IEi+MFmp8HrG8+LCbqzuoaS/ktxk7bY2Zin3copuMfR3HC9+Vvx8Lp4yWXJcRAIvjJL02fYndW
 Zme7B+L+Fbljyq8KjMuWMyYT8C3um3bGyQaaFP8AAAA
X-Change-ID: 20260917-rock-pi-4b-8c894fd89348
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v3 0/3] Add support for ROCK-PI 4B board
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

This series adds support for the Radxa ROCK-PI 4B board.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
Changes in v3:
- remove brcmfmac_sdio-firmware package and add radxa-firmware package.
- board/radxa/rock4b: remove brcmfmac43456-sdio.clm_blob file, now directly available
                      from radxa-firmware package.
- board/radxa/rock4b: add post-image.sh file to generate images for both sdcard and emmc
                      on a single build.
- board/radxa/rock4b: update genimage.cfg to create vfat boot partition. This will allow
                      generation of both sdcard and emmc images on a single build.
- board/radxa/rock4b: update wpa_supplicant.conf with scan options.
- board/radxa/rock4b: replace extlinux.conf with extlinux.conf.in template for use during
                      the generation of sdcard and emmc images.
- board/radxa/rock4b: remove copy of extlinux.conf file inside post-build.sh file as
                      extlinux.conf handling is now done in post-image.sh file.
- Link to v2: https://patch.msgid.link/20260918-rock-pi-4b-v2-0-89120500a1de@gmail.com

Changes in v2:
- brcmfmac_sdio-firmware: account for Thomas's comments regarding cp
- Link to v1: https://patch.msgid.link/20260917-rock-pi-4b-v1-0-a1da4ee05567@gmail.com

To: buildroot@buildroot.org
Cc: Jean-Paul Etienne <fractalclone@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

---
Jean-Paul Etienne (3):
      package/rockchip-rkdeveloptool: new host package
      package/radxa-firmware: new package
      configs/rock4b_defconfig: add support for Radxa ROCK-PI 4B board

 DEVELOPERS                                         |  6 ++
 board/radxa/rock4b/extlinux.conf.in                |  4 +
 board/radxa/rock4b/genimage.cfg                    | 39 ++++++++++
 board/radxa/rock4b/linux.fragment                  |  6 ++
 .../rock4b/overlay/etc/modprobe.d/brcmfmac.conf    |  4 +
 .../rock4b/overlay/etc/network/if-down.d/wpacli    |  1 +
 .../rock4b/overlay/etc/network/if-up.d/wpacli      | 50 ++++++++++++
 board/radxa/rock4b/overlay/etc/network/interfaces  |  9 +++
 board/radxa/rock4b/overlay/etc/wpa_supplicant.conf |  8 ++
 .../overlay/etc/wpa_supplicant/wpa_action.sh       | 20 +++++
 .../patches/linux-headers/linux-headers.hash       |  1 +
 board/radxa/rock4b/patches/linux/linux.hash        |  2 +
 board/radxa/rock4b/patches/uboot/uboot.hash        |  2 +
 board/radxa/rock4b/post-build.sh                   |  5 ++
 board/radxa/rock4b/post-image.sh                   | 19 +++++
 board/radxa/rock4b/readme.txt                      | 91 ++++++++++++++++++++++
 configs/rock4b_defconfig                           | 63 +++++++++++++++
 package/Config.in                                  |  1 +
 package/Config.in.host                             |  1 +
 package/radxa-firmware/Config.in                   | 15 ++++
 package/radxa-firmware/radxa-firmware.hash         |  2 +
 package/radxa-firmware/radxa-firmware.mk           | 26 +++++++
 package/rockchip-rkdeveloptool/Config.in.host      |  9 +++
 .../rockchip-rkdeveloptool.hash                    |  5 ++
 .../rockchip-rkdeveloptool.mk                      | 17 ++++
 25 files changed, 406 insertions(+)
---
base-commit: dfd57d45027317b78bc58990c69770b3356b4194
change-id: 20260917-rock-pi-4b-8c894fd89348

Best regards,
--  
Jean-Paul Etienne <fractalclone@gmail.com>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
