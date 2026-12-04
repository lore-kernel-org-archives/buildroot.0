Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5C7606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 23:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SVAfOB5B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80D8C40EDB;
	Fri,  4 Dec 2026 23:40:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JgtBBY4Pi3z0; Fri,  4 Dec 2026 23:40:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35BB240E57
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796427640;
	b=g3NriCdRhuaLHjvy+Ct+OTEaQVEfNwPKgibnTSCCxHTqWSjy2Gijh8XzYJdSODXLQd4b
	 3A57mpdxEwR6JzlwIv7qAjKaqRLPhrRGGHa/sPnuCpP09MCeuErk+8/Jp5hawNAF+GdJ7
	 oANTsmpTi+sVb7C4M5ghx6G70IyrYuFQcXPxKoKqL39oBDHSHaYpmg/+ynZYtRgbqac7j
	 Qx24ybHsSDUz4qde5m/THoXbxlCxnJEHLGS/uqZWvsnIO4epCi85AzqHDq4E3K7ewiWEg
	 gWKp8yuyvrtbBy9J5wuMWWA+ru8AUGr3eNQdyRR+544rdRZZqMyZiksDiJYbOPA1nXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796427640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=3kx0fQG7a/rq7MSuXUPiQQ/W+SvcIBp5XqnAXy9h/0E=;
	b=gMWyUOEgjfpV611sX2r5JO2heNMvnZurp1yJghzX2JOUtgl1+6OWJBP+verkeY5Wcv+X
	 7cLhFjJ5vnK1pf4IpZ8uRaKX/1kI1h9kQTZcHCVM31RU5n9AGQTslJy3YY7r3SJr1Mb3w
	 Cymjk3F2x9XSKthhVigGZp9Cum7i1y+bMZXAl7gGS8a3DQwBgbKX5+34F3zQwSdEmP5I4
	 J7nyoUYMYilCYd9UsWFY8gv401KoR5OgGybFWAG40A196jjIJjUTivQ5jYbMjmxiJBbd2
	 Tt1ebegO6Wt7PJmZ/U5SLTPAMth4wanKhFwFMNYvA0+bmHRUQwois6Bgv7hEhrNG25g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796427640;
	bh=3kx0fQG7a/rq7MSuXUPiQQ/W+SvcIBp5XqnAXy9h/0E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SVAfOB5B7W01fjQbCenDBndhvolgpSb7gXGxTdp8HK7YHp2fhX+/3JRkrDBGG7yBs
	 C/MBaj2shjWlHbddqn/Kp8vZZS7Cu8GYFceo38NqE9Xov/vfXiR8RPZq5Ty1MJ4g+5
	 HCQNClMcx2LMGNxS5GnLv9b3WbP/wM9QUaw8CFopbzg9OU5EvbvLanw9GSrZlooxyf
	 81b+dmh7ZVFdn/AF5w39cnppxsBLVls7Bimx8l1Up5DlyIbpnXKOmyDEqMhw0uunc3
	 9Bi3ZlnIjd+7uo6Lrt7VlcN8UKu9bW8X1MAK5etMV7JaALQh4qazoCxq/ASOiWy4Jo
	 7ohC442+qQJrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35BB240E57;
	Fri,  4 Dec 2026 23:40:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 971F22C7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:40:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D24840C79
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:40:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCCisa7iVMRh for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 23:40:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E1A0C40C71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E1A0C40C71
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:40:32 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796427629; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:VhYEliEjF2s6vN6taqDZ18chJdAZ
 eZSE0W/zMV3lQXF+lc62LDEa5t5LYvKoRnbptPDzGDvj2tOeBiAnHqJ1DxV5pBja1OGQe4Y1a/k
 ZCpDnBnbvq6YKuSPSSOYGDoPbqvAPsLAiJkjST9DFjj4E6oMnwKBIGIXOym7oF25yVARvNy1fiz
 yy1x1qpzHZyE/fUtEcY53qMfrfP+qbq5aacTZ607d2Qk79+LrS2mIfDY69sdFmw9aC8STwcxii9
 UfG3V9L6R7vVNlTRXKQpNX4AZXsBkWtaPb3n5JcPBpWmQoCCScpn40trUv3uOwMhV7cWRu8DWzK
 ORToZ48ZTPwISQ==;
Message-Instance: m=1; h=sha256: MLnCa6GcsbLt5cd1fBOySiso+mSUWZ2jjn6c5ppJN4w=:
 vGIYfwEQeJ0PovKsLVXgDpxhs3THUGkU1LBXGdYwc5A=, sha512:
 wkoqjfBMFpnD6oOF5dJ+uCGYbgUA6dSxaWoSKK9b5VWtrtqPK6JeiogHjbg7FtQH8D3NGIam17Qiq4fFLB48rQ==:
 KaRuiHspNF/lf+bIKUMFM9d+oK4ExIaVweFbckP0bkWUlDg/4Sf+P3pTKpzzECs59eKbSgRzWTpLRVkrlYR+Eg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N17UQ-1yaxs217O6-016y5G; Sat, 05
 Dec 2026 00:40:24 +0100
