Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63855606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a5dSAFbM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A9A680D36;
	Fri, 25 Dec 2026 18:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2mMVmWBvgbu; Fri, 25 Dec 2026 18:23:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 481FB80CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798223027;
	b=b3eeY27ACwQcdAWzKrTuN5g/7vVceHRcxtEOHkQtcwBzxcVXJhMbZPyBAIrhvNmyfkBk
	 BQ/1om18tvs5zzQAawRsgbiueIDoEabwjC1ERntCQI5UGDP7OCD4otZLbOOagaEccL+Dm
	 I3ZtieQ8nKJnmkcnV6FMkQG2TsYnG/HnHSZbhtYgqZLY58QzWHMoC/hU3vl8KzKmOJuPJ
	 YMjahR1q72+tnpuhEo6QIsClQI/SytWn5j3sSLLXmjSzQ+CWEx2X+ub6oMJku8pJ58vH3
	 ei80A/vH90HG8DFIL74KBDEMZiJHVRC6ey4BSkFlssjwEb/Gx8xPp3F9DqrLB1mGhBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798223027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=N1HhWn0f0rHn8OtuB+GNx2gB+JljYwggb/OBSheD3aw=;
	b=oaXD5Kmdau+Z1RjFPZVZX/XOso+MRRKzIMKP7Y8Ixq9Jw6N1OMBBbnAXAvPPBT2FhIIE
	 SYbF5wNibbwtNSo/z6FXMpgIurGcpcZcQsFxnuWNKVeZyCMesvo4fnvLPMjEeaN311xhQ
	 P4+b/0spfeuOgdLsRps8gzFrscWOVUTGu/SggJZ0jamC5/yJ+rZLB6ECrWAyMnMQpxGg6
	 oTy4nFZEoTagur/1drlPe0Mk+3PrlOphP9xm2mPSwqRjfiYSk9LPU4maNwQfYH5oyaMM3
	 AKRHmiNJLrsHDlTx3PDuDXzBsiUgN4PrLu29Kgn9eSDnU897CMVXekpcu3PcDvibeGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798223027;
	bh=N1HhWn0f0rHn8OtuB+GNx2gB+JljYwggb/OBSheD3aw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=a5dSAFbMsRnxh7e3vZCwa3qy/kOYvwLrJ69A5iOtcw7BDvxOABuEGVJVnnzRtSCei
	 LWQmMsp4r+22DhZeUEyrNhIGn7tCXmpXYkTQIwpMdb8K0RXLbSSFCQym7AgWjDs8zx
	 J9/GecyyS3chDACTjbN4P/rTndXlbmYJd2SzHSYrJluHi869F55kShnByQaaqu9ZGX
	 LNOMZL5uVNyaNb9kVvbmw/jQz5/TYA3kiWs1BqgaBY8jQVCrqO5cA4WvDIU8mJO4cy
	 YXDPljnrW51zrIWarljscWcFQs1p9/KA9VFbi7wbyYgDjD0Vanywgxsk2/oaHJTcJK
	 Y9fhL3RWweD2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 481FB80CED;
	Fri, 25 Dec 2026 18:23:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D96F23C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:23:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3694A6063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z1-45yBUVMvU for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0D9006062C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0D9006062C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:23:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 49B6AC0D639
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:23:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 14B1B602EC;
 Fri, 25 Dec 2026 18:23:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1111D11550051; Fri, 25 Dec 2026 19:23:37 +0100 (CET)
Date: Fri, 25 Dec 2026 19:23:36 +0100
To: Vladimir Oltean <leo.denieul.yoshino@gmail.com>
Cc: buildroot@buildroot.org, Vladimir Oltean <olteanv@gmail.com>, 
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Message-ID: <ay60Ey0y2_9mErLz@windsurf>
References: <auIW8EW-9Qo0NFXv@skbuf>
 <auyijJkgbV87YT38@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <auyijJkgbV87YT38@leo-ThinkPad-P16s-Gen-4-AMD>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v8 1/2] board/lx2160ardb: new platform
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Nov 05, 2026 at 04:36:44PM +0100, Vladimir Oltean wrote:
> Add Buildroot support for the NXP LX2160A-RDB (reference design board).
> This is configured here to boot from the SD card. To my surprise, NXP
> RCWs for LX2160A rev2 silicon don't have a pre-existing example for SD
> boot, so until one is available, include the RCW through board files.
> 
> The boot uses U-Boot's bootstd framework with extlinux.conf. The DPAA2
> Management Complex firmware is loaded from the filesystem during U-Boot
> board init. EFI boot support is disabled since we use extlinux.
> 
> Signed-off-by: Vladimir Oltean <olteanv@gmail.com>
> Reviewed-by: Vincent Jardin <vjardin@free.fr>
> Tested-by: Maxime Leroy <maxime@leroys.fr>
> Signed-off-by: Maxime Leroy <maxime@leroys.fr>
> Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
> Tested-by: Vladimir Oltean <olteanv@gmail.com>
> Signed-off-by: Leo DENIEUL <leo.denieul.yoshino@gmail.com>

I have finally applied this, but after doing some changes. I fixed up
the From: field, as noted by Vlad. I also fixed the commit title to
"configs/freescale_lx2160ardb: new defconfig".

> diff --git a/DEVELOPERS b/DEVELOPERS
> index 1f86c777c3..659c748db9 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -2175,6 +2175,9 @@ F:	package/petitboot/
>  N:	Lee Jones <lee.jones@linaro.org>
>  F:	boot/afboot-stm32/
>  
> +N:	Leo Denieul <leo.denieul.yoshino@gmail.com>
> +F:	configs/freescale_lx2160ardb_defconfig

I've added all files/directories here.

> +
>  N:	Leon Anavi <leon.anavi@konsulko.com>
>  F:	board/olimex/a10_olinuxino
>  F:	configs/olimex_a10_olinuxino_lime_defconfig
> @@ -3499,6 +3502,8 @@ N:	Vinicius Tinti <viniciustinti@gmail.com>
>  F:	package/python-thrift/
>  
>  N:	Vladimir Oltean <olteanv@gmail.com>
> +F:	board/freescale/lx2160ardb

Added missing final / here.

> diff --git a/board/freescale/common/env-dpaa2.txt b/board/freescale/common/env-dpaa2.txt
> new file mode 100644
> index 0000000000..e60bcdeac0
> --- /dev/null
> +++ b/board/freescale/common/env-dpaa2.txt

Moved to:

board/freescale/common/layerscape/env-dpaa2.txt

because it is not at all common to all Freescale platforms, and we
already had other platform directories in board/freescale/common (imx,
mxs).

> +mcmemsize=0x70000000
> diff --git a/board/freescale/common/rootfs_overlay/etc/udev/rules.d/74-dpaa2-networking.rules b/board/freescale/common/rootfs_overlay/etc/udev/rules.d/74-dpaa2-networking.rules

Also moved to board/freescale/common/layerscape/, and renamed to
rootfs-overlay instead of rootfs_overlay.

> diff --git a/board/freescale/lx2160ardb/genimage.cfg b/board/freescale/lx2160ardb/genimage.cfg
> new file mode 100644
> index 0000000000..f895a5ab5e
> --- /dev/null
> +++ b/board/freescale/lx2160ardb/genimage.cfg

This file was causing 4 check-package warnings, so I fixed them up.

Applied with those fixes. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
