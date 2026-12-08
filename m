Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D256606A33E
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 14:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Cp0ePF16;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUpKXci4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E989C405CF;
	Tue,  8 Dec 2026 14:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPCbwqdS6LLW; Tue,  8 Dec 2026 14:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EEBFA405DA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796738538;
	b=oNFScYJNteR1G1AzIIMQTKoQ7uKXP3X66PLmaYckR3FU5pV8R68qJiMYUMJHnco4Fqtk
	 vnUSlWbUtruMbQ9en9dn1jJE1ZyWrROlEghDSffe2JVZMU3XPgn0NViPBxhKhFi1aRNQB
	 aPAUc7N8FG90Ooh3Jc8XQhXhCNP2u08Et+iU0sTINhixLaLUZYzmcLlqjSgkh227iUOCj
	 9RCF6YPviijNmbH3mkKUQyNQCS9FVGAFcAryU0p3f/ENPg8nrkC+EsHFfCks0zK/cRVCv
	 0SedOFGd69sYU1wjXfLaFdqtILOKWxL8okR9FeYOfLmbSbuga1/ffxfs3W5M7v+IIxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796738538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TWxzXyn9CLM+P40hQVRUE6Z2OHgK7yT0sTDVJM1Fbdc=;
	b=UEdxH/GqA/ecWUYmbpZDZxLAp6RQiGBAzCM5SngAlWX87soousr6iXY5bUBT7Fc207M+
	 Cx722O7T34uIOZ8yt6aEsJn/Z30VUoBX/gGSapU6bK0zbSGvVUyJqufKnVTrda9hHCaq/
	 4AsdtawstN6pwrQr1e/JpdDcOs6zYS1jcG59o2qsMWr7mTAZKBgIvxHUy4PBY3Cjb3Klv
	 ZYCFgkhDAnVW4xCUMyDpjs3sY71m/d6oxgKnCoimaWEt/DCwBPqCXVxg//aVNufBLPA9D
	 BUoIjHd8KXZJmymsPOFMkzdv+GmQismMgH4YFIAvKvvg6S3y43fjhtAKG3YR8h9bEPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796738538;
	bh=TWxzXyn9CLM+P40hQVRUE6Z2OHgK7yT0sTDVJM1Fbdc=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Cp0ePF16Yqypabc+k1N5xSxkG/U17fySvtlEcFGkGkgJgT6t+oY/E47neBfruT96z
	 fCkH7eWq5jWdDSzUGV9nXVtJLrBb3RwQ+SgQDKihcfTo/zyJ1ncx4bcxA6JLIvAvW7
	 Rff3bQVnN3ZNys6GT8s+b/sEk3QuwO2dpaULBrQg7CWkjf1cI8a55id+NzdXHzvqBX
	 7KV1kdGthqVHYUKCzGzeClDNajAzGDlqifXaa6XD8uxx34o+J37ix31m92KJsLlgoP
	 1Fc81uKf34v1rUC5xYvM2aavUOzF1jyCb0ENIBLevqtQ8CYYwfJxMEBL0sd/EsatgQ
	 1yIjG7VZ15fHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEBFA405DA;
	Tue,  8 Dec 2026 14:02:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A48C317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2DADF80E5F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 448R7I3s64k1 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 14:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0185280E76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CUpKXci4
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0185280E76
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:15 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b894d9a075so4727668a12.2
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 06:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796738534; x=1797343334; darn=buildroot.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SyFfel4LjM2clQpoB3QfjFjNbMLm6Wg3kUqhm37Xy38=;
 b=CUpKXci464wky7S0xmJ0uT+DaWgUNz90gcSZ0rauG7s+5tnEmwjArbU/VXvGf/n8ed
 IdwF37t1bRUWUp0OoJ7fSI5cYOXLdAkHqYpHLWl1qie/AjM53T0Bammr9UZtZrNmCWAn
 j/Nh+5REhjmsnzYenR3MuHOeQ7ny1QVnvwM+yrZFcclm7zewas7UURka8NTahelhp9ML
 t0gcz3DVCg5pFvDKDPaw3C2fMfBNDA6Is1hBL99RvAp5vdVdR9joi9L0WNnpnQ4gNi59
 nEt1Xdp9TLeemBFk08gyPCR5OS5ZTaHouvnYNZXBAy7AoWLWIuF+RBzczhMwVUxeXsHh
 aJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738534; x=1797343334;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SyFfel4LjM2clQpoB3QfjFjNbMLm6Wg3kUqhm37Xy38=;
 b=rdnadS3KwJM+nCpzDrHzOODMnfwArvUYnhY/LrUEIXSSXgW2C8vPgx1zf/Yn6vTL5h
 xeM5TLTZGyWgpxVPN62GXJQWzlOAdeQnPSUjrUgmzC9XpDG/6WYcTW2HKLO7LsL1BW4T
 1dFVNExRHNpLcrlzr8sccHmmgnou8aja5FlNBnMeOt4foM7HMdvZ+EKZ5vtmmZygxZmy
 RpxPgSbt+Lvv7uozNz3ErQHqBzG9N+Pm/2aDHtfWecki7OPS2Sp7ea1uxQH2RPf6YdFM
 FwZVfXgW6+c6xyIuehzE4JwHWwSnvB4FbzegcPaEoeoZuwAGr5w0uTsZvyTSex6mMStD
 ZJ3w==
