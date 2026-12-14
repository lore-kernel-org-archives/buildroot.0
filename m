Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A08D606A33B
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 21:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JHWRmY5S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4030360A78;
	Mon, 14 Dec 2026 21:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndCiKaGLHHvz; Mon, 14 Dec 2026 21:42:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F354E60907
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797284564;
	b=kVke1J3O0p8zlouEU4Dj6AQqkYe9DXb0/ST59q3gcOvme1/KZmbNWrqXP+54PCA/ryVT
	 xRs7Zd9FuezovQasxqCV9vNKYxHQV+L6vTIDLXUZcg9RI9HMw3Eja2bYAHjoTXe3rSAct
	 s5Z6sKhn5myaFAw7Xfp8+gG7OyNPbAu3E/9T9FvHhdUb2VgGCFCQWW/HEX5iDBc1Erj3n
	 h8s//XbcE2g6VxHBoLg1HhCiu8RXLlqOFY/ZUTDaqN2plXSc9Lrot5CQvjO5utpWRmwCU
	 ufOiieIiHQ9igfJY0lp1OTAXfkAzSVWEgIlcgQN5GzmPgv16saGBrWjD8j5QLoNF6TQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=GyUxzvPLp8XMoK1pdvluWXM69UMAAlYATcKOEe2YS+U=;
	b=kEmtp364Q065t4ZYHs8llfGUVvoohVJ6rZFrRvCoHWndSwXJSFcKTlGXD+uilQ2Eg0PO
	 ekUcpYEcXAsf1eUJO3r9yMnq3whNaQRdb30CPGVyYlxYUjHKtX8GIlM384fL2SZUN7Rjh
	 OZP82Wqa522l+m24s2TAP4/Y3pmMhL8O7YaPt9VNJWuRN0FHghDAGlP6hZR6LU0dfcgY5
	 mBNkmZzMeRZQhjIR5gPLH5hpSkT98qN5VpzsMIne2L9CImoOZOobh0P2bn0IE0pH3c63m
	 +M9VEQR0sNRg8fWDoSsV+CP5CAZ8FJ2C9zQLJWGmoRgb9gXniJMHxA92d6OTz+fTX5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797284564;
	bh=GyUxzvPLp8XMoK1pdvluWXM69UMAAlYATcKOEe2YS+U=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=JHWRmY5SvHB3WW53ubCdn700h9n3f6WHY7w4Li7b3e4EO9InIZH4308SYw2lxIEjD
	 ewmPHZxcE10NzjmbVrC3IDJdf4LhoKOtTUXHBpfD5RoD3q4JPGv5zH/Qwgt0BwXj8m
	 0eayWbqCCCUGcaPBwBpIL22ub1XnTFDchoQdw1NzHpciFIR6WxpHa6HmeHvfowTnUg
	 3ejd8xrm3wtVSQ1UhT6a1vnrEgGwjEYKaAJ6U3uRyRglH3rSsfjGQS29Aw6U90H3Aa
	 HNLzQzS8qormwUprmW+Fvbt3WlkWcfAmqpylFW9/Srm2ByrnZu6ZxNpkgz/Qg7VOMr
	 4+7XUCFtWTRlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F354E60907;
	Mon, 14 Dec 2026 21:42:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF6FDD7
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:42:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A58F280BEC
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:42:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QIRmzOf6XiZQ for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 21:42:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E832580A92
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E832580A92
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 21:42:40 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797284558; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:VukxpcuJzIIUg/FnuRiPhFvw5+Bs
 1KXzb3+3FumBwPmxYkpSUq+qgHrpBB9WnQzmULlJyhIgqawp3m5EE0sAI9JW5QZuBXu6YZ6DzNw
 Ne65OBp7yaUVklLaXcFXGoFXhC3qQZrR5k3XfGxeevDgYid4fu2Bmti3xNcqUCKxeqpbxVyZTLs
 Nhg/WCBX+PJ+a5A9Q3hurttuifwpFFEYzE3MAxHIoQi6Y0nkq6H/RUPRbFrzsUEPuFc7JqpacYS
 YPHMZID+NrYbPvGQ+eX8xNCAAZEDCQduMIJKf2L55zhv37FhwiiolLPmjNK7bDSFQvjljBae4GD
 M+3sRtOgkPwtKA==;
