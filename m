Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32663606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jjYUr0/X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCaDtNGS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07D024052E;
	Sat, 26 Dec 2026 11:36:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ze22b45pKXXz; Sat, 26 Dec 2026 11:36:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F2592405E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285005;
	b=iLI4zdmObloT6RR357yJVhnK6j31TfA4xWW6baVAi9P/WWrewnQFD0Bb2e4gV1oCKdh7
	 YSykn7rZ3JyS2VYAVZK/gDYwVmjlVBZqvid6mC4EGI3NVRxQan53H6WFiSMCACdqlUivV
	 8VQRgRKODX5ETeDSiX/ua83k9MyHANFYQ/wvrpVIi574+FDNxt8vykh+WemtBxF6hs3Dt
	 76DQWncajX5PvdS3cmud31BlGyKmvJA+nLCGBz9EtOmEo3tHFYbzdBiRplND8UyJ4Zbws
	 5LQwtG8uOllPzjuxf1zoWR2M7UjKtqQ21nV2dMK8XdWD421PUlcF4xPJ9031vdrbxFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285005;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AQBsWBFTvjX5ko4LHbwb3CgErunmT10deWtkcSIWwV0=;
	b=jFZorEvUPxhmx4y0fH/fD+13eP3zNgiedX6CaAoFgiymOgVS5nUJCAhGmHJ5NAqD/trV
	 hzfh/P0UenwrdLJa67rcydcxJEvjK8iE7zFEseDWFZv6KJ/OduHrPI+ykHzwHqLNpQNr4
	 SV24cO4/LP1jMp8ncxelNZjE4RSVr60yYdRMzml5AFlYt3neXIx/aqJgD3Zm7U1xUq+q/
	 nxfwrUS+97VCgqAROAKikO2OISpNqBl+SdvowV2uiEyCQP03QZZNfI71igz6ZPxTvCQXx
	 UvsVAYxW/UtXMrbe8JLcGV7M+4LHIcPTgS0ssFMWeKAifFfYDQMyIlnLVRp8dYFqNCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZCaDtNGS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285005;
	bh=AQBsWBFTvjX5ko4LHbwb3CgErunmT10deWtkcSIWwV0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjYUr0/XGdEZHdU+wp0xzVhrErr9+Un53wUlSt4bmjIx2oJZpp+JW3EL8MnZfWtX8
	 M3qIu8UYbeSIBdHmtVncoUy3hSVAfqyTXQ1qGJfPnckjFcDwSxBWhoM3nzxTrbSXYX
	 MoVJK+dSuoD+OafPGwBu1w7v2/hoBrRdZvkALzR9WsVCeOjF/3iOemi1NqYysL1SB5
	 cifc5DNQMrbJpgrRzC/eCW7NM2KKDrIZHJNDHm/1l2y2uyKByzSJ6ZlJt62eCNUGz9
	 9sgDbj2p/nslNOAcnH85NalLPsYXi2HvnFZ/dhayHqqaEAaYPmzmEhBhSUi0eFLM3d
	 jqSL3d0f/mafw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2592405E8;
	Sat, 26 Dec 2026 11:36:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D570522B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B940A405E8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NHgHHFI-F8W for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:36:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6EE024052E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ZCaDtNGS
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6EE024052E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:36:40 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so37385115e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 03:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798284999; x=1798889799; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bJI/Kx0eIifZnIzKqIlHiNPQGIjLFe9yMvl7lGE2Yzs=;
 b=ZCaDtNGS4VeSwIQvMRoKio0ccABz+6J+W0a66kjfi3eMihbhF5rJAhc9QaSDlcaNFV
 NRDlDWNCxiGuknxO1qZPZx7bl/xtmlVTux8/rNEFYIc5UMRJyrDP2IsnvFBxhHAm0xiN
 mxShi+nBkxiYJijFPHUgM09za8U9mjE4GhbLXtYBDVRdFRu10K3ZL95rqPcO/fJbNlpG
 CY3dN2L3yYs5jAOcNlpVJNWZ6kKWgfjC7RvOUz3xetzDYM2xWaa65+8CXJFamb2VyNp8
 FhatlnZAGRVIBlujrTBVMKfWlM19WJZCNIeSo2WHhqjlsdYjw7it98Uv9MWgqruiyCY4
 BinQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798284999; x=1798889799;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bJI/Kx0eIifZnIzKqIlHiNPQGIjLFe9yMvl7lGE2Yzs=;
 b=fBZQFpWMWumSIGNo+I3XdxblUxa4oo+ynsH9tAU1JbIgFMBOjY7ISXXxYd07syDoJQ
 bTtVuKYXYZoernXlsPH1quYaavfr6lyvfvq6F62WuPd83XYpAc0vyIzYin6ZvG/24T6p
 WS6deojvpV2gtTy+rMUvF/S73dVPpms1qbamnUILhh94/4iMEVb5DYCHAedtcp4fFX5V
 Bb3wNLmJ9D9tcASQGp6xdb7nowFClUDZlQv7Su/vagZVpHYcARZksIWmk42iRlTXaof7
 E5YlAGQBY37H5IKvVUx/J01saWlqDX8Z1ZAPzFuFOep9NWNq58E5sQ3losL+6Y9Ewe8V
 e+Rw==
