Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BB3606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XVlmuM5u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51F4C4062A;
	Mon, 28 Dec 2026 10:45:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wY-Z2lym50ct; Mon, 28 Dec 2026 10:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3B0D9405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454757;
	b=O4dqyCzVzs8a66zJPdwKgZ4Mm5xYWReonkZN9dtnWU6t5RuBLHiVRio+VRrkvJRzQpAT
	 0XPFBXT9A0svDwDFsdvY9n/gqvA39z8YbbNZ87+A4YH6z6b/4SOoXgNejCrJBP3mmJUaa
	 jgoBRSmF2qAcrYiPkX30bTPMPz+Qme+Vc14UcQzyEvjtLmUm0K1tMzB/hlEtQU+5FN5Fx
	 NeCxNYJC//lGLeTX16mmqbnvZvXhyH+gAarks5Kgs4S7+NbpmuAEgIpblyJxS/G+ltpgW
	 0qbQ2RO/D1Mwsavel0zujAA+SRMR+R8HzW2OtBnO+C+Qv7tghT7tWZh2fgjHm5vBviw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=Wji/dUl9xPQpZXY5youDfc/NqYVD55Z4IkLRjZ45ufU=;
	b=g1ycIBI1zS8Z6dZCnb1a5ptVKq4DOm0YR1+LFXEO9EGAvr2kp/NL5qHFVjlbl5Z4oWIY
	 aHudD8FsYPUVKBZtpogNsTDSvAK54q3W4PwSxPXzUAYhTl0QWCsej5qV6VEUtWzQ9PG7z
	 17NF/zNr9J8aSnstjueKQ/iGElgTRF+9T33uOF/Dm02p7C7yG/64unQpai0S5XiKxZdY2
	 nK2X97rph0UhhZH+eKEaDGiUUv2MV5KljfU1Ufz9t8+PhNM452XbBK/NYgWk4BogQdwoj
	 XaP8f1lQpJWnGPXA6HlSfXF8zJn4ycTm825num6pX9ub+0zcBmjmLNDFZ91zgiMDHzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454757;
	bh=Wji/dUl9xPQpZXY5youDfc/NqYVD55Z4IkLRjZ45ufU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XVlmuM5uXAe+RVto3TyLIqFQNl0+9plNj2iGfLZhSeiqcgTgZJmmQXk2ps8blXptu
	 /Xa+Z44n+/JevSROPO0US3J3IhwQPoufPK9hv2aGyWylVtUYWae5fjez5Dgd6k3/jb
	 ycTxkim/lDseinM7OAnIUu3+0y5hcPykTZV1wmryv84jORqlssHVLnkbfkIAwjb10C
	 IvYVKxJPDRz8+H6gKfZTmQZEOrJbf8wU94GRQzujbGSJ/w04TYjIx9w60KRTIcYBGT
	 AZ6LRZttjNhplmjrBjN3RVe2H4d4gsmAOg8x0yjDg9qMABrszT99UYEM+Lo9p7KNM9
	 auKQ3ZPFHdsRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B0D9405C0;
	Mon, 28 Dec 2026 10:45:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BEEB11A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A45E280B00
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m2i9dtRs2WWf for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3CA1A807F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3CA1A807F8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:45:54 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798454753; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:KNlUKKiG31KTSy/21SDylilFBgyL
 +kihl+7osGBpOlSLWUCArAcaEj8RDM4q+ElKPcr9b8WMTHyePr/pzWZjVvbrgmj3w6oE/xdxv6c
 HpYoAKmMbeRXNBh2s0TZ2jTYCF29oLdJgqTNuevXCaX1FPaEkebJR+gv7d65zvFxO1YOFQZPwIa
 tUIQDIkhN9IrkQg7+AtaNtKUJmldo4X4AFvS1Ve+Yr1M9NDVd9NR+hK24uocYXAPJIqdauR56Km
 NmOMx5xl/Esjj1mcBGWFAveWKtLXB7lNXALBrCXFYZqDx2YfSfbHOwLHY/6gRCjRz4bnhSzHoGc
 Z00GhVNmSLqJHg==;
Message-Instance: m=1; h=sha256: B4CasWlV7FBJBt11xizCAivt6fvoewPss7BDl1KUWRo=:
 rXzGUAZxoneeoPzeG7ayaIT0xdvF7KgOfT+9PWkEhtw=, sha512:
 n2uwX895FMLk59eosS4iXPtzEg3ECEEOT5PfR/T+Yo6iphNfB+vduNGasPbHgW7oNSW0uZocOxv1GuaAsNd48Q==:
 yrx3DKRGpmYH6a4HVshARv0QQFkpBnVcpOo4HHtYDXyZhtYg8MZfS24siyWCJqMJJbIQaJckf1GcwT8yaWg4eg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXp9i-1xppr20t6i-00Wu7R; Mon, 28
 Dec 2026 11:45:52 +0100
