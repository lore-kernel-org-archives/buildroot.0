Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BC3606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OMyFnaQ9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5334140401;
	Fri, 25 Dec 2026 22:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LYAXkDGa-aCf; Fri, 25 Dec 2026 22:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 52E5640450
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239202;
	b=WvBVTEfzynUDj71eakv6P9NmHztDeSYFIUvcyFJSsYHw+XtKdETEgWvRlAsMyXnVB1Qy
	 B2r5SSSmv4x/4O3s2X0TOQUMLAEmCJ0wgSUhrDAeybC0DA8cPvBb7d/YUceD8+wklpeiG
	 ATVxWBQsNqm/x9/G6SS/LsGy6MLdGI6uJYVHlwVp60a8E4vtNNxW2IgrzynmC+MGlQmkl
	 zge1UxB0LfG3Egwy2g73b9q8ruR0JTPaqha3YBUgKMOIBE+7zdRT+0mX7jdoAY2cCB4ZH
	 Grgrnv+zVVR2cDDz53iYKgiQtO8D4iwFG7X2SutPoi8ICfV3XhTV09EdhFP06+FPxwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VgvHNTIcgVo2Nsk61pnQ3kv5wCb8udiii7AwFofhO28=;
	b=pIjp0U6nEJ6dWCLteDbKiAy9TllKpj7qPGmwyGBXbziCm6V9KGae8czYBcpiZ4iUAaXZ
	 swDqgawmQvHXUSDKwwUkmp6gFh6ax3MBjzGYZI5D4EWrHUI6nVwXdC4AfCFBKyvRqmK8S
	 b2OQMW3xM5oKexJ0VbO4TAUFbWQQe0ZUAc/H4kC+Sp1X0JDpEHF/83MbPR1o4t4zspTeL
	 8qa9x3LV6PnsPyPx0TKu1pU2KU5USpbRAs4RF5xyzJ5Dlvpef56EMwYdC3pWHwfe1Q9No
	 WsL6V8bX2nBhD58diWVtIx0UQTBPzBKR8PSsgxJYG+I5MUWZrffspvV1ptfc4NFVCmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239202;
	bh=VgvHNTIcgVo2Nsk61pnQ3kv5wCb8udiii7AwFofhO28=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OMyFnaQ91MC0jknvlGwHd2lGaypr1xDnLVsvX8UCSm8VCDrjdeKPf/Z5aVpsDy2Jn
	 ss3xvBYg3TUvHj9WVAiAFF9ToAdHbJLbwddzyhmc4dAf9wdrvNKCctmT6C1nfNdOWX
	 3LHGZG6JhILSIpZghK02MAyk6tY+zc+JIYbs3qVaa+qUZTrNfNuwg9z7sQJ1PRoTmJ
	 2jIvXxRoF9wtRdYDxOXI87bggVTTItWIlWwaQrymho/S5hAIdxgQl+Gcv26G9tM9wZ
	 8HuDnKahX+Z8rWicAitCQBOvaYTdjpysAYnTrDFARYIVSjGeonqaiAhP3YZ2KNfViI
	 Rhlm/7oBjGxFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52E5640450;
	Fri, 25 Dec 2026 22:53:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DCBEA266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1B4980A48
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wvURBcv6Obl1 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C77A2809E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C77A2809E7
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:53:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6446DC0D639;
 Fri, 25 Dec 2026 22:53:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3C289602EC;
 Fri, 25 Dec 2026 22:53:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 414EE11550051; Fri, 25 Dec 2026 23:53:16 +0100 (CET)
Date: Fri, 25 Dec 2026 23:53:15 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay7zXGjGSYLBvvRa@windsurf>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261102152258.1948796-5-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261102152258.1948796-5-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 5/6] configs/sipeed_lichee_rv*: use
 mainline Linux 6.18.60
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,UPPERCASE_50_75
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 02, 2026 at 04:22:57PM +0100, Angelo Compagnucci wrote:
> The D1 support is now in mainline, so use that instead, as done in the
> nezha defconfig.
> 
> The linux configuration, shared by both boards, is based on the riscv
> defconfig, reduced to the smallest one supporting the boards.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - do not bump the kernel headers, the Bootlin toolchain is now used
> 
>  board/sipeed/lichee_rv/linux.config     | 197 ++++++++++++++++++++++++

