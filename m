Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD91C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O57mDWg6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rn8pr17r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8340A60AE7;
	Wed, 23 Dec 2026 14:52:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gX8RZKSQ3PM4; Wed, 23 Dec 2026 14:52:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F8D160AE8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037527;
	b=HLK8OcE88wQ4wNfiFP5NyvIA5+dwZ6CYpbgCPzegH9PjmLP1lZ31c5OZby/gXdZrMDHz
	 FbFSLTMM0ubSIivNajm+g9WVhKWx0K1CcQY5Hhwow8zjO/UD+2zYrGB+khlRu70RmsIof
	 lFVSAPOHgJ33TcY5PDJ7P2H0SEkWEfyvZcuTZcA7YrbrbqRsyI0VaSsWypsAe21qRduZl
	 RHS+5FK6mkEtTNm8+xIlOKJ4bFSogVvrG172f5AXUK1XEiFeVnIaamApK0b8ZXkkZ86lC
	 cCm7fn1yATegKc47ImlH2NLU5iAEg2mQzq8viNx+xdoGFQ5zNJJdhauoOETZQGpSmUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+SKtLcxaTC8cjKPozZ3gNOEYuGkW564DcVXY7GzAV/s=;
	b=GNzYFvrlsFOSnm4DXZ+PeOpjSdUeTtUsCFBbNIBcARFtXhRgUaZxD3e2Gtn7Pja6V/h9
	 LILwCMMZwJ3FLaqr6PA9cR2mQiwM3q8C8fvAicLfNi8EGxo3YcK6mB2iUN6VVJMuqEVbY
	 L1mdeHPItbZg9noVq5g838su9nS5QGzaNQazA1D7A2jtBYmaj9z+ri96H0S7FkGoog0EV
	 tIfbkAL4ZcwEcdrWBbFV/EjaixMuf+XtCeYXfefTAOBJnf2MbMbZ7memAzvnRcs8v4lSf
	 HCYFhcAo6mo/CKPDgrJESVk/T8A1jTPPpKYiG08eurM4pOUFSRkVcKZ4BctBOJesV3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798037527;
	bh=+SKtLcxaTC8cjKPozZ3gNOEYuGkW564DcVXY7GzAV/s=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O57mDWg6/0oS81WJ7NpryGBbcO4AXOFaNmeoI3OszFnmDWFfAcQIbxtLJ12T0nRg0
	 249VSVuSgdKbFX2R1fMz35Ikc5Ih7Hq4yO1cR8cO5syb728CmIltEIJneLD6KoPLGh
	 7qY7wNzaCxScxnjzLeRLljnj0Sw18PwwmrxrMjYCjHtDLfdUhDEFxVY2X0Z2/v2FvX
	 vcSEOvuh0EVMPL8GSgRCinLlXeYtOFK/hh4PqwHyc1Qz+JLSLfyfj8ANv6iLkQQpJm
	 RK3kPNHakCbB5Ozmb8/c9vR/4FPvBR79QUxM8bjCbD4Q5xFdyLF+fIxNJy89OmUYGm
	 jnq+Db0vjfBmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F8D160AE8;
	Wed, 23 Dec 2026 14:52:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D0EE2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E94B40B3C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j8rSMWJzLv_s for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2B5940B3B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=rn8pr17r
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F2B5940B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:04 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so15595965e9.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798037522; x=1798642322;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ugojotq2+4+bPsd7RnMi4RPBAN+ilM9NnrDeRzfNk6E=;
 b=rn8pr17rt3i7E1eF277sV+UppGmLKnNeDsEUmQrZFoOxuoXSXTTWFT2/yRuIt6dkJT
 aVifNQMQr+ukUllvqeidhfJDbooyKwyq9elnPjUnqN3EDGATl2E3LVgGD9U0NSJ0/dgd
 us7AqzNs8Sid/GSz4AwHLYrtcZ5Rfs/r05J+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037522; x=1798642322;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ugojotq2+4+bPsd7RnMi4RPBAN+ilM9NnrDeRzfNk6E=;
 b=okerlKiGB7yfbXTBHGqLO+qYqHbap4vJPgmEnR3VXc1rLiGAXREtQbQX7jo2wQYUIq
 ZW39LR1YTv+NKtJZ7qRLrr7+5NhLtjGtBXXGdJv/vx0Z+k7PYsI929OEcylNxTlAdeIB
 4G9ATtVBD7gS8EpsUl4XxWmXt2ZfbozvMhvF5XlfMhrjH6GiumZtncM9xlDubdS6yDVG
 mIL1bvK2t3XCo1NuF3Y5OTF1E848kU76NZxmz3LoH/gVcmhmWRNqCfUXr5nfu5BLxJvI
 d36Ig0sjGwW2pPses8OUBoCN8oExEcj3Je0r0UUmYdqFCqeOkjSf7g+VcWvX2uIa1hRE
 QurQ==
