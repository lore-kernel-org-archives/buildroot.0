Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75384606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 23:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZeuvulLo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 588C5606EA;
	Mon, 21 Dec 2026 23:36:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZkMrhtrfvu88; Mon, 21 Dec 2026 23:36:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9245C605DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797896175;
	b=ZTOp+ApsZ9OM73Rk+aeyN+F8X4zOz1gnjv88lIIAW3kihQkW5b2dS2+SUmIeSCWSVodh
	 ZN/fgL67g5bBKlrvT9dsNzm/N9H70xYZIWzQTupVw2LED98BF0QOJnRnjFOrcfxh29bqQ
	 RYSKDknE5C63+Pe6RJKjiInwqW4OgfctW29bVQZKaeM5cqEHN4ZpQAz6+r5xiBvdhWdtl
	 7f5yea1EvPic5HYCVOhmTkmlkQEal49LzLI3m5SxELtQSiO/NsBVBC/QvBfss+iE+aA0o
	 TOY867hNuVBEL96dFPkv0DPRFpBYijcsIPg8R9dighCIQRAS8PJv1H3pKauHZUKcBTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797896175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=cl5GmJuOpt70GrNeyxOf78spsddSFryazWWBEcytM6k=;
	b=fPO6SdvrS1ysiPUlqbXiW8lfkVpxg7/NrD4GDJv9C6ejkfBKvPdeKsNVAri5mJVug6FJ
	 SWAWm3we77CPklQhvjDLjodWFu6bqWvL8V4U0C7YgTShU5B6iHajJ592de/5I2cnJBB8U
	 tX3W2c/q77w4GAx8gWw7GuJfQMkTqkOc1H+Wtpze4BHYOGJq6q/dyXvIpMQnzw8akCijh
	 TfK55KkrNEDWss0po0fHSCXenyLy3jf2/3rcAOPERoHePNdM3kZNSmk03Badsn6Z1Ph1P
	 eHEgKX8QvZSCCnzHmVFie6OEJHuDToj64dcHOn14KaojGh6rzo6aNdceCtkf6Ug9ksA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797896175;
	bh=cl5GmJuOpt70GrNeyxOf78spsddSFryazWWBEcytM6k=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZeuvulLoEBKAcrxhFAHjVinBG6YD/7R5RTvrTfMvPaUqO8VFYQfAxRSZPLmGv3Qh4
	 pDDKP7pNOv7KmdYSb1AbrGfrVTBP8k3LpA+y0C2ojPHNwoFotuu5UpTRXwPTzFKWnS
	 RxWHvECQcbI5Z0FgLgb98cd4NWAz0ehK8jvNPfK1WsMvpoQIsmxuvJC8vfrcM1X6Mc
	 J3+QQAf9+UQtrM3VSgIMEQdzXjLCUtBtGY9ndDDtx8wbtrX8wbbma3guuc8dgqpbAp
	 8jXRhdQ9kXO72TmerU+lh7LQXaGPD72BelU1wF7l0bn9QQrrl7ia32QMDX5Kr2iyyh
	 jaT22gFOZkGyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9245C605DE;
	Mon, 21 Dec 2026 23:36:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C7319330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:36:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A4DE2400FF
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:36:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ptCJ3MohaKRC for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 23:36:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 81E65400D7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 81E65400D7
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:36:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 18F1C19F57B;
 Tue, 22 Dec 2026 00:36:04 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 22 Dec 2026 00:36:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 00:36:04 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>, Giulio
 Benetti <giulio.benetti@benettiengineering.com>, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261221195901.2343960-1-bernd@kuhls.net>
References: <20261221195901.2343960-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <0f06147b52d88a3c856731819df5e3e4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/4] {linux,
 linux-headers}: bump 6.18.x series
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

On 21/12/2026 20:58, Bernd Kuhls wrote:
> Update the latest kernel releases to:
>  - 6.18.69 -> 6.18.70
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