Message-Instance: m=1; h=sha256: DHFhN5yMGBcd/tHxsnbFwGduqsDL0ybB0a+U47W8UE8=:
 L9708ikSU4yaF32pFPqBUaAQYkYrJ2WNw9DgisOSt90=, sha512:
 9vEbsPU6coWm57gWHIjjZ8wWLCPL898PeA10fR6aKMrJuvCyQyVx99Qbs5P3JexXjuZ8eAbhA7omCZjGs3p+Dg==:
 4SfGTQbd2RkRimRdAXtxC0q6tJLcRbLfQjtiA9WQaybNCaDrkDE94DLWCJOOhGEKkTFAfKnMD0yPZgCEX5f1tw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mk0JW-1y5vni1I9w-00kOgR; Mon, 14
 Dec 2026 22:42:38 +0100
Message-ID: <c98d1313-a6fe-4626-9093-6f32bb52b85d@gmx.de>
Date: Mon, 14 Dec 2026 22:42:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Korsgaard <peter@korsgaard.com>, buildroot@buildroot.org
References: <20261214170801.860050-1-peter@korsgaard.com>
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
In-Reply-To: <20261214170801.860050-1-peter@korsgaard.com>
X-Provags-ID: V03:K1:COorHgkuH0gl6NQENqmdV/FdXxKw2qDcVbzllvxXNwidpy3l7Yc
 uZ0ezTjwy3CJrgQt31tqAOdRbeH2jyJlzUi9u3I6MCP48mSnyNC7I4K8rngmHrA8f91XB7i
 EEw5vrWPce0OIYh2UeJlkGNf+2ELUvevo+hzPHFOLJ/ugsjkpuEwphATjPvyvWVU6uX3JDR
 n/vuAQYT2DrBGl8FtCeXQ==
UI-OutboundReport: notjunk:1;M01:P0:yZYKYlrScHk=;n6MwwGmdr0/8UOLkm2fPcca2KJF
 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
 woOp5LxFb5UhynYn5h8q6uDijOR9gu+LHX9NQ==
Subject: Re: [Buildroot] [PATCH] package/mtools: security bump to version
 4.0.50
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 14.12.26 um 18:08 schrieb Peter Korsgaard:
> Fixes the following security issue:
> 
> CVE-2026-118384: GNU mtools before 4.0.50 has an out-of-bounds write in
> parse_vses in vfat.c.
> https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00002.html
> 
> For more details, see the announcement:
> https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00001.html
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thank you!

> ---
>   package/mtools/mtools.hash | 2 +-
>   package/mtools/mtools.mk   | 2 +-
>   2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/mtools/mtools.hash b/package/mtools/mtools.hash
> index 13f34ce044..5c608b11f9 100644
> --- a/package/mtools/mtools.hash
> +++ b/package/mtools/mtools.hash
> @@ -1,5 +1,5 @@
>   # Locally calculated after checking pgp signature
> -sha256  76dfea98d923dfc9806ce34bd1786aa9b5a39d70f56f26c0670a348c664f1d2a  mtools-4.0.49.tar.lz
> +sha256  6adccaf371081efb6cf2fe687c88746c0978bafeb9deed5c2b03992704a1a6ab  mtools-4.0.50.tar.lz
>   
>   # Locally calculated
>   sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
> diff --git a/package/mtools/mtools.mk b/package/mtools/mtools.mk
> index d4923a46e5..a9c1852076 100644
> --- a/package/mtools/mtools.mk
> +++ b/package/mtools/mtools.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -MTOOLS_VERSION = 4.0.49
> +MTOOLS_VERSION = 4.0.50
>   MTOOLS_SOURCE = mtools-$(MTOOLS_VERSION).tar.lz
>   MTOOLS_SITE = $(BR2_GNU_MIRROR)/mtools
>   MTOOLS_LICENSE = GPL-3.0+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