X-Gm-Message-State: AB4q+uHwruFiWfceUnmch3hjdDRRYLnnRu+BB89M8OMJHgh2PQc/ZW8t
 hkoO5vn660n5p0z1EmV/Wqrnny6R7dtG+n0yv9vFzNAdfDHJNPbZFltWuZofU3IblpspeswIq6u
 XBPSt/D4=
X-Gm-Gg: AZFdTZet8MKEe2K12+gcmqx4C6xUzULZczC6olV8ihulSMa58BfZfjRSwWhY1S8Gx/J
 tgkU91qyrxdNx01ZFz5VcqA006Bx/ErZPeQ26boaVTMc5NxDAz/9tV27gLvxLalym705K3m6Y/S
 D8xLPMcQRgfVD4T491cZxUCYTB1ugsj5yfjM1sVGKV2sG/jWFvCSMVrB9OLN6KFEb+xBBqXwdgG
 F9UBii0nAK8g5AoOZLkSs9lQBj+XnOCQUlkbqnIbA7Vbp176EHwIPNNRRVjffqtBB+n/GMrSIDy
 JsjSRFXnYpolmY8y+/ucIRoA9mzXgnaxNKNqsa4nNo7hWOwVVNrZJMdyoEU0y3fGleyv1hZTxZA
 Maz50b0E2ubeRbe1w38FYyY7A7rjh4+BUP7Wj97i3mJT76+y6ZuWkkGtry5TgSpk87YEOU124pc
 2JrPOknwwLIJdyNlFYybJ1W9OpNrIkj919zU2xYW7gFa9Osuxhb3we25lTCWOrBVJdctRt/pSc5
 QvSsYbCo489KQr1shDvGcgrEKLxgqH8NObXGuK2ipNjfaqB2maWKCXA3kXgzu0dKhF5pPaTpwgm
 MjSsBImcktXuQTGjNyzs1yklRwsunyrJ7xdmzxnoe+uijuP27JqC4OYx7VHMKnfdtC5XngjQmO9
 VShagLglUokXX54pMcPTl9lwSeYzCQpohPfXovVCZe7hPL5HzVJpYG0SsNCWvnB5ACMhdgCvMT3
 5/8NRQKipzxT5I4MG5cNuTdsHhnEKdkCyv/DaW+4cKWR11No1KBg==
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bdcf8c1d01mr111624775e9.16.1798037522542; 
 Wed, 23 Dec 2026 06:52:02 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29884135f8f.30.2026.12.23.06.52.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:52:01 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 15:51:47 +0100
Message-ID: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 0/5] Add support for the STM32MP257F-EV1 board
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a defconfig for the STMicroelectronics STM32MP257F
Evaluation board (EV1), built from upstream TF-A, U-Boot and Linux, with
TF-A configured for the FWU (Firmware Update) multi bank support, as in
the official STMicroelectronics Yocto layers.

Unfortunately, it was not possible to use upstream OP-TEE OS as well,
because it does not support yet, on STM32MP25, the STPMIC2 PMIC and the
SCMI voltage domains, which the mainline Linux device tree requires for
the microSD card supplies [1]. Until this is resolved, the
STMicroelectronics downstream version has to be used.

Patches 1-4 add what the defconfig needs:

- the mkfwumdata host tool, to generate the FWU metadata, and the
  fwumdata target tool, to inspect and modify it from Linux (1-2);
- the STM32MP2 DDR PHY firmware, required by upstream TF-A (3-4).