Message-ID: <3e5937a1-85d8-43a7-9206-871b3d38e71b@gmx.de>
Date: Sat, 5 Dec 2026 00:40:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>
References: <20261203214515.2242827-1-ps.report@gmx.net>
 <20261203214515.2242827-2-ps.report@gmx.net>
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
In-Reply-To: <20261203214515.2242827-2-ps.report@gmx.net>
X-Provags-ID: V03:K1:NRjNG9kkBcD3OevHMPRyAGD37qnJmm6eQhWsNpuHQy/Vip1fSAu
 PuNNLEwAUdg+1WQoCylCZT7QuvkitJFQjGjq97h+0Bp57Zipq3TuOW/OX+lqmO1Iyw0cyt9
 iVzs4YQonfn4I1i+DSu+5NpOCI4lZmDGPjsp9XRrFD6aYUp9fPTaoK83u6L/ezA2f4CKRws
 NBPoZ5THiBbB/cU7zlfKg==
UI-OutboundReport: notjunk:1;M01:P0:6KkWgjL79c0=;HVkOqXcx97Jqt08RC4zIkHTPUVT
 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
 f/5YVP++wxTiHIAvBtBAsyuGrqjQ==
Subject: Re: [Buildroot] [PATCH v4 2/2] package/eudev: bump version to 3.3.0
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 03.12.26 um 22:45 schrieb Peter Seiderer:
> - bump version to 3.3.0 (for details see [1] and [2])
> - disable new/optional systemd-hwdb (not needed on target/host)
> - add '--enable-tpm2' for target and '--disable-tpm2' for host compile
> - new group 'clock' (see [3], [4]) already moved to common udev package by
>    previous commit
> - add upstream patch 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
>    to fix compile with toolchains using kernel headers <= 5.10.x
> - change sysv start script usage 'udevadm control --start-exec-queue' to
>    'udevadm control --ping'
> 
> [1] https://github.com/eudev-project/eudev/releases/tag/v3.3.0
> [2] https://github.com/eudev-project/eudev/blob/v3.3.0/NEWS.md
> [3] https://github.com/eudev-project/eudev/commit/bce05987bfea5cda8060f59159becb7de7353a46
> [4] https://github.com/eudev-project/eudev/commit/82956a47e9191f4c1d8a8ceacaeaf1a9d7581847
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Series applied to master, thank you! :-)

FYI, I added a note that eudev now needs glibc >= 2.34 (if building with 
glibc) so people with old toolchains know why it won't build.

Best regards,
Fiona

