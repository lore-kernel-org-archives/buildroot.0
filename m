Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AFF606A33A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z/ywHx69
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F1C540647;
	Sat, 26 Dec 2026 11:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UiQZuNtngPO; Sat, 26 Dec 2026 11:35:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A03B5405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798284910;
	b=fPGfLAhcuQeUKQ5CAPOGEDEK8Nr8BWICRjNk5mqz8fWgFO15DZ79uCw9yb08E0mLZONF
	 kucNYrreq38OUL9dDEohFUIqpDN1dtSAr4tqD5JRioikib5P/44NeeipEXxQQPQCwuLVB
	 vmA9wjZUVdTQ7q40E/2ppHD6b/+AuHCa8dQijOWLHA2FULzNMcMSNIGGvmIsQoafNr679
	 3/cIctQ8qX8Ln5CXecrV5C5lnKo+bxgJtrjNneL2iXr0hSBohWXrgM/X3nMPsy7W2diMI
	 7b2wz2KtXtkwM2ZEaZBLArH496/d757j/EDGY2vXnCQQezNTIZ4HS88LsHntE92CsmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798284910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=90mBFgwZwdNN4EMkhDg8s8JOlCGQyzrTDo2hJ5XWCXs=;
	b=MywPZtzdk5mySeOqbiej/IrABRDWrlmie+fOkUphSJsX/m20IV3J/iqMvjPKbf0RppEe
	 0SSk0xslqbN3kqNVCb2OY5OgGtptexMwzCmb0OBvKa6PQvxflfM7mQ2ZfOWseIzoy0ha4
	 dT3Q9//+RArPxsxNo8HC40aF/Fso898Vv2AftKdVQ8Dl+S+DzAaWx3G5xQ4gXge53NjoQ
	 TLU+cHkWkWvq3e8dVIF6EhoOohtFD0KuZRK6zf6XbhiDh3RuJ8wHXuBySFQ5dP2u0eEuS
	 4selhWis6gyw20Oj2G43fmKhCQvHhesF2rj++vllM6zVWBXoQLxIrC2LQ9IDHAYAa+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798284910;
	bh=90mBFgwZwdNN4EMkhDg8s8JOlCGQyzrTDo2hJ5XWCXs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Z/ywHx69fxDuVBNUTM08MnghScGztUdO5Hz91MOQrH8VpRLvMmCgWO1SAtcQtsi8h
	 cgLgCLWxHVs28UYM6FHUORkQjP4IV5nJ0XyRZiTWmQodLUE+5aiw+i+8qmhghMoi2l
	 NTXS07LndFY8/facak8D/feL3igHP4eZzFwlumtat9q/xKPIIw8F+CuBuXj31yqG23
	 /qt5ULVYufGgEh+jSXt9EA2r2bqbnFSoQJSaZTfuBayb7qkdJ3P4LUzrRyc5arDMQa
	 LybLyOXMhTYD9IR5G/qYF0OT77JN1ISoZWSsxcdDoK/fYVNzgjPqSSp+cHp+rit0Xd
	 Il6SGlLUH0AEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A03B5405D7;
	Sat, 26 Dec 2026 11:35:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C632B6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B7FB740048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2nRWWKdvJrRm for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 40E81400E3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 40E81400E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 14A24C0D63C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:35:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EF32C608A6;
 Sat, 26 Dec 2026 11:35:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BF06B11550051; Sat, 26 Dec 2026 12:35:03 +0100 (CET)
Date: Sat, 26 Dec 2026 12:35:02 +0100
To: Jean-Paul Etienne <fractalclone@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay-k-m5YBiqcWhSE@windsurf>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-3-d7b535efcf14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-rock-pi-4b-v5-3-d7b535efcf14@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 3/3] configs/rock4b_defconfig: add
 support for Radxa ROCK-PI 4B board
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Thanks for your defconfig. A number of comments/requests below.

On Tue, Dec 08, 2026 at 08:34:02PM +0100, Jean-Paul Etienne wrote:

>  DEVELOPERS                                         |  2 +
>  board/radxa/rock4b/extlinux.conf.in                |  4 +
>  board/radxa/rock4b/genimage.cfg                    | 40 ++++++++++
>  board/radxa/rock4b/linux.fragment                  |  6 ++
>  .../rock4b/overlay/etc/modprobe.d/brcmfmac.conf    |  4 +
>  .../rock4b/overlay/etc/network/if-down.d/wpacli    |  1 +
>  .../rock4b/overlay/etc/network/if-up.d/wpacli      | 50 ++++++++++++
>  board/radxa/rock4b/overlay/etc/network/interfaces  |  9 +++
>  board/radxa/rock4b/overlay/etc/wpa_supplicant.conf |  8 ++
>  .../overlay/etc/wpa_supplicant/wpa_action.sh       | 20 +++++

Why is so much stuff needed for WiFi? We have other defconfigs that
supply a wpa_supplicant.conf and use wpa-conf in
/etc/network/interfaces, without needing all those extra
scripts. Could you have a look and ensure how you implement things is
consistent with what we do for other defconfigs that have WiFi
support?