Message-ID: <5624fedc-c4b3-4d5f-9c51-ab931567c917@gmx.de>
Date: Mon, 28 Dec 2026 12:45:51 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-3-fiona.klute@gmx.de> <azFXFgyRhXfWbeT1@windsurf>
 <9e7efc14-e9d5-4d89-ba2f-69b743c501b9@gmx.de> <azGSisf76lvK3Que@windsurf>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 xsFNBFrLsicBEADA7Px5KipL9zM7AVkZ6/U4QaWQyxhqim6MX88TxZ6KnqFiTSmevecEWbls
 ppqPES8FiSl+M00Xe5icsLsi4mkBujgbuSDiugjNyqeOH5iqtg69xTd/r5DRMqt0K93GzmIj
 7ipWA+fomAMyX9FK3cHLBgoSLeb+Qj28W1cH94NGmpKtBxCkKfT+mjWvYUEwVdviMymdCAJj
 Iabr/QJ3KVZ7UPWr29IJ9Dv+SwW7VRjhXVQ5IwSBMDaTnzDOUILTxnHptB9ojn7t6bFhub9w
 xWXJQCsNkp+nUDESRwBeNLm4G5D3NFYVTg4qOQYLI/k/H1N3NEgaDuZ81NfhQJTIFVx+h0eT
 pjuQ4vATShJWea6N7ilLlyw7K81uuQoFB6VcG5hlAQWMejuHI4UBb+35r7fIFsy95ZwjxKqE
 QVS8P7lBKoihXpjcxRZiynx/Gm2nXm9ZmY3fG0fuLp9PQK9SpM9gQr/nbqguBoRoiBzONM9H
 pnxibwqgskVKzunZOXZeqyPNTC63wYcQXhidWxB9s+pBHP9FR+qht//8ivI29aTukrj3WWSU
 Q2S9ejpSyELLhPT9/gbeDzP0dYdSBiQjfd5AYHcMYQ0fSG9Tb1GyMsvh4OhTY7QwDz+1zT3x
 EzB0I1wpKu6m20C7nriWnJTCwXE6XMX7xViv6h8ev+uUHLoMEwARAQABzSBGaW9uYSBLbHV0
 ZSA8ZmlvbmEua2x1dGVAZ214LmRlPsLBlAQTAQgAPgIbIwULCQgHAwUVCgkICwUWAgMBAAIe
 AQIXgBYhBOTTE4/i2fL6gVL9ke6nJs4hI1pYBQJn9S5IBQkQ6+MhAAoJEO6nJs4hI1pYvz0P
 /34nPCo/g0WbeJB6N75/1EkM9gDD1+lT4GdFEYYnCzslSxrIsL3kWuzG2kpqrErU8i7Ao/B2
 iE3J9NinRe613xlVUy2CU1VKaekm3YTkcfR7u8G/STNEQ42S46+3JRBMlLg1YldRsfVXq8tc
 jdwo193h4zrEeEmUDm8n43BPBhhwNRf+igtI8cNVyn9nBt6BrDnSswg497lrRjGjoP2zTkLT
 Q/Sb/6rCHoyFAxVcicA7n2xvaW0Pg0rTOrtA9mVku5J3zqyS4ABtoUwPmyoTLa7vpZdC33hy
 g7+srYNdo9a1i9OKF+CK9q/4auf3bMMeJB472Q5N8yuthM+Qx8ICySElyVDYSbbQIle/h/L7
 XYgm4oE1CxwiVCi8/Y/GOqhHt+RHLRGG1Ic+btNTiW+R+4W4yGUxL7qLwepIMY9L/0UcdnUa
 OBJk4waEX2mgOTmyjKR0FAGtaSH1ebz2UbY6pz5H9tZ4BIX7ZcQN0fLZLoi/SbbF+WJgT4cd
 8BooqbaNRoglaNCtTsJ7oyDesL9l0pzQb/ni1HGAXKW3WBq49r7uPOsDBP8ygyoAOYw4b/TX
 qUjJYpp9HcoQHv0sybSbXCFUMnL1E5WUhy8bBjA9fNtU43Fv3OR2n5/5xSn6o33XVMYMtkrN
 0AvEfAOGGOMJWktEYA7rxy0TQiy0ttUq0eQszsFNBGQ1Nr0BEADTlcWyLC5GoRfQoYsgyPgO
 Z4ANz31xoQf4IU4i24b9oC7BBFDE+WzfsK5hNUqLADeSJo5cdTCXw5Vw3eSSBSoDP0Q9OUdi
 PNEbbblZ/tSaLadCm4pyh1e+/lHI4j2TjKmIO4vw0K59Kmyv44mW38KJkLmGuZDg5fHQrA9G
 4oZLnBUBhBQkPQvcbwImzWWuyGA+jDEoE2ncmpWnMHoc4Lzpn1zxGNQlDVRUNnRCwkeclm55
 Dz4juffDWqWcC2NrY5KkjZ1+UtPjWMzRKlmItYlHF1vMqdWAskA6QOJNE//8TGsBGAPrwD7G
 cv4RIesk3Vl2IClyZWgJ67pOKbLhu/jz5x6wshFhB0yleOp94I/MY8OmbgdyVpnO7F5vqzb1
 LRmfSPHu0D8zwDQyg3WhUHVaKQ54TOmZ0Sjl0cTJRZMyOmwRZUEawel6ITgO+QQS147IE7uh
 Wa6IdWKNQ+LGLocAlTAi5VpMv+ne15JUsMQrHTd03OySOqtEstZz2FQV5jSS1JHivAmfH0xG
 fwxY6aWLK2PIFgyQkdwWJHIaacj0Vg6Kc1/IWIrM0m3yKQLJEaL5WsCv7BRfEtd5SEkl9wDI
 pExHHdTplCI9qoCmiQPYaZM5uPuirA5taUCJEmW9moVszl6nCdBesG2rgH5mvgPCMAwsPOz9
 7n+uBiMk0ZSyTQARAQABwsF8BBgBCAAmAhsMFiEE5NMTj+LZ8vqBUv2R7qcmziEjWlgFAmf1
 LrEFCQeCXvQACgkQ7qcmziEjWljtgBAAnsoRDd6TlyntiKS8aJEPnFjcFX/LqujnCT4/eIn1
 bpbIjNbGH9Toz63H5JkqqXWcX1TKmlZGHZT2xU/fKzjcyTJzji9JP+z1gQl4jNESQeqO1qEO
 kqYe6/hZ5v/yCjpv2Y1sqBnPXKcm21fkyzUwYKPuX9O1Sy1VmP1rMzIRQHXnNapJJWn0wJAW
 079YqdX1NzESJyj4stoLxIcDMkIEvOy3uhco8Bm8wS88MquJoR0KlyBR30QZy9KoxmTiWKws
 Mn6sy4aX9nac3W0pD+EyR+j/J9SWSvOENAmn4Km+ONxz93+oVLWb+KHtQQloxOsadO0wwiaZ
 xUT7vJcxSgjrHugSs+mOLznX/D8PfG/+tYLFlddphcOGldzH0rxKfs53BplAUe+LEZY1AU8p
 0WDK2h097ZQ0eZiVZlvAKSjwsjow2tpqwamtfNKrFg/GFRbNZcoQuYsf3vBW1CiZ5JQ6Vh2A
 bCn+vBDsJwD9Hcht1eVRxnIq745SQ0naL48Q3HGpKdXZpJoBQZ8bSAFhRSb3m+P4PE272rLY
 6FCkqS+UeX7RBpPkkIDoL7WS9HdvDHuQ751D56WkTnIpoF+sgW6tOEcfgFrYf3rVvh6G3B8S
 FPSOJuHYnwzMFrDNxQQKb0uS/j1s2dnlS55MouCvd5pShM5iRFzE7k3CMeS4NkhFim0=