During the review of v1, Kory asked whether a defconfig with the FWU
multi bank layout is suitable for Buildroot, since the FWU metadata is
not required to boot the board [2]. The layout follows what OpenSTLinux
generates by default and gives an example of the FWU multi bank boot
and of the tools added by patches 1-2. Feedback from the maintainers
on this point would be appreciated.

The series was tested on the board, booting from the microSD card.

Changes in v3:
- Rebase on current master, resolving the conflict of patch 1 with
  commit 6db66503c006 ("package/uboot-tools: install host
  fdt_add_pubkey with FIT signature support").
- Fix the check-package warnings on genimage.cfg raised by the checks
  added by commit 51e664ce3ca9 ("utils/check-package: add checks for
  genimage*.cfg files").
- Drop BR2_aarch64=y from the defconfig, now the default.

Changes in v2:
- Rebase on current master.
- Drop "boot/arm-trusted-firmware: pass HOSTLD", superseded by commit
  84bfd2ff64f9 ("boot/arm-trusted-firmware: pass HOSTLD and
  HOSTLDFLAGS").
- Collect Reviewed-by tags.

[1] https://github.com/OP-TEE/optee_os/issues/8027
[2] https://lore.kernel.org/buildroot/20261022151358.2260712-7-dario.binacchi@amarulasolutions.com

v2: https://lore.kernel.org/buildroot/20261125164127.863713-1-dario.binacchi@amarulasolutions.com
v1: https://lore.kernel.org/buildroot/20261022151358.2260712-1-dario.binacchi@amarulasolutions.com

Dario Binacchi (5):
  package/uboot-tools: add host mkfwumdata support
  package/uboot-tools: add fwumdata target tool
  boot/stm32-ddr-phy-binary: new package
  boot/arm-trusted-firmware: add stm32-ddr-phy-binary support
  configs/stm32mp257f_ev1_defconfig: new defconfig

 DEVELOPERS                                    |  3 +
 .../stm32mp257f-ev1/genimage.cfg              | 55 ++++++++++++++
 .../overlay/boot/extlinux/extlinux.conf       |  4 ++
 .../overlay/etc/fwumdata.config               |  4 ++
 .../arm-trusted-firmware.hash                 |  2 +
 ...-arm-smc-id-of-the-SMC-watchdog-on-s.patch | 53 ++++++++++++++
 .../stm32mp257f-ev1/patches/linux/linux.hash  |  2 +
 ...2mp25-rename-the-PCIe-bus-SCMI-clock.patch | 44 ++++++++++++
 .../patches/optee-os/optee-os.hash            |  2 +
 .../stm32mp257f-ev1/patches/uboot/uboot.hash  |  2 +
 .../stm32mp257f-ev1/post-image.sh             | 20 ++++++
 .../stm32mp257f-ev1/readme.txt                | 72 +++++++++++++++++++
 boot/Config.in                                |  1 +
 .../arm-trusted-firmware.mk                   |  5 ++
 boot/stm32-ddr-phy-binary/Config.in           |  9 +++
 .../stm32-ddr-phy-binary.hash                 |  3 +
 .../stm32-ddr-phy-binary.mk                   | 13 ++++
 configs/stm32mp257f_ev1_defconfig             | 65 +++++++++++++++++
 package/uboot-tools/Config.in                 | 14 ++++
 package/uboot-tools/Config.in.host            | 10 +++
 package/uboot-tools/uboot-tools.mk            | 20 ++++++
 21 files changed, 403 insertions(+)
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/genimage.cfg
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/overlay/boot/extlinux/extlinux.conf
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/overlay/etc/fwumdata.config
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/linux/0001-arm64-dts-st-fix-arm-smc-id-of-the-SMC-watchdog-on-s.patch
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/linux/linux.hash
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/optee-os/0001-dts-stm32mp25-rename-the-PCIe-bus-SCMI-clock.patch
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/optee-os/optee-os.hash
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/patches/uboot/uboot.hash
 create mode 100755 board/stmicroelectronics/stm32mp257f-ev1/post-image.sh
 create mode 100644 board/stmicroelectronics/stm32mp257f-ev1/readme.txt
 create mode 100644 boot/stm32-ddr-phy-binary/Config.in
 create mode 100644 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.hash
 create mode 100644 boot/stm32-ddr-phy-binary/stm32-ddr-phy-binary.mk
 create mode 100644 configs/stm32mp257f_ev1_defconfig

-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