X-Gm-Message-State: AB4q+uFZ75AFJSIguxTFMiyLX67yIRyjtXU4W9k/X+RXFzhGbAjoqfEa
 pl00CIcDGOphJqZz/ZUTsSPx5/d7sL1hIRAnGpOKc+wpVkvN1DnwMnjmPT+5JprN
X-Gm-Gg: AZFdTZcETHh8AwmOXVXhgErpw7Y7vjKaLpy7BkQQSJdRIt2pcqM4baPEbQ/BADKE3vO
 996Z9owex/4Vhru/PDt3PqLKBmHv8lXuV/tutMBhUInbfviy5dXTjS8u5UwQBtJkOOAKWVgHCly
 1/Vq5FwvNGE6jZYXJBdjLiZ7SbZwHXhdfE3P1I3OsHJL030MZytCoZJDqCzdfL0pLQY4OCeQujn
 PTbk65WjZonF6gE9I/AAbvWAqq6inHh41czampcu7RBxiF8pynxTX1JHaGR5L6L7pkOGyf+0mRz
 LBgEdG/AlSyXe3VnxBzYnuhK4X+04cWfeUYvmULv6Egt5BHnA5fW4+OjR/EPEObx3DTFAf6kchm
 LV5RiYxQfMxLt73fqbjAXi67AizOKW0QQH3DGk9sdllwfcXNGeu3U646vwA4unrrdwmBoqUzyY8
 TWWE3WDeONzmnRB4RqbVXu6uL+iu+jOwOeVBpUUaGdxX2MV7VLQ7Mr84ySOzeuS4XW5FOX8raX3
 vvzlm135j8f73pNDRdoPWeck2Y21mtG2X3Ar75wHkqC5rdCjESyRfh2Z7UxBCKekv7oN2aIJLaL
 gwVb9NS3gS4tREvGTaMS6H1qxubsclmeXcqtzrePspMaiuaLzHGXJYI4a6LiMnVQBXqD87fD2t0
 EOUl9S0/WxndnF7R4Lw==
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id
 5b1f17b1804b1-4bdcf8b93bemr174049295e9.7.1798284998824; 
 Sat, 26 Dec 2026 03:36:38 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm527951995e9.14.2026.12.26.03.36.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:36:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 12:36:34 +0100
Message-ID: <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/3] configs/sipeed_lichee_rv*: use mainline
 Linux 6.18.60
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

The D1 support is now in mainline, so use that instead, as done in the
nezha defconfig.

