Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBDA606A321
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rr70S0Hk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23757406BE;
	Fri, 25 Dec 2026 21:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ywYwWbOU80j0; Fri, 25 Dec 2026 21:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3493C406C1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798235711;
	b=DXBcHg8XfVWXCPihpJLZIInLxTTSVSSwLVAnuW+sd+w+TjIM1nKwnUo+ikQ2WoBei54Y
	 tsSiz8EZsyaOffuSgs8OAjIVT9GAPHlXAV7J5kUe74eMyHRuTN+FO68+zv46rLMUlKw4T
	 9zbj+ZjeGtTSB9ASkzX3IM/FwxH2ronAEmr0HjOl/uPEcAEWRae3kAjhNdg5HouZByZmh
	 qq15uWZpBH/k1lHTRkiPbECr98OmaSXieedpY6ZgqS58Kanw/x1m7kVink2VAVNN+8Uvk
	 xRCuDq4hjPYMAKRcq3eTaHvZik5yHXCCBbX1PxzfQU84fEV1IFuDvdSLpkNpOi6sldQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798235711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PIVvQItkLTpVA+IX8h6lnc7/6orugX11e8+JT7GZMCw=;
	b=k6DgZ+uEj4bjua5cMrvcoHXxRv/RUxVYH6/ptJTYKT4gHNYiKwEoCVjALlsGsrdoQUmM
	 QVAEskLexL+HqWMXcvb4gVnq4ERMm+hIzNolvdoNOAJZV+ApdT3DIT+G2iXXdy9i6Eq25
	 7mPSAxxHOilKdQ7d5WI4x0l4o8Chiuea/4d89fQhBQNwkD+XdwVemJFcXb3H2wBLVUdKC
	 h/pe5ojMBnWJ2JlZmj+wqlpigF70CUYQ0KTIuzjWVz4Iusx3rXHbDfFjjhX7Rft/wXne3
	 L1YY7uQw9QBczrqrpIQno5JtDn/sCSvMMSK+M/+UopP1iggxKJnBzkBSB2m73dOmrYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798235711;
	bh=PIVvQItkLTpVA+IX8h6lnc7/6orugX11e8+JT7GZMCw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rr70S0HkH/j0nLhl8tYmdXr+vvc31BJyLFtqWCSl4ZTlFuG6+I4bqWiYHGCwIG6kV
	 6R6SOU7npcUpuLyJkivA/T9wTr5ATfoS5bl2SgTWZf1Vj9cOb26yH7UbnOLzFgND0b
	 FOj0mY9UW/dUKObgmhHB3WL/cvZI2jLnq5QOMfVzab5JZj428q1ip8WPkWf2i3A4eg
	 rTSrKd/Avz6EnXqH4sY+/48gb9RIDckW/ZBX5Id4tuaTr+cNVqJi6CcMSoeG9xuWa4
	 dAGPZGbOBMabmnA63ru5hCThJj3RnqdXn7VGakvGqjukl/R5qlrxuyO6vwF+msjBvk
	 nyDafIe+GOUXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3493C406C1;
	Fri, 25 Dec 2026 21:55:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13E9022B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:55:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0599C406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PkIM7tbTwTtA for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 170F04068B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 170F04068B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:55:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A8B674E41AC2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:55:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6279F602EC;
 Fri, 25 Dec 2026 21:55:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DD25E11550051; Fri, 25 Dec 2026 22:55:04 +0100 (CET)
Date: Fri, 25 Dec 2026 22:55:03 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>
Message-ID: <ay7luNavOiUFiOFr@windsurf>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <20261207181225.199487-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207181225.199487-3-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/4] package/rockchip-rkbin: add a USB
 loader option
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:12:23PM +0100, Angelo Compagnucci wrote:
> Flashing the storage of a Rockchip board in USB download (maskrom)
> mode requires a USB loader, made of the DDR initialization and USB
> plug binaries from rkbin.
> 
> Add an option to pack such a USB loader with rkdeveloptool, which it
> selects, from a boot merger configuration file of rkbin (e.g.
> RKBOOT/RV1106MINIALL.ini), and copy it to the images directory, to be
> used with rkdeveloptool.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Curious: have you tried using Snagboot? :-)

> +ifeq ($(BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER),y)
> +ifeq ($(BR_BUILDING),y)
> +ifeq ($(ROCKCHIP_RKBIN_USB_LOADER_INI),)
> +$(error No USB loader configuration file, check BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI)
> +endif
> +endif
> +
> +ROCKCHIP_RKBIN_DEPENDENCIES += host-rockchip-rkdeveloptool
> +
> +# rkdeveloptool reads config.ini from the current directory, with the
> +# paths of the binaries relative to the rkbin repository

I don't understand the "with the paths of the binaries relative to the
rkbin repository". What I see is that the config.ini will contain
paths such as bin/rv11/rv1106_usbplug_v1.09.bin and that's why you
execute "rkdeveloptool pack" from $(@D)/usb-loader/ and have a
$(@D)/usb-loader/bin symlink to $(@D)/bin. This doesn't really match
with "with the paths of the binaries relative to the rkbin repository"

> +define ROCKCHIP_RKBIN_BUILD_CMDS
> +	mkdir -p $(@D)/usb-loader
> +	ln -sf ../bin $(@D)/usb-loader/bin
> +	cp $(@D)/$(ROCKCHIP_RKBIN_USB_LOADER_INI) $(@D)/usb-loader/config.ini
> +	cd $(@D)/usb-loader && $(HOST_DIR)/bin/rkdeveloptool pack

What about just:

	cp $(@D)/$(ROCKCHIP_RKBIN_USB_LOADER_INI) $(@D)/config.ini
	cd $(@D) && $(HOST_DIR)/bin/rkdeveloptool pack

and be done with it?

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
