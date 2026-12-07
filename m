Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158C3606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 15:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IQOQZXgk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E130A406E4;
	Mon,  7 Dec 2026 15:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V_xf0fwt6P2u; Mon,  7 Dec 2026 15:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D170240692
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796658775;
	b=nDtY3hmMq7NcGeRqyPl6nUxGgkFUcNsvjqAyO+m4xXWKgTYiADb4AhKH1Uf4fioxpj6K
	 ae8tWtPcfdsFuT+309rQLd19Z2AmfSBAuhJPL9wHhqiOXzIBmxocdoeZ/3Bw6yUO6/2nc
	 jAv5pCy1TsMDZFefkk6bpbZfdkjX3Ddlsv9d1feNE0kOcYBn+AlH9pU5xP8NFbm9io0X0
	 YJoYbjIQ6J4hIkIsL5SS84g5KCZmlh6desU2qPnnLbbuC74pjYuGs66QKkFIGbKmKnp0n
	 KNi49Ub9M9//sTaVZyql4rAgfxLX2SNJb2F3l62rOg5NgF3y2VTiJQHxuQ6NffmBdDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796658775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=bfkcfTb/nH/vscibqalEwUH/YndMyvTK4T1aVe4zCbc=;
	b=it+7Og/nY0kYSrIe9Idp7pWgeY3cTUfUUO8vvw4/+3WVN0vo3YNbm65d9BAi/3qtDoMd
	 2oGH9Z0vDLq+AIdPvFLtff/z7IAgYVTJhE03kaazn2enrUtU/bAOfYT0VxxqMHodU5VFJ
	 W+jHg7EKEy9bqqBWZRcesXdnSw4973qhuQo+t+eE8iLl/3rCwNrIfkJ3kUaWao1jNekYX
	 MwmX8m1i/tAB+o5vqkEl3t7Ao/XFnhY0ugRWu3+Uo/q+0uTjkFwbb1P4s1hiBF1liWhwX
	 LltPK+DTxBArk9aDaRIpBLXxtXHAemo6xrgxis4v+piIRuZI9Ae5Q40iAbv7yOvOFDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796658775;
	bh=bfkcfTb/nH/vscibqalEwUH/YndMyvTK4T1aVe4zCbc=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=IQOQZXgk8Q7PW9oujJe7SlHucI7oVisT/00fwq1RsoMNrk35ie+Mfyi5OLAONIGAu
	 jJRVCOXT7nwzxu2K1eem2JkXAdWWtnHTfu/R3tOmdzpeFYsMgM8DfWd0TgpGg9SyIQ
	 AmdFDZQpuLg1ja9iRrSlf5hnuU8wPJyliSFzB5bwhDZtmqLdMGR94FxgqnXDr/VXSL
	 HEecj5wvsfhLbYe2WEvBf2N+21eMBM9qsvNZQHFYITN8YoGlwuQfgwwViO2FyttKpw
	 CS6QDrR5TXWFxuDvLcszpP6I+ENo/QZG+Lpb/aYAvtUiPJYOIKfzcCJ+G2t83/ltoq
	 i+4mXngmUqjhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D170240692;
	Mon,  7 Dec 2026 15:52:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B7F52FF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:52:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 38365606F2
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ULNlU3zDVn5 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 15:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6961B605F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6961B605F8
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 15:52:51 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796658768; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:ZB/3RGo339VBsXTlYyVbyabJrtF1
 YjGoYJy7jaOLm9PhtrFnc7Y4oww4ALNM08WWePtyH08f1QJxJfdNZsgSNkeNxOL9+sru2B0JNdF
 KYkXFS80bEokp7QJQMpnpWSEpw0LxZ4kFta+2yHI0BQK7/A2votWmcr9BG/+tH28TcBC5KIRGSr
 4oFiAce/4fTmR2h1hqAFa92bxqazAJCHGKzZp3j2iSQszd0t697END1VDx+I21jIjoYBOa07p+k
 xA/ybaSMT6SZ1JigbL4Z4fOB4Iyhq7xA9qXpZ2kkB+RsFqWaK97wLAGnBXwVTNh6fZlanwC/0n2
 keDr3MusS8KFWw==;