The linux configuration, shared by both boards, is based on the riscv
defconfig, reduced to what the boards need. The options for the dock
microphone are in the linux fragment of the dock.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Reviewed-by: Kanak Shilledar <kanak.shilledar@axis.com> # v2
Tested-by: Kanak Shilledar <kanak.shilledar@axis.com> # v2
---
Changes v2 -> v3:
- linux.config: remove the options not needed by the boards (9p, virtio,
  MD, Goldfish, hugetlbfs, SELinux/AppArmor, kernel debug, drivers of
  other SoCs, etc.) [Thomas Petazzoni]
- linux.config: add the status LED
- lichee_rv_dock: add the microphone to the linux fragment

Changes v1 -> v2:
- do not bump the kernel headers, the Bootlin toolchain is now used

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261102152258.1948796-5-angelo.compagnucci@gmail.com/

 board/sipeed/lichee_rv/linux.config        | 76 ++++++++++++++++++++++
 board/sipeed/lichee_rv_dock/linux.fragment |  6 ++
 configs/sipeed_lichee_rv_defconfig         |  7 +-
 configs/sipeed_lichee_rv_dock_defconfig    |  7 +-
 4 files changed, 90 insertions(+), 6 deletions(-)
 create mode 100644 board/sipeed/lichee_rv/linux.config

diff --git a/board/sipeed/lichee_rv/linux.config b/board/sipeed/lichee_rv/linux.config
new file mode 100644
index 0000000000..100dc19e59
--- /dev/null
+++ b/board/sipeed/lichee_rv/linux.config
@@ -0,0 +1,76 @@
+CONFIG_SYSVIPC=y
+CONFIG_POSIX_MQUEUE=y
+CONFIG_NO_HZ_IDLE=y
+CONFIG_HIGH_RES_TIMERS=y
+CONFIG_IKCONFIG=y
+CONFIG_IKCONFIG_PROC=y
+CONFIG_BLK_DEV_INITRD=y
+CONFIG_ARCH_SUNXI=y
+CONFIG_SMP=y
+CONFIG_CPU_FREQ=y
+CONFIG_CPU_FREQ_GOV_ONDEMAND=y
+CONFIG_CPUFREQ_DT=y
+CONFIG_JUMP_LABEL=y
+CONFIG_MODULES=y
+CONFIG_MODULE_UNLOAD=y
+CONFIG_NET=y
+CONFIG_PACKET=y
+CONFIG_UNIX=y
+CONFIG_INET=y
+CONFIG_IP_MULTICAST=y
+CONFIG_RFKILL=y
+CONFIG_DEVTMPFS=y
+CONFIG_DEVTMPFS_MOUNT=y
+CONFIG_BLK_DEV_LOOP=y
+CONFIG_SCSI=y
+CONFIG_BLK_DEV_SD=y
+CONFIG_NETDEVICES=y
+CONFIG_INPUT_EVDEV=y
+CONFIG_SERIAL_8250=y
+CONFIG_SERIAL_8250_CONSOLE=y
+CONFIG_SERIAL_8250_DW=y
+CONFIG_SERIAL_OF_PLATFORM=y
+CONFIG_SERIAL_EARLYCON_RISCV_SBI=y
+CONFIG_HW_RANDOM=y
+CONFIG_I2C=y
+CONFIG_I2C_MV64XXX=y
+CONFIG_SPI=y
+CONFIG_SPI_SUN6I=y
+CONFIG_PINCTRL=y
+CONFIG_POWER_SUPPLY=y
+CONFIG_WATCHDOG=y
+CONFIG_SUNXI_WATCHDOG=y
+CONFIG_REGULATOR=y
+CONFIG_REGULATOR_FIXED_VOLTAGE=y
+CONFIG_USB=y
+CONFIG_USB_OTG=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_EHCI_HCD_PLATFORM=y
+CONFIG_USB_OHCI_HCD=y
+CONFIG_USB_OHCI_HCD_PLATFORM=y
+CONFIG_USB_STORAGE=y
+CONFIG_USB_MUSB_HDRC=y
+CONFIG_USB_MUSB_SUNXI=y
+CONFIG_NOP_USB_XCEIV=y
+CONFIG_USB_GADGET=y
+CONFIG_MMC=y
+CONFIG_MMC_SUNXI=y
+CONFIG_NEW_LEDS=y
+CONFIG_LEDS_CLASS=y
+CONFIG_LEDS_GPIO=y
+CONFIG_RTC_CLASS=y
+CONFIG_RTC_DRV_SUN6I=y
+CONFIG_DMADEVICES=y
+CONFIG_DMA_SUN6I=y
+CONFIG_PHY_SUN4I_USB=y
+CONFIG_NVMEM_SUNXI_SID=y
+CONFIG_EXT4_FS=y
+CONFIG_EXT4_FS_POSIX_ACL=y
+CONFIG_EXT4_FS_SECURITY=y
+CONFIG_MSDOS_FS=y
+CONFIG_VFAT_FS=y
+CONFIG_TMPFS=y
+CONFIG_TMPFS_POSIX_ACL=y
+CONFIG_NLS_CODEPAGE_437=y
+CONFIG_NLS_ISO8859_1=y
+CONFIG_PRINTK_TIME=y
diff --git a/board/sipeed/lichee_rv_dock/linux.fragment b/board/sipeed/lichee_rv_dock/linux.fragment
index 10016889ab..db4834e0f6 100644
--- a/board/sipeed/lichee_rv_dock/linux.fragment
+++ b/board/sipeed/lichee_rv_dock/linux.fragment
@@ -5,3 +5,9 @@ CONFIG_BT_HCIUART_3WIRE=y
 CONFIG_BT_HCIUART_RTL=y
 CONFIG_SERIAL_DEV_BUS=y
 CONFIG_SERIAL_DEV_CTRL_TTYPORT=y