> ---
> Changes v1 -> v2:
>   - disable systemd-hwdb
>   - add '--enable-tpm2' for target and '--disable-tpm2' for host compile
>     (as suggested by Fiona Klute)
>   - add new group 'clock' to common udev package
>     (as suggested by Fiona Klute)
> 
> Changes v2 -> v3:
>   - remove existing group 'clock' from systemd
>     (as suggested by Fiona Klute)
> 
> Changes v3 -> v4:
>   - split group 'clock' move to extra patch
>     (as suggested by Fiona Klute)
>   - add 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
>     (as suggested by Fiona Klute)
>   - use 'udevadm control --ping'
>     (as suggested by Fiona Klute)
> 
> Notes:
>   - This version bump increases the target install size from 11.8 MB to
>     14.0 MB (according to graph-size). See following (uncomplete) list of
>     installed file size values:
> 
>     eudev-3.2.15                        eudev-3.3.0
> 
>     /lib/libudev.so.1.6.4  199K         /lib/libudev.so.1.7.15  339K
>     /sbin/udevd            435K         /sbin/udevd             927K
>     /usr/bin/udevadm       459K         /usr/bin/udevadm        979K
>     /lib/udev/scsi_id      139K         /lib/udev/scsi_id       275K
>     /lib/udev/cdrom_id     139K         /lib/udev/cdrom_id      271K
> ---
>   ...util.c-add-missing-import-linux-fs.h.patch | 44 +++++++++++++++++++
>   package/eudev/S10udevd                        |  2 +-
>   package/eudev/eudev.hash                      |  2 +-
>   package/eudev/eudev.mk                        | 10 +++--
>   4 files changed, 53 insertions(+), 5 deletions(-)
>   create mode 100644 package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> 
> diff --git a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> new file mode 100644
> index 0000000000..9241f19c59
> --- /dev/null
> +++ b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> @@ -0,0 +1,44 @@
> +From 8c4317c7b76e15aa18f0c80678179599aedaad08 Mon Sep 17 00:00:00 2001
> +From: Fiona Klute <fiona.klute@gmx.de>
> +Date: Thu, 19 Nov 2026 21:43:53 +0100
> +Subject: [PATCH] blockdev-util.c: add missing import linux/fs.h
> +
> +In Buildroot tests using toolchains with kernel headers 5.10 (glibc,
> +musl, uclibc alike) building eudev fails with:
> +
> +blockdev-util.c: In function 'blockdev_get_sector_size':
> +blockdev-util.c:199:23: error: 'BLKSSZGET' undeclared (first use in this function)
> +  199 |         if (ioctl(fd, BLKSSZGET, &ssz) < 0)
> +      |                       ^~~~~~~~~
> +blockdev-util.c:199:23: note: each undeclared identifier is reported only once for each function it appears in
> +
> +BLKSSZGET is defined in linux/fs.h. The missing import is masked if
> +linux/btrfs.h is available, because it imports linux/fs.h in
> +turn. Except with kernel headers <= 6.1 [1], where linux/btrfs.h does
> +not import linux/fs.h.
> +
> +Systemd's src/shared/blockdev-util.c imports linux/fs.h, too.
> +
> +[1] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/include/uapi/linux/btrfs.h?h=v6.1.192
> +
> +Upstream: https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08.patch
> +Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> +---
> + src/udev/blockdev-util.c | 1 +
> + 1 file changed, 1 insertion(+)
> +
> +diff --git a/src/udev/blockdev-util.c b/src/udev/blockdev-util.c
> +index 823b0dc5c..fc9355143 100644
> +--- a/src/udev/blockdev-util.c
> ++++ b/src/udev/blockdev-util.c
> +@@ -5,6 +5,7 @@
> + #include <fcntl.h>
> + #include <limits.h>
> + #include <linux/blkpg.h>
> ++#include <linux/fs.h>
> + #include <stdio.h>
> + #include <string.h>
> + #include <sys/ioctl.h>
> +--
> +2.56.1
> +
> diff --git a/package/eudev/S10udevd b/package/eudev/S10udevd
> index 8eb764f652..4dc5eb3566 100644
> --- a/package/eudev/S10udevd
> +++ b/package/eudev/S10udevd
> @@ -42,7 +42,7 @@ start() {
>   	# start-stop-daemon returns before udevd listens to kernel events.
>   	# Wait for it, or the events triggered below may get lost.
>   	i=0
> -	while ! udevadm control --start-exec-queue 2>/dev/null; do
> +	while ! udevadm control --ping 2>/dev/null; do
>   		i=$((i + 1))
>   		[ "$i" -lt 50 ] || break
>   		sleep 0.1
> diff --git a/package/eudev/eudev.hash b/package/eudev/eudev.hash
> index 0e24957621..58aa19b695 100644
> --- a/package/eudev/eudev.hash
> +++ b/package/eudev/eudev.hash
> @@ -1,3 +1,3 @@
>   # Locally calculated
> -sha256  eb69809fc0d1187f2463ab2149c53aa9f42a78e59f14ebea68eae6cb6b4fc1c3  eudev-3.2.15.tar.gz
> +sha256  8fba6e4f49ea4b1938828a3c2e7cc48874816c68621386e527076b6477f5d6ef  eudev-3.3.0.tar.gz
>   sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
> diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
> index 0deb0e53c6..94634f4405 100644
> --- a/package/eudev/eudev.mk
> +++ b/package/eudev/eudev.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -EUDEV_VERSION = 3.2.15
> +EUDEV_VERSION = 3.3.0
>   EUDEV_SITE = https://github.com/eudev-project/eudev/releases/download/v$(EUDEV_VERSION)
>   EUDEV_LICENSE = GPL-2.0+ (programs), LGPL-2.1+ (libraries)
>   EUDEV_LICENSE_FILES = COPYING
> @@ -14,7 +14,9 @@ EUDEV_CONF_OPTS = \
>   	--disable-manpages \
>   	--libexecdir=/lib \
>   	--enable-kmod \
> -	--enable-blkid
> +	--enable-blkid \
> +	--disable-systemd-hwdb \
> +	--enable-tpm2
>   
>   # eudev requires only the util-linux libraries at build time
>   EUDEV_DEPENDENCIES = host-gperf host-pkgconf util-linux-libs
> @@ -79,7 +81,9 @@ HOST_EUDEV_CONF_OPTS = \
>   	--disable-manpages \
>   	--disable-rule-generator \
>   	--disable-selinux \
> -	--enable-hwdb
> +	--enable-hwdb \
> +	--disable-systemd-hwdb \
> +	--disable-tpm2
>   
>   define HOST_EUDEV_INSTALL_CMDS
>   	$(INSTALL) -D -m 0755 $(@D)/src/udev/udevadm \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
