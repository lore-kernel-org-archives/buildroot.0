Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4233A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=erQcPW4m;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MH4XaFXL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 093396060C;
	Sat, 26 Dec 2026 22:48:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_JeMq7zuCxt; Sat, 26 Dec 2026 22:48:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 36C87605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325306;
	b=ShXEkdJOyXB/GtjkOTqHSJt1y5QBp6MQKkhMJX94c5p0rNH33CZsrPk5/MAkTYnBHht+
	 DNQKBEAxPz1wJQxZjI6NDvsY9QoIbdoHnhCAvLiA9RQ5NBVylu5r+6IobS1Pca+XO37yO
	 UnjfX83P1OPbrWALM3iJGUHB8HI2TALHjiYNt4uJWbwzcuZr9B2ltMdB/DR/Z5zlaXeKF
	 FT7lR5SjW7foi1AfIUwlhXXw+MOI4Qy88ypR2UbRukMG6At8dksIVuvU/zlt44mpssV1X
	 vff4X5EViQBiRFh7/82aA+pJjcHFDP1Xw6AgADqbb59Srt28mUl2Fkdyc/O0Lq8UuAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=zrV9J9P67zaiKxXd/duDRNnZe6jTh6YfWkUUFoqW/vU=;
	b=HYHp/Ik125xhgrlsc3pOtjRhZlGHQSl9QWauzFmCfkxglEEKh4aa06t5uNO3XKmNnSPa
	 dLVB7jh/t9dfDUSL+XkillySgkklezN8Imf8pFhXpuLzv0gxC9jy1KB4CWGjB3n53YfQO
	 r+3AVWy9ua5EZb5SWoCFhMD8F2tWMbDI7zPeg5VnL5vxgXOex5yK1yT5XY8lw3NiMSId2
	 fgYDmuDJUAiWRswZ6GhGt85/gtxI7XUZkDeW2lDY31zi6hTJucvyKegreo/QggS45v/Z1
	 9BgJeCbLIsO9kYEvPpaDb46kHFeUBVzOCXmyxQX6KUszyytiLXmMgLjDzBiP6JxLvgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MH4XaFXL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325306;
	bh=zrV9J9P67zaiKxXd/duDRNnZe6jTh6YfWkUUFoqW/vU=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=erQcPW4mDbqJvwquLY+GbD/skAB2BmJ+S2vZHBEDlId3P/ociPRlshdae35Y2Z5so
	 WCkgYIruR+rfAI2Ke7+R7CKtFCgT8IziMsk2YB4zRFcg+1I3H4n4jKhFMwtZGbueas
	 ZYUM8azh5ae0IghIuPUkFOUv+lbWYi1qP0cZ0sD6fVEVcnkkwJDfoAg6/02ukQIPEd
	 tpAHfcpi1g0h3BgKT41m4ardbxZCona9tXUBoIcxNxrtUcQpI1CuJtvjr5UlnYhdwr
	 e+sEx7GErDKwBqNiSNr1iD0S8Tmun2EJuzhRILoomA6svrYuGCDKiod1DQlPmQUm+X
	 4CFr2c6A6NDEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36C87605FF;
	Sat, 26 Dec 2026 22:48:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EC3B43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8091A605FF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VS18bNzyw7EB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C5E60605F7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=MH4XaFXL
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5E60605F7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:48:21 +0000 (UTC)
Received: from [192.168.50.196] ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id haYkxVrNc3CCZhaYkxj1nX; Sat, 26 Dec 2026 23:48:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798325298; bh=abLyVsEDVHs9Pm1H50/zJDSmf7KTwNKiQ3PHmD9JBuQ=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=MH4XaFXLWRV3QntxohvGe5DznBRjuwcVgVP2R/SfV2XOzdFGDkLn1z/d+lyGMJ4Pb
 RvWRzBd9lXw3kglSnbwNtXPHOzOf5mWzOlEhA5oYKEh8rhINbN5JSMG/WSfU0Ws9AZ
 AquJ9UObiKbOM1BRrU10PnACSNBrk4bFy/iV5akgUDSKpSTdkKtzUJTkaKPTGIuPuV
 G+fvUju5pI9gZOrLR7ZMBTkbA0wS3nUMgF0QqoWAfCGzd9eCWleGRjIvk5CnHYf3SD
 LRuqLy1UNfqbMXWiWFGIDldAURkPVWjFF6RRNEEAmH6hw3ikYeJOs9L24RkHJ+m0w1
 welpfFHhrCMSA==
Message-ID: <6af1dae5-17fb-42dd-b32e-7dc50c005264@benettiengineering.com>
Date: Sat, 26 Dec 2026 23:48:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>, Jan Kraval
 <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>, Fabio Estevam <festevam@gmail.com>,
 Bert Outtier <outtierbert@gmail.com>
References: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
 <20261226215147.1025381-1-giulio.benetti@benettiengineering.com>
 <azBDS2CLAa_RhJaU@windsurf>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <azBDS2CLAa_RhJaU@windsurf>
X-CMAE-Envelope: MS4xfMYYtDWxJsFd2yxNrdi29e6/9GSDbOUAryvbG59cGmAxh4CT8rTTuAZC06E+2Zf1sLpCmBB5iIDTWSWocYTZ/YLM/+ht0quXkbHNPrSl6/zotG045C6Z
 PKgK4ObvhrjPaviM+POKBMWIJJnWSwm435dYIUc0DgIM0S2vlK5ZuIDHcMPu3NOEygba/KSj5OlO7+pHu5R3dV5YFKs2yJDSjVpjyzsSrDdCXa6pE1HKS0Cn
 0Ps+w4wlI49fYKUijhuYjRNuk+0wo9/kcYBK+LQ2sGGQJIvIrTMnSW8tRo2Vpcyj5VWZM3yDaVf02SziMCyODv6KLjy6LHVzpEMe8yG1idDBTNtuWjiu3YHc
 mGmWT0qt6yRdDEl3OLFFCLd8xSvFnZug8pMBVRM5haobo+Yq5nV6+T7vs9iOLx8NrZQBriILO6F6kk38DXkoUV2wmAWvABOaCajnRSrJCqjd2Fpf5DIMyoeq
 H6KGfoA2hkuAnIxr8tiP3pHvYBjxso0/AJKvn5OOtLKosaFelQx/YmqrQvAzOv7PEe4y13IkkuPRII31fvDc57LjbgmC/6iOEFoOMt14coTaJBlwNaSGewbM
 mLQzVpPRLb0uBTHGHqCt+nj3iTUzZECrlsx1JUG6Xu5MZ+TJ8JQE9UHLGygk8i8y8eg=
Subject: Re: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump
 Linux to 7.3.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 11:44 PM, Thomas Petazzoni wrote:
> On Sat, Dec 26, 2026 at 10:51:47PM +0100, Giulio Benetti wrote:
>> Hi Angelo,
>>
>>> Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
>>> board.
>>
>> 7.3 is not an LTS: kernel.org lists it as stable, and the latest
>> longterm is 6.18.
> 
> Incorrect, 7.3 is an LTS release. See https://www.kernel.org/releases.html.
Pardon, I'm also working on that Major release.

Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
