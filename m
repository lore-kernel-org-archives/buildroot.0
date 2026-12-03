Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35098606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZK/QjvM3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B7536176D;
	Thu,  3 Dec 2026 21:16:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8R2tvUyu3psx; Thu,  3 Dec 2026 21:16:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 12FB4616FB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796332565;
	b=caXDF9qWhq6Siwswp3qRndoKaM0MgzRfHiLme5/A8dSFChLYpW1TuHgGGGl711yuSAmn
	 0xYBVo46VRjrPRHuBOMOzF8vwmhtEWJr61BavwpKjR6ijp3irKiCRyN21S09VPzdj8oYY
	 APwUTHzAL9eqBp7gV7xWNH+QK40oHNAfWTCaw9rrsYzw71rIurW0KCgnRRukCSLRZdrNE
	 Y9mR8YHSfO9XJpzFVm0XMvyGeJTwYh5HL+LX9MnLIPfGPyI0Y5LRScpYEtZ/QjUmRcNyP
	 JnPdfFxM4iI4vEfW4/DFuzS4sxHd52pgSMYPUiSYUEnSU1n43EqxqhUY1kJy/C7YyDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796332565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ucQRsyB1+mOHLgvSFpHNfilC/1Ih39DZ1jtGJUqJnl4=;
	b=pKtEwyuVE+k5E1mnljsVZUX3Yx7tgMtOWXeM6gy13wO7z18pKtP73ePqXpuc09jEhNeP
	 KlO9azFpGMYbZ7MoyIDWiTrbum4+CY2NNZLoDFAcvN4TE6B2AS3Op1WbPCWK2/kvPfZTK
	 kqNURs9u5TS6h3uVWvYZzkTSdPNQEcJ52aKnvkLVTk5FfbO/M/KUF8LQU4WPLzTnWzCfU
	 hatGf+h9NmtmmMAHh1WEw4gG5626FEw8wx7bYoQz28Ohmznek5ZwC360ateYFxZPpI66t
	 IhPShXSyBNvA4G+lzZ5erpFLlunvvHHhmseKn9zqU3AWyFtZOEqCGKqM32U+/E9aHsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796332565;
	bh=ucQRsyB1+mOHLgvSFpHNfilC/1Ih39DZ1jtGJUqJnl4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZK/QjvM3J6A446JQ9+AI1OMg28FIyDQQ99R5LJuHJyl5XtuYnaEddLtfLH10NVAdD
	 TDnEtC1ef6mmUB2br/ZgirgWxA8yvxAYqqANd/lWWEFI5B3tg8qGOxuQMQcmce1yKE
	 4TEVvVr3+q+xZU844yykk23OZiaEON5+is3uEVzIFo1CFltsyELoa0246JJkyzBkXd
	 iaNRg4z/VHNVFUZH9TK2mpR6p4n9FohPGurcb0fr5zKnKcLegoQJwHy71Aez6BCqQ6
	 TryonrxHL86Bc8lYtm0z1KLde0pK9KfcfjR8Ak2Icwsf2bZzLaY0jcDdgWOcQErwi5
	 AfDIUU1Gc4hGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12FB4616FB;
	Thu,  3 Dec 2026 21:16:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 10D5039B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:16:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0307640D05
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:16:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZmnghaUCKdYA for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:16:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FFA640D0D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FFA640D0D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:16:02 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 4196FB00585;
 Thu,  3 Dec 2026 22:15:57 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 03 Dec 2026 22:15:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 22:15:57 +0100
To: Manuel Diener <manuel.diener@oss.othermo.de>
Cc: buildroot@buildroot.org, Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 Martin Bark <martin@barkynet.com>
In-Reply-To: <20261203080145.3337246-1-manuel.diener@oss.othermo.de>
References: <20261203080145.3337246-1-manuel.diener@oss.othermo.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <5a377d1e3d68cb8aa1ca3f0037c0b92c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/rpi-firmware: bump to d86e09b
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 09:01, Manuel Diener wrote:
> d86e09b matches kernel 6.18.66
> 
> Signed-off-by: Manuel Diener <manuel.diener@oss.othermo.de>

Applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