> diff --git a/board/radxa/rock4b/extlinux.conf.in b/board/radxa/rock4b/extlinux.conf.in
> new file mode 100644
> index 0000000000..c8bf94a50c
> --- /dev/null
> +++ b/board/radxa/rock4b/extlinux.conf.in
> @@ -0,0 +1,4 @@
> +label Radxa ROCK-PI 4B Linux
> +  kernel /Image
> +  devicetree /rk3399-rock-pi-4b.dtb
> +  append root=/dev/%MMC_BLOCK% rw rootfstype=ext4 earlycon rootwait

Use root=PARTUUID=%PARTUUID% here.

> diff --git a/board/radxa/rock4b/genimage.cfg b/board/radxa/rock4b/genimage.cfg
> new file mode 100644
> index 0000000000..f9a756256d
> --- /dev/null
> +++ b/board/radxa/rock4b/genimage.cfg
> @@ -0,0 +1,40 @@
> +image boot.vfat {
> +	vfat {
> +		files = {
> +			"Image",
> +			"rk3399-rock-pi-4b.dtb",
> +			"extlinux"
> +		}
> +	}
> +
> +	size = 64M
> +}
> +
> +image output.img {
> +	hdimage {
> +	}
> +
> +	partition u-boot-tpl-spl-dtb {
> +		in-partition-table = "no"
> +		image = "idbloader.img"
> +		offset = 32K
> +	}
> +
> +	partition u-boot-dtb {
> +		in-partition-table = "no"
> +		image = "u-boot.itb"
> +		offset = 8M
> +		size = 30M
> +	}
> +
> +	partition boot {
> +		partition-type = "0xC"
> +		bootable = "true"
> +		image = "boot.vfat"
> +	}
> +
> +	partition rootfs {
> +		partition-type = 0x83
> +		image = "rootfs.ext4"

Add partition-uuid = %PARTUUID% here.

> diff --git a/board/radxa/rock4b/post-build.sh b/board/radxa/rock4b/post-build.sh
> new file mode 100755
> index 0000000000..3251ec0165
> --- /dev/null
> +++ b/board/radxa/rock4b/post-build.sh
> @@ -0,0 +1,5 @@
> +#!/bin/sh
> +
> +# Append debugfs in fstab if not present
> +grep -F -q "debugfs" "$TARGET_DIR"/etc/fstab || \
> +	echo "none	/sys/kernel/debug  debugfs  defaults  0  0" >> "$TARGET_DIR"/etc/fstab

Why is mounting debugfs needed?

> diff --git a/board/radxa/rock4b/post-image.sh b/board/radxa/rock4b/post-image.sh
> new file mode 100755
> index 0000000000..55038e3dd6
> --- /dev/null
> +++ b/board/radxa/rock4b/post-image.sh
> @@ -0,0 +1,19 @@
> +#!/bin/sh
> +
> +# Generate rootfs image for both sdcard and emmc
> +
> +BOARD_DIR="$(dirname "$0")"
> +BLOCK_NAMES="sdcard:mmcblk1p2 emmc:mmcblk0p2"
> +
> +install -d "$BINARIES_DIR"/extlinux
> +
> +for b in $BLOCK_NAMES
> +do
> +	FS_NAME="$(echo "$b" | awk 'BEGIN { FS=":" } { print $1 }')"
> +	BLOCK="$(echo "$b" | awk 'BEGIN { FS=":" } { print $2 }')"
> +
> +	sed "s/%MMC_BLOCK%/$BLOCK/g" "$BOARD_DIR"/extlinux.conf.in > \
> +	    "$BINARIES_DIR"/extlinux/extlinux.conf
> +	support/scripts/genimage.sh -c "$BOARD_DIR"/genimage.cfg
> +	mv "$BINARIES_DIR"/output.img "$BINARIES_DIR/$FS_NAME.img"
> +done

Instead of this, do:

#!/bin/sh
BOARD_DIR="$(dirname "$0")"
PARTUUID="$("$HOST_DIR"/bin/uuidgen)"

install -d "$TARGET_DIR/boot/extlinux/"
sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf.in" > "$TARGET_DIR/boot/extlinux/extlinux.conf"
sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" > "$BINARIES_DIR/genimage.cfg"

You generate a single image that will work on both SD card and eMMC
because the rootfs is no longer identified by its block device
identifier, but its partition UUID.

> +How to write the SD card
> +========================
> +
> +Once the build process is finished you will have an image called "sdcard.img"
> +in the output/images/ directory.
> +
> +Copy the bootable "sdcard.img" onto an SD card with "dd":
> +
> +  $ sudo dd if=output/images/sdcard.img of=/dev/sdX
> +  $ sudo sync
> +
> +Insert the micro SD card in your Radxa ROCK 4B and power it up. The console
> +is available on UART2 on the GPIO connector, 1500000bps 8N1.
> +
> +How to flash the board eMMC
> +===========================
> +
> +The build process will also produce an image called "emmc.img" in the
> +output/images directory. This image will be used to flash the board
> +eMMC using the rkdeveloptool tool found in output/host/bin/

This will have to be adapted if we have a single image that works for
both SD card and eMMC.

> +BR2_PACKAGE_BLUEZ_TOOLS=y
> +BR2_PACKAGE_BLUEZ5_UTILS=y
> +BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=y
> +BR2_PACKAGE_IW=y
> +BR2_PACKAGE_MDNSD=y

Drop mdnsd

> +BR2_PACKAGE_OPENSSH=y

And OpenSSH.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