This config file is quite verbose, with some random stuff that don't
seem very relevant. Could you do a review pass and eliminate obviously
useless things?

> +CONFIG_NET_9P=y
> +CONFIG_NET_9P_VIRTIO=y

9p really needed?

> +CONFIG_DEVTMPFS=y
> +CONFIG_DEVTMPFS_MOUNT=y
> +CONFIG_MTD=y
> +CONFIG_MTD_BLOCK=y
> +CONFIG_MTD_CFI=y
> +CONFIG_MTD_CFI_ADV_OPTIONS=y
> +CONFIG_MTD_SPI_NOR=y
> +CONFIG_BLK_DEV_LOOP=y
> +CONFIG_VIRTIO_BLK=y
> +CONFIG_EEPROM_93CX6=y
> +CONFIG_BLK_DEV_SD=y
> +CONFIG_BLK_DEV_SR=y
> +CONFIG_SCSI_VIRTIO=y
> +CONFIG_ATA=y
> +CONFIG_SATA_AHCI_PLATFORM=y
> +CONFIG_MD=y

MD needed?

> +CONFIG_NETDEVICES=y
> +CONFIG_VIRTIO_NET=y
> +CONFIG_MACB=y
> +CONFIG_MICREL_PHY=y
> +CONFIG_MICROSEMI_PHY=y
> +CONFIG_MOTORCOMM_PHY=y
> +CONFIG_REALTEK_PHY=y
> +CONFIG_INPUT_MOUSEDEV=y
> +CONFIG_INPUT_EVDEV=y
> +CONFIG_KEYBOARD_GPIO=y
> +CONFIG_SERIAL_8250=y
> +CONFIG_SERIAL_8250_CONSOLE=y
> +CONFIG_SERIAL_8250_DW=y
> +CONFIG_SERIAL_OF_PLATFORM=y
> +CONFIG_SERIAL_EARLYCON_RISCV_SBI=y
> +CONFIG_SERIAL_SIFIVE=y
> +CONFIG_SERIAL_SIFIVE_CONSOLE=y
> +CONFIG_VIRTIO_CONSOLE=y
> +CONFIG_HW_RANDOM=y
> +CONFIG_HW_RANDOM_VIRTIO=y
> +CONFIG_I2C=y
> +CONFIG_I2C_DESIGNWARE_CORE=y
> +CONFIG_I2C_MV64XXX=y
> +CONFIG_SPI=y
> +CONFIG_SPI_SIFIVE=y
> +CONFIG_SPI_SUN6I=y
> +# CONFIG_PTP_1588_CLOCK is not set
> +CONFIG_PINCTRL=y
> +CONFIG_GPIO_DWAPB=y
> +CONFIG_GPIO_SIFIVE=y
> +CONFIG_POWER_RESET=y
> +CONFIG_POWER_RESET_GPIO_RESTART=y
> +CONFIG_POWER_RESET_SYSCON=y
> +CONFIG_POWER_RESET_SYSCON_POWEROFF=y
> +CONFIG_CPU_THERMAL=y
> +CONFIG_DEVFREQ_THERMAL=y
> +CONFIG_WATCHDOG=y
> +CONFIG_SUNXI_WATCHDOG=y
> +CONFIG_MFD_AXP20X_I2C=y
> +CONFIG_REGULATOR=y
> +CONFIG_REGULATOR_FIXED_VOLTAGE=y
> +CONFIG_REGULATOR_AXP20X=y
> +CONFIG_REGULATOR_GPIO=y
> +CONFIG_FB=y
> +CONFIG_FRAMEBUFFER_CONSOLE=y
> +CONFIG_FRAMEBUFFER_CONSOLE_DETECT_PRIMARY=y
> +CONFIG_SOUND=y
> +CONFIG_SND=y
> +CONFIG_SND_SOC=y
> +CONFIG_USB=y
> +CONFIG_USB_OTG=y
> +CONFIG_USB_XHCI_HCD=y
> +CONFIG_USB_XHCI_PLATFORM=y
> +CONFIG_USB_EHCI_HCD=y
> +CONFIG_USB_EHCI_HCD_PLATFORM=y
> +CONFIG_USB_OHCI_HCD=y
> +CONFIG_USB_OHCI_HCD_PLATFORM=y
> +CONFIG_USB_STORAGE=y
> +CONFIG_USB_UAS=y
> +CONFIG_USB_MUSB_HDRC=y
> +CONFIG_USB_MUSB_SUNXI=y
> +CONFIG_NOP_USB_XCEIV=y
> +CONFIG_USB_GADGET=y
> +CONFIG_MMC=y
> +CONFIG_MMC_SDHCI=y
> +CONFIG_MMC_SDHCI_PLTFM=y
> +CONFIG_MMC_SDHCI_OF_DWCMSHC=y
> +CONFIG_MMC_SDHCI_CADENCE=y
> +CONFIG_MMC_SPI=y
> +CONFIG_MMC_DW=y
> +CONFIG_MMC_SUNXI=y
> +CONFIG_RTC_CLASS=y
> +CONFIG_RTC_DRV_SUN6I=y
> +CONFIG_RTC_DRV_GOLDFISH=y
> +CONFIG_DMADEVICES=y
> +CONFIG_DMA_SUN6I=y
> +CONFIG_DW_AXI_DMAC=y
> +CONFIG_SYNC_FILE=y
> +# CONFIG_VIRTIO_MENU is not set
> +CONFIG_GOLDFISH=y

