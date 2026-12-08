Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60893606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 19:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZQIKNFdp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSMtjnrq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34D2C6088B;
	Tue,  8 Dec 2026 19:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1fBXkeXjttF; Tue,  8 Dec 2026 19:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2391560A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796758466;
	b=ksSo5h+szk5Nqt1j3aG7piNOVMKatlPq3eHBhieTjafd0uBAvudBLA7uJp5Q6UR0yCLS
	 zGKKKObGwHmmoiZf3UkqLiBZ/TGlVk0kRu45JHUqeLileEoPSxfB94T5Osoreeo06NMRZ
	 +7NQZTv0iwZIiqnp0tHuxHCZy69lGxXD5eO7duR3LmQk+SYvGjWIpr/1LC+OOFCMDnlIr
	 qm2EKl6b5rtmKZQZcJA7B97ZMOPvWZemUeFL700am4Crada+U6GEwmX6L3dCuZ3wiZgJo
	 TaENhVZrp4nG5l4HypjIxqWHJ4QZmMJaEn68WDmlRUj2qa+cA08EFZ6OO8dzePlTNWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796758466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KPGonG+oK2DYff+75f3tpgdUY+mupmZf3/ut9h9KOeM=;
	b=ZF/qtphGS5AfDUFJqYf7t1UvEnVplYNMt05h21qIsXSOYIMgmkktQEPjtK35G8350jPq
	 ONEJ0lPhxsEVdqMU4o+q/CzGLwlmTNk5cReBvwUjiprBs49Sp0ozxET2zeB/ppDUldS8X
	 QN2eNK5fKoWX0dXSg0ni2JmBM0MiUrC7Ss2e+2I2Qnc7Gq6u5sEAiwcbrGh37Lv3nd/+d
	 2nENgw5eC7rfU9h3pqhbNQ882RnzL3sd20TTu5V8hSGpjB10WZLbIjnt/s3arPkneyr7Z
	 420v5Y+OzoGT6uhNZB3DViJGd+3Xnj3nPDiS3SwxqctVd3fQ++JIHlyzbFsoPWxFyTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796758466;
	bh=KPGonG+oK2DYff+75f3tpgdUY+mupmZf3/ut9h9KOeM=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZQIKNFdpfxIECNm2Utp4L8rX1BZjQ7c1o44hPXLkz4pkx21s9M/cwAPlWxCOoT8Sh
	 HsCL7JQ6abYq9rxQ3HBZdO5BAy+erMh8KRBtuUxSu5VhU3bGw0r85FmyqQfExtHzXr
	 DPsMgI49CqqRCe0jLVrj1KCT54DCkUB2ebKj7h54/woq1dHTiP6ELMhFe5PHCqXc1D
	 /w1gmma/Lrg0e4Qjq/VR4lOHGg9Hx5Kl8qtcx3Ck9qZlbiWjQZQROUggp4kAmdEjWn
	 EeC00aPUKB5lP82l4ApzzKse/Q2cShxhudBfxbi4/syM2ffTXUivXt1/22nResxuzP
	 iSlwe42CCFrJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2391560A8D;
	Tue,  8 Dec 2026 19:34:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F7CE37D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CC0D405B6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BqtDoVNQoORY for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 19:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F24B64005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iSMtjnrq
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F24B64005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:22 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so15714666b.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 11:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796758461; x=1797363261; darn=buildroot.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iSLJpkO5DNszTGWhpuPBqtWOkKPSPemXIAfew1LSxWI=;
 b=iSMtjnrqR8cU3ClTxCHqz5H5/mV37hPll7YEhsVFAZ6nNiNvFM/afz9S8pTOR0bzVQ
 yWngfbSaHUVun+Mo0I0jibcyUA4yMpDgv2Pi0P/YF/GjcVCZlX37IoZW0w4KbNIrVypE
 zUTLrXaJn+mI/h12o9gpA63lsSiN+mMh87N/fYuVMlH+6akS8dALCiiM/L80gdcodAlU
 wnvwflYk8uQf+t6QM8+z8nciLOjXaUPy4ELQ6SlZSr4G5N2gxQFcqK/TvDMqc5ovQdUi
 sqT4ZyhdQNUW4dKtxJ00nQf30I7g2K5vxPEo6ApgDwKtc073OxJmNH6nED+svYFDMP2R
 /ovA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758461; x=1797363261;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iSLJpkO5DNszTGWhpuPBqtWOkKPSPemXIAfew1LSxWI=;
 b=K+N2cJcDALAHaTEksCe5C7R8wzOCS2vCji6REIBjWKgzOqfUHBiRJvDocH4AhNUQOZ
 pgBhq6OIGV9YAb0jSJeV5lX5H527FPZZW8IqWCWvVsyImLDmtLzkYkljN4UEak2KPSyk
 p5hHAMLYqi4NJBb8/zX/Hp4L4m1N/qiWavJ120o2LTFMoACmhqdDp2Ugp6lI5rGUOoWJ
 8DvHTKjLQ8g6zj/Wrb9DqtBMsnfOHCKHJewhUwPEfMZCd3Pg12sqqlp6kvW/OWkO10MK
 Be+aINLX+regvuJSemSNe869SuNp5UCp4juoJ3nSSwyZl2punjQfSLfWAiDDRLKZVO0h
 u2qg==
