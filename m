Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E863606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VyCr5fst
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13B96405CD;
	Mon, 28 Dec 2026 16:25:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rgTB5FlDlf-C; Mon, 28 Dec 2026 16:25:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2D950405D1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475103;
	b=fBOGODyv7s6DS30a/uSaOyEyPr48ydagas2uWkSDBqruIXQpn8KCygXH8AsDKe/7v/eH
	 kbbtHhAcOMy/nri8OCx6aZWvUdLUlf7toLPvjAP9pET/8KidIOWiE+hWuzo4U+din1I7A
	 NJs4s+UDvfbLiXGL4QSiiQHAsMOlVCZ5tjwZGPoRbyWgXN+66tgtf4C8Pd8g0S5fE3PYW
	 YAJ08Qhv263YpwpbxMUzV7xjfGOijNE78OOsmQQhdAzgsQuK+QCgkf2YMhHBR5dXUVqzC
	 VZmCVStMfeUqjj9A/Fftds5G0z5fxW5DJ7cDpMUuW0UaV+rpVIDUx95rNGAgRCHUdmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=A5nYQMEBx5JuBiBrGnhcmSKTf3qN4GS+1p4GmsSlbQk=;
	b=G2Ha4B4AcmO7Xe+Y1ka+Kbz4Q8Z0glFpFWMlqIxQBUIdtKUnlVH7WDmGyWqCs23ie8lO
	 Zt9TDHyntvaEImiPZvTSpFsrPffY/fwIxnIwISoDHxPqB+c3Mb1RuS3QjA9vwvZq+MtyM
	 KlGhOhfPUAzgJguHihb5DX3fL7CRTnTxhP1vT1S45USSIIYCJ7H3HoH5S6HB0TZblZ+rS
	 2XSCf1s6Tef7IlWMWfh2T2aArtAKIvKPgGtCLhoA45P+RTV8R7ZxB6yT0dEJTvwuTkQYt
	 TYgDXlzvlX52Nmkimuk+GwdjEkWJ/rMIrXH4AVs3MTsq9ZgALkWvd7yrwYAjYuZCCeg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475103;
	bh=A5nYQMEBx5JuBiBrGnhcmSKTf3qN4GS+1p4GmsSlbQk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VyCr5fstznkKIXFrb9DoM8iS9ABqTKl80Syd2KAitg6BjWexcCm75dGtGbSIDS6qX
	 4qIdwkKg+2VLDAH9aMBDQ0GwFLNDh2SKEp+UvEPUomXRFGxNZc18ef7Z4D1L17jLQH
	 Y4xj404uAumrqUgGw97k40J9xGP50Pp8TWQizm02eUln5F8YrQR/ES2SaOmre/XJLL
	 XqY8VQX2a6ee7LMKF6/cBfQMDPHcA04todEQJ/y3aSnBlpKeJnzgQPP4qvTkDtOKaT
	 5llQGVciPup6vM1qeQhz5U6Bo4AHbOddJddfsn3l5uPW8LPd2U5xEU7p9puJrsopta
	 jXvMAxs4ngJWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D950405D1;
	Mon, 28 Dec 2026 16:25:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89D9E2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:25:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6F01F40145
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UWLF-wib4S2u for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7326F40135
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7326F40135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:25:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 2C67A1A1771
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:24:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0246460776;
 Mon, 28 Dec 2026 16:24:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1EC4B11550051; Mon, 28 Dec 2026 17:24:55 +0100 (CET)
Date: Mon, 28 Dec 2026 17:24:45 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
Message-ID: <azKNSqny5p83ApRY@windsurf>
References: <20261228170951.1736492-05-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736492-05-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8188eu: bump to version
 2026-12-28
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

On Mon, Dec 28, 2026 at 05:10:08PM +0100, Giulio Benetti wrote:
> This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
> from struct net_device_ops and changed the cfg80211 key ops to take an
> enum nl80211_key_type instead of bool pairwise:
> 
> os_intfs.c:1090:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?
> 
> Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