X-Gm-Message-State: AB4q+uED6+erRYEtr5dSPxaq4wVQ77zloA7ucasxnNZclWnLgJ9/pPhc
 SKIVG7dlr7rDCeocg9n9KY2zeSXo/FHPAuj5P0LQOqzvpzFT6QodjyA7BSiBdg==
X-Gm-Gg: AZFdTZcpFpCzcXlbWWsWK/qQfrRCBeIwAptHUUw/8ewIqZkn+wM4cO8rBibJXaNDeZM
 yKvzBGjcBTyHLt26WycGz+I8sbcpfCDX2KIpPLFdGc3q1V8uy1UudRwf26+cq9SG1u2YTqhDnwB
 YhJctYUl8Y1JErQnKezwnRHXZkyouR4ZCgiPsoCqjQ+/d0lT9Akj+yUeFsDP1uJ3mgzpocOKREU
 WVG6B1kFPt9AvMGlm5MQQ7E6MyRcMc59Nle0f5IVacVqWNT+pUVfNWq6FEinPUMW0aAIAjnae2/
 DGUaA16+VcgGW1b3RNEQZTf1sRNuDUes5pndeJCnUWY5c56eItIjaoX6GhZ+QVcC6uG0wZguh5R
 lRLmnMhYzBcQcE5gWCJsbR3oILXOrKPtBlmbhEnULR4hJXaQXp4MeVpkK6szgcGuq0nxQT5LDbo
 jCJzz3I1GXJA4ejVdD5D73QCPCXk4/mNR6MqeaSfZqwoJk1wGtvAJLNeCdrTjQhxQw1KSFftRLD
 hotH48vbdnap8PbiqGeT1qIuKpHJ4f0nps3Xv2TUD4ZWsnuiEP9S+4/k8oXk5gUr5AYUTzbG1ca
 k6jFz3U5CPxr5dhaBgA3Iu5M01rkQQ73SeWeuKtbBJ43EH+TXmQnr8JhUmX/LiFHoF9T0wT6fSA
 7uO1HhVT5/S7+o92k
X-Received: by 2002:a05:6402:5d4:b0:6ba:b1ea:398f with SMTP id
 4fb4d7f45d1cf-6bcc125d314mr8044735a12.10.1796738533075; 
 Tue, 08 Dec 2026 06:02:13 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4171725a12.33.2026.12.08.06.02.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:02:12 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 15:02:04 +0100
Message-Id: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ7CIBQE4KsY1mKAAlJXxmsYFy089PlTGqiNp
 undpZoYNS4nmW9mIAkiQiKr2UAi9JgwNDnI+YzYQ9XsgaLLmQgmNCv5ksZgT7RFKmtqrCmld6Y
 spCEZtBE83p5j290rp2t9BNtNC9vNFc8uhtDtpvIBUxfi/Xnc84n8/eg5ZbTirpIATCm9XO8vF
 Z4XNlzI9NGLT2q+qMjUlFwwxViegF9avGnu6C9aZKq0V7zwzoPVn3QcxwcmhTUONwEAAA==
X-Change-ID: 20260917-rock-pi-4b-8c894fd89348
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>, angelo.compagnucci@gmail.com
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v4 0/3] Add support for ROCK-PI 4B board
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

This series adds support for the Radxa ROCK-PI 4B board.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
Changes in v4:
- package/rockchip-rkdeveloptool: account for comments from Angelo Compagnucci
- Link to v3: https://patch.msgid.link/20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com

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
 board/radxa/rock4b/genimage.cfg                    | 40 ++++++++++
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
 package/rockchip-rkdeveloptool/Config.in.host      | 12 +++
 .../rockchip-rkdeveloptool.hash                    |  5 ++
 .../rockchip-rkdeveloptool.mk                      | 18 +++++
 25 files changed, 411 insertions(+)
---
base-commit: 71d8381022874fad78d04f2a142fb46725f65011
change-id: 20260917-rock-pi-4b-8c894fd89348

Best regards,
--  
Jean-Paul Etienne <fractalclone@gmail.com>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