X-Gm-Message-State: APuU4Z8LWo/Ax50Oab8gxWzt4yAftqWbJ9nT1hyoOV+PD+Tob44kQttl
 90rx5VzWFyYfpqQoc+P43PKv/eOpXNrh4TgxNX6bT6LUK0DltBG2NMGLyo2kPw==
X-Gm-Gg: AZFdTZewtjvgx0WfLib8ngIvfjpQUUDIIhI06j0mu4ikkzOcF53WIxZ6YPdy+7057TK
 ri1JkgS6b+VCvT2INYFedIRbETEyJQ5iIXQ7+t2XQPt6tRY3y/iocX4ALvJ+hqzax2ij9rkk/Pp
 3eureLwDoyp6fWkMVDdpc6+IzjchN0UVmq6ZXtbaDT0RMEeXLPqJ3zJDVSoJZOFsFquaVSygG0o
 8FVoh5TMfvz1gRrnrJWM+ADYT5+XU3yzLLvWD6CrIqEUhGX2BAaADlcAYgGXMPfRQb+ASeCcHkm
 gMrhfeSEwLTx1AJ/Fvymyf7xNhD8Hz1Yjbr/h88BgFa0c2V7qxHBDtFwTbFJePJKP3fOYrFEEgd
 5r3iTun8M0RCnRKX5aogLUB3ipxFdeprQuwIOvgZnGdEt49rf2FQF7CnXwlzr/Sx+yQrgHFYWDR
 J+wIYvrWIEhju/SGuzT3XO5tO+8TyE0FLyWjs4bGO7ZVri+V6pcrLl6yhm0UA8qVyuAt6gMqKkx
 2Vb3P7okzS/jsMzkxrkwueX9AW8EGChTfQeKfWE6U8auE/eswvAQzuvljD0P04FdoWQV7rzflxG
 yeZIpxSXj93Nhk1DIB5aSUgFbm3Fc7DrMm85M/+thqNubthLUO6bGJhn+veDgzg8x/MLFBQ=
X-Received: by 2002:a17:906:f191:b0:c52:6c3a:58e7 with SMTP id
 a640c23a62f3a-c55960f5ae2mr35325866b.14.1796758460645; 
 Tue, 08 Dec 2026 11:34:20 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c559798251csm7256866b.9.2026.12.08.11.34.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:34:20 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 20:33:59 +0100
Message-Id: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NzY7CIBQF4FcxrAfD36XgajKvYVxUuCgzKgZqo
 zF9d6kmpjWzPMn5zrmTgjliIavFnWTsY4npVAN8LYjbt6cd0uhrJoIJzSxvaE7uj54jVVtqnLE
 qeGOlMqSCc8YQr8+x9eaVy2X7i64bF9Y/l3jwOaVuM5b3sXQp357HPR/Jvx89p4y23LcKkQHo5
 nt3bONh6dKRjB+9mFIzo6JSY7lgwFidwE8q37R29IzKSkEH4DL4gE5/UjWl81dVqWUSVBOUgwa
 mdBiGB1uXzA1yAQAA
X-Change-ID: 20260917-rock-pi-4b-8c894fd89348
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v5 0/3] Add support for ROCK-PI 4B board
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
Changes in v5:
- all patches: add change log as suggested by Angelo
- package/rockchip-rkdeveloptool: account for comments from Angelo (see specific patch)
- Link to v4: https://patch.msgid.link/20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com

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
base-commit: dbdbf250f16b959c777813e0c600af7ad48f6a38
change-id: 20260917-rock-pi-4b-8c894fd89348

Best regards,
--  
Jean-Paul Etienne <fractalclone@gmail.com>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