Message-Instance: m=1; h=sha256: 2fQQ3m83YDONGzTEEdNjfQCJxBMWdQObdW3CEQIRu+8=:
 pD3lUChadEIdUgn7w4/gs5Dde6AC0CjdEuGX5uqfXDI=, sha512:
 UqZaZpYcg1QYbyZb/VpYNhYjenO2/QilG0IlijJQM+54ghhFbJIs3cUdFGlWNeljAtIz2J8RWt0yyd5hpCJ+Ng==:
 xG0ywUwQ6LGNPi7iRcMfbu0hRgbR+rfJf4S0c47UBYpKuIpVnXUtueSFCVF8cMiKqD2nex7G/rgrD9r+IwM8uA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MTzb8-1y0PLJ49UQ-00VREZ; Mon, 07
 Dec 2026 16:52:48 +0100
Message-ID: <33ead4b5-2dfb-40b4-8782-a2d4c7d14ef4@gmx.de>
Date: Mon, 7 Dec 2026 16:52:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Francois Perrad <francois.perrad.86@gmail.com>,
 Buildroot ML <buildroot@buildroot.org>
References: <20261207080343.272985-1-francois.perrad.86@gmail.com>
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
In-Reply-To: <20261207080343.272985-1-francois.perrad.86@gmail.com>
X-Provags-ID: V03:K1:svtdp2vMboZo+hyQTaAGmGKv0AKBLIzaQvm3CNBLdmYCAQPATrk
 le1q+SKWqAWuTBPVMitn2JKWc9prjO8P9M1ZOhdYcgOoPyNYLtqX5zeJlf+fcK5v30Ck6r3
 MaMROpz7I1jEQmMFgy+ZHsvMomt9k8qIREm3iRhuB0Tbh0vfwsjcNgQ3hFWeI3+F3JnoD1c
 on8lWxt+TZwK73aEHSw1w==
UI-OutboundReport: notjunk:1;M01:P0:Q7/s8ta+4/w=;1IojmzwAxMZbsuMXHX0jEEA0B9R
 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
Subject: Re: [Buildroot] [PATCH] package/libarchive: bump to version 3.8.11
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.26 um 09:03 schrieb Francois Perrad:
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to master, thank you!

To stable maintainers: I intended to mark this as a security bump and 
forgot to actually do that before pushing, sorry! According to release 
notes it should be one (and there are changes to match, even if no CVEs 
are listed):
https://github.com/libarchive/libarchive/releases/tag/v3.8.11

Best regards,
Fiona

> ---
>   package/libarchive/libarchive.hash | 6 +++---
>   package/libarchive/libarchive.mk   | 2 +-
>   2 files changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/package/libarchive/libarchive.hash b/package/libarchive/libarchive.hash
> index cd5943ebb..147578cb3 100644
> --- a/package/libarchive/libarchive.hash
> +++ b/package/libarchive/libarchive.hash
> @@ -1,6 +1,6 @@
> -# From https://github.com/libarchive/libarchive/releases/tag/v3.8.10
> +# From https://github.com/libarchive/libarchive/releases/tag/v3.8.11
>   # After verifying the pgp signature from:
> -# https://www.libarchive.de/downloads/libarchive-3.8.10.tar.xz.asc
> -sha256  56cad765459d5ee25a3b761f90c47d99379d28297fbfb72d908880d6b875fb96  libarchive-3.8.10.tar.xz
> +# https://www.libarchive.de/downloads/libarchive-3.8.11.tar.xz.asc
> +sha256  a3dc0872b1b39da34dc18ef1b944f0f11ffd37425d70ae04be679279f1cf43d2  libarchive-3.8.11.tar.xz
>   # Locally computed:
>   sha256  30e556b3959e3985d66efefec5eaac51d4995053caa1d3cffe6eb916f146f229  COPYING
> diff --git a/package/libarchive/libarchive.mk b/package/libarchive/libarchive.mk
> index 75cc034f6..39bfea500 100644
> --- a/package/libarchive/libarchive.mk
> +++ b/package/libarchive/libarchive.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -LIBARCHIVE_VERSION = 3.8.10
> +LIBARCHIVE_VERSION = 3.8.11
>   LIBARCHIVE_SOURCE = libarchive-$(LIBARCHIVE_VERSION).tar.xz
>   LIBARCHIVE_SITE = https://www.libarchive.de/downloads
>   LIBARCHIVE_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
