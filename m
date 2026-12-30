Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099AF606A685
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 19:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L0JBEqQH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D480D40568;
	Wed, 30 Dec 2026 19:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ihNrGet_nSvI; Wed, 30 Dec 2026 19:43:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E155A40553
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798659839;
	b=ar8/1D6QB8O/KTOzr5L0aPU424fSi7hifLzVCKDFTOv3JGE3lGRPJGaE7+J6A9cD8Tsq
	 Ur2n6Ni7D9pf0CvJKXTSeP02OuWglzWlVdXBUMeg/oHBuZch3TW7v/8+3Bcbx6TO7sH+H
	 D3uW3vLkgbyMvY89J905sF8w2EN60uSsceTv7Mfgyq7RYNqqg88tAAxllT5fI7n719wZh
	 QCs3gummU33Jbcpe65YiEtoLNMMmqYRb7VyLg9UcPoJLh7Zxhq+wCtUy1k/FKUXKpRDTj
	 LHpY2z+zb6xnm+CtjwHHw5GQiW3P+u919O4cApt0CXKbAYjf6ZPiX4ztCxRrSTpHRww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798659839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Ry484Gx9tboBgcEpmTTIu8/fGqXEGIUGTB/NU4Qa468=;
	b=ryU3p2Aq9BmI4TQCt9eJ8OQVUH0EH0ifH+sEhyZvCjpByICmiSjOXP+x+rJm5/zFmfM1
	 H3So7E3ALMenfm+FvjIMFJPN7RQ1LVEXbfob1f5vcexhHEr54c7qXHyOJDTAfNKZmtTh1
	 jCDDpnkj5kKuKMdaiLSztpe1EsaVOBQcqbAvkngM83YWbw2FjmXiMtVUNRNPmcTPfcCD/
	 l+9/GlSgKQZppl+lHQc6BJX8BeXtQQhu1jZAUyv1nQjALNEHI+H+F66FFC9UlqjSvKXKp
	 AIk3mBHRwjbZKaMZskyZEYP2TN70N+mC7Lu+eE5SlnjBv3iwGnthI+49FmTvJ2vxA5g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798659839;
	bh=Ry484Gx9tboBgcEpmTTIu8/fGqXEGIUGTB/NU4Qa468=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=L0JBEqQH/7JF15xYwOlg2KW9HQPGiX2sT4/Bqwew+XrK6PiDSFdIcuj08av388+51
	 mQQgoMoGxe5eCrUQmef5QDoJLO6CNl/bmJhA7lUY9bp876z0h2XBjhoL7anl8F8G+v
	 8hNTi4yuiVD21ewn+Ck6nK/Q/UYpAQD61MBGo+oez5irn24QqcJ/6jRqs5Uuz+750F
	 +xrl6S0cn1nQgvruQDiYi9c7GAXFh+lLQackK44sxw8yaMkAMPHjFFoRjy5LPtRida
	 g8zOlgh2/bno76ZGYkdGntXwSGn51L5He2gETLE6Cr9OB96C3ncbAX4+TdXAd39SBF
	 AZV6dorUUKP0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E155A40553;
	Wed, 30 Dec 2026 19:43:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 931092DC
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 19:43:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 786704035A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 19:43:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7r4cZp4Gdtj for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 19:43:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B4DAC40346
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B4DAC40346
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 19:43:54 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id B52E62003C8;
 Wed, 30 Dec 2026 20:43:51 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 30 Dec 2026 20:43:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:43:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261230162258.70939-1-giulio.benetti@benettiengineering.com>
References: <20261230162258.70939-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d53e3cc917cf8931cc270490b5e4974d@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] configs/rockchip_px30_evb: new defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/12/2026 17:22, Giulio Benetti wrote:
> Add support for the Rockchip PX30 EVB (PX30 Mini EVB), with:
> - the Bootlin AArch64 glibc stable toolchain
> - Linux 7.3.10 with the arm64 default configuration and the
>   rockchip/px30-evb device tree
> - U-Boot 2026.10 with evb-px30_defconfig, providing TPL (DDR init),
>   SPL and U-Boot proper, so no Rockchip binary blobs are needed
> - Trusted Firmware-A v2.15.0 for the px30 platform
> 
> The generated sdcard.img holds idbloader.img at 32K, u-boot.itb at 8M
> and an ext4 root filesystem with the kernel, the device tree and
> extlinux.conf in /boot. The serial console is on UART5 at 115200
> baud.
> 
> The stmmac and dwmac-rockchip drivers are built into the kernel and
> eth0 is configured with DHCP, so the 100M Ethernet port works out of
> the box. A kernel patch describes the RTL8201F PHY of the board,
> which is not found since Linux 6.16 otherwise.
> 
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.

For info, I removed
BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
which was not needed, since the defconfig uses uboot 2026.10.
I believe it was brought by reusing engicam_px30_core_defconfig
which is using an older uboot.

See:
https://gitlab.com/buildroot.org/buildroot/-/commit/0ff634293b09bf20b28688f7c80ffec74a44a52b

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