In-Reply-To: <azGSisf76lvK3Que@windsurf>
X-Provags-ID: V03:K1:i2/ObtsVHZaqzIQKimhcFg7ewpvJWmzyyC3s/xuIwDJRQUlUkjU
 fZf2vg3bGOFtV5BC4g1MrFAcjft0CZCuoJawvyz/v6EQPXxSFBEmvTI2cbz3nROqUtt/Uq6
 SBUAnM7QR3uhP9aUIJNEVGWAb5pXSYidenIvXNiiPdS9TAhxdhxMdC2Gn9Lt9HwciaLKVyC
 QUgvTH/yJGdhyyjtpK74w==
UI-OutboundReport: notjunk:1;M01:P0:Qm7doMsAHAY=;ggF+Na7r9RWITwBxzkq07i9CRgr
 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
Subject: Re: [Buildroot] [PATCH 2/3] Makefile: build SDK archive in a
 reproducible way
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28.12.26 um 00:35 schrieb Thomas Petazzoni:
> On Sun, Dec 27, 2026 at 08:56:25PM +0200, Fiona Klute wrote:
> 
>>> Are you sure date +%s is the right incantation? My understanding is
>>> that date +%s returns a timestamp in number of seconds since Epoch,
>>> while mk_tar_gz expects an ISO8601 date (YYYY-MM-DDThh:mm:ssZZ).
>> Your understanding of "date +%s" is correct, but the documentation for
>> mk_tar_gz is incorrect:
> 
> Ah, so it should be fixed :)
> 
>> mk_tar_gz feeds the value to "date -d" to format it
>> for tar, so any format "date" understands for -d works. E.g.
>> package/pkg-generic.mk already uses "@0" to set the Unix epoch.
> 
> OK. Do you want to put your patch back into the "New" state then?
The documentation change should be very simple, I'm just going to send a 
v2 of this patch with that prepended. :-)

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