+CONFIG_SOUND=y
+CONFIG_SND=y
+CONFIG_SND_SOC=y
+CONFIG_SND_SUN50I_DMIC=y
+CONFIG_SND_SOC_DMIC=y
+CONFIG_SND_SIMPLE_CARD=y
diff --git a/configs/sipeed_lichee_rv_defconfig b/configs/sipeed_lichee_rv_defconfig
index 15d1d40d14..7b896c795b 100644
--- a/configs/sipeed_lichee_rv_defconfig
+++ b/configs/sipeed_lichee_rv_defconfig
@@ -6,9 +6,10 @@ BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/sipeed/lichee_rv/genimage.cfg"
 BR2_LINUX_KERNEL=y
-BR2_LINUX_KERNEL_CUSTOM_TARBALL=y
-BR2_LINUX_KERNEL_CUSTOM_TARBALL_LOCATION="$(call github,smaeul,linux,ca67838d84af4c9f85d06311c9e98e1adf46308f)/linux-ca67838d84af4c9f85d06311c9e98e1adf46308f.tar.gz"
-BR2_LINUX_KERNEL_DEFCONFIG="nezha"
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.60"
+BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/sipeed/lichee_rv/linux.config"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun20i-d1-lichee-rv"
 BR2_LINUX_KERNEL_INSTALL_TARGET=y
diff --git a/configs/sipeed_lichee_rv_dock_defconfig b/configs/sipeed_lichee_rv_dock_defconfig
index ed36a4d115..639002b078 100644
--- a/configs/sipeed_lichee_rv_dock_defconfig
+++ b/configs/sipeed_lichee_rv_dock_defconfig
@@ -7,9 +7,10 @@ BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay board/sipeed/lichee_rv_dock/o
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/sipeed/lichee_rv_dock/genimage.cfg"
 BR2_LINUX_KERNEL=y
-BR2_LINUX_KERNEL_CUSTOM_TARBALL=y
-BR2_LINUX_KERNEL_CUSTOM_TARBALL_LOCATION="$(call github,smaeul,linux,ca67838d84af4c9f85d06311c9e98e1adf46308f)/linux-ca67838d84af4c9f85d06311c9e98e1adf46308f.tar.gz"
-BR2_LINUX_KERNEL_DEFCONFIG="nezha"
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.60"
+BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/sipeed/lichee_rv/linux.config"
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/sipeed/lichee_rv_dock/linux.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun20i-d1-lichee-rv-dock"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