Needed?

> +# CONFIG_SUN8I_DE2_CCU is not set
> +CONFIG_MAILBOX=y
> +CONFIG_PCC=y
> +CONFIG_SUN50I_IOMMU=y
> +CONFIG_RPMSG_CHAR=y
> +CONFIG_RPMSG_CTRL=y
> +CONFIG_RPMSG_VIRTIO=y
> +CONFIG_PM_DEVFREQ=y
> +CONFIG_IIO=y
> +CONFIG_PWM=y
> +CONFIG_PHY_SUN4I_USB=y
> +CONFIG_LIBNVDIMM=y
> +CONFIG_NVMEM_SUNXI_SID=y
> +CONFIG_EXT4_FS=y
> +CONFIG_EXT4_FS_POSIX_ACL=y
> +CONFIG_EXT4_FS_SECURITY=y
> +CONFIG_AUTOFS_FS=y
> +CONFIG_ISO9660_FS=y
> +CONFIG_JOLIET=y
> +CONFIG_ZISOFS=y
> +CONFIG_MSDOS_FS=y
> +CONFIG_VFAT_FS=y
> +CONFIG_TMPFS=y
> +CONFIG_TMPFS_POSIX_ACL=y
> +CONFIG_HUGETLBFS=y

Needed?

> +# CONFIG_EFIVAR_FS is not set
> +CONFIG_NFS_FS=y
> +CONFIG_NFS_V4=y
> +CONFIG_NFS_V4_1=y
> +CONFIG_NFS_V4_2=y
> +CONFIG_ROOT_NFS=y
> +CONFIG_9P_FS=y

Needed?

> +CONFIG_NLS_CODEPAGE_437=y
> +CONFIG_SECURITY=y
> +CONFIG_SECURITY_SELINUX=y
> +CONFIG_SECURITY_APPARMOR=y

SELoinux/Apparmor needed?

> +CONFIG_DEFAULT_SECURITY_DAC=y
> +CONFIG_PRINTK_TIME=y
> +CONFIG_DEBUG_KERNEL=y

Really want to build a debug kernel by default?

> +CONFIG_DEBUG_FS=y
> +# CONFIG_RUNTIME_TESTING_MENU is not set
> +CONFIG_MEMTEST=y

Could you have a look and send a new iteration of PATCH 5 and 6 ?

Thanks a lot!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
