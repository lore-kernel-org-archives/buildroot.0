Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E61606A331
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Aqbqq6RH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 716636064C;
	Tue, 15 Dec 2026 17:23:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id twdiFE05fOQV; Tue, 15 Dec 2026 17:23:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDA51608D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797355398;
	b=gBVHSi3487qys1WKd1WsrToRTw5dMXlIXEtcoKmItYQXFGcRcOE9At9ulykW7mYIEvmZ
	 rZwU4AVyAhcWYW+zGIUebcoUVbQXzcv+DYlgn//fAhgMJ0w/Cf0RvGFt9VDdm/hlEgwAf
	 yf1IhGnIljavvARuihGmBrBHl6hVoAGzzIwk6tNgljffc1m8HYe/cTkadt69+FoL6mxa9
	 qX3wVfqj7HwJg7QUePOaKzZZHvXFAEJzM+X+PJOR5SenSY7eOMXg6FJE+SOsOki8N+ixZ
	 AtQZ7dGc83ybZrd10PUgFzK55qUAjkbrADdmehRcMI8Qb9OIcvUiBDYkBeV442m/KHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=keWD5GX9XwQgyzOsLgn1ioCcli6lkUqS1F2b8kAIHjc=;
	b=GxIybI3kxObmQlwOgYlzVDUpFef+KHqaWTPaiSr0cn4RjR4EFM8lpQ/oGiWJN8geBUlp
	 wc8BM6s88LeyRbwra6vINzRXo6jo+L8c3z0MtrQwCwh4O3clcYx0KLlSeqwI0BSxB+CTe
	 XcyfAr9uAwK5wkbERQNW1bL7rpuNYP4B4GHbYaTjiolqiK1Lcg9OBNSregwP+PUkwJ3K0
	 /X8td0lsqmtPLvCEZwvYEXLTC2wPcot07TXxXSaMwMqDQlLodI+qrW0/lsGN+rmaaPNVv
	 xbfSUrfMeu3GU74NH1i7HTid+QYAxaqOBMFBF/jypEkRYSGyr+R4yYbO/WZU67CoCIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797355398;
	bh=keWD5GX9XwQgyzOsLgn1ioCcli6lkUqS1F2b8kAIHjc=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Aqbqq6RHgs2/FgX0489qfZj90nKTr3iHdiAfR0nu4KkbrhFzXhOqGu48lPilrueLY
	 1mxitoxCYVlqUZGEagpBp9JOwoMRxi8tgcb3rt7xlyrBBRIkODny5Xr4qrssix2fkB
	 6ESp8SH6XljCPg+UYfn5GRPa9GquhP5YdQuzpZAdm5Vzqatp7/CLxiG3pKllfknIqH
	 Jj43fl6bLY2FecIA0MdtoEiTleIGZH2dY/lHkLV2auiCLXhnp9WMvg/YqS4XRJUdtm
	 jj30DaVefo2OicrfcvgNZZ4aT2w0W8XxoRrALM75fDkftK2WVn4owvXB0k2o9TYAcF
	 2nVF6CDMQni9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDA51608D1;
	Tue, 15 Dec 2026 17:23:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 75D0AF3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 17:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 730F240550
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 17:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jq9hxLAGAERB for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 17:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BD5B40541
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5BD5B40541
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 17:23:12 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797355390; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:FlY2+R7uXEq+2V3tHZbObNsGnZfk
 8pn1yXQyICRyCBRu7j6Vt98G0XWzW5xj9w/+/j6CU46LDXD2xqLKZjWbqf3UerdGYi/ffcS64di
 4S08kCbsIVlcNZL0z5mUsqK3ZtDIprfDAo7mT1EViRWP0lVkZOFqVkdmLXB8p9hV1eGxcbxc7lA
 /DV7YtTzt8sr2jHlzZW1f4q6oIIBAL0HFl8IeIcIjy6qVTGb1l8KQuiwKysnIobYpXd1J99ZABV
 ZeqdUb/qwCuwVOfj/c5YcxP/cgRzmNOZ9LiFfG3sFAxChmcf2jfrITGjm0/H89dpcDr5ISkoEuL
 p7fZN8yMiG+NQQ==;
Message-Instance: m=1; h=sha256: l6O03+ws50FJAbz6arzvlDUQ7bkFtqnwiRX4Ryu/iww=:
 zNmfTGH5U6LzirB6FHHXxfBjxVL6bql8aIpR3YVCEC8=, sha512:
 /Pc+jZvidgOmjMz8KER0lfp6/fq/A1O3xSFQPoF1isyip7kn1LNF+DWEdy/4uWM3cYhQIOfQtiUB8bVKgqgs1A==:
 HzOV4wTwuKhJ6VR1nurkV2u5bl0CGCU5UfUrkIZoeI8iExqdQOMGqUaBsrFxbJLkp3ZKzffKvb2kZqGQONsrgA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M5fIQ-1xkeqE148Y-00GoV8; Tue, 15
 Dec 2026 18:23:08 +0100
Message-ID: <01029b7e-15fe-464d-b15e-e7aa8b6ede0f@gmx.de>
Date: Tue, 15 Dec 2026 18:23:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>, buildroot@buildroot.org
References: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
 <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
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
In-Reply-To: <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
X-Provags-ID: V03:K1:LchA0SsH3HX4c7wwhxg8kucHMwO649SVX/r1sG6ETD0o65CBgb7
 E7Y5E2kkstaKArDpLqWxNtHisZRzvEaf2Cl9hCNUvzbliHdi0ZuNDs3jI6wzT6NM/4Zgtx5
 DjEo5fI18bvOKTamDFqTL7dZRDluwj8nhsYx/mtqN7wYSCGWj8nUwaZo44jHxa+a6wqsUDT
 p4aouGOSjUzRcHdeF4JUw==
UI-OutboundReport: notjunk:1;M01:P0:IrmIG/kWPdg=;z34W8f00QKH88r6ykYhD5jkgta7
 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
Subject: Re: [Buildroot] [PATCH v2 1/1] package/python-shellingham: add
 dependency on host-python-wheel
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 16:59 schrieb Andrea Ricchi:
> Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
> ("package/python-setuptools: remove obsolete wheel dependency")
> host-python-wheel was pulled in by host-python-setuptools.
> 
> shellingham still lists wheel in the build-system requirements of its
> pyproject.toml, so it now fails to build when nothing else has
> installed host-python-wheel beforehand:
> 
>    ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>            wheel
>                    wanted: any
>                    found: not installed
> 
> Fix this by declaring the dependency. Both the target and the host
> variant need it, since both are built with the host Python interpreter.
> 
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>

Applied to master, thank you!

> ---
> Changes v1 -> v2:
>    - add Fixes tag
> 
>   package/python-shellingham/python-shellingham.mk | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/package/python-shellingham/python-shellingham.mk b/package/python-shellingham/python-shellingham.mk
> index 7253774d..6617f4f4 100644
> --- a/package/python-shellingham/python-shellingham.mk
> +++ b/package/python-shellingham/python-shellingham.mk
> @@ -10,6 +10,8 @@ PYTHON_SHELLINGHAM_SITE = https://files.pythonhosted.org/packages/58/15/8b3609fd
>   PYTHON_SHELLINGHAM_SETUP_TYPE = setuptools
>   PYTHON_SHELLINGHAM_LICENSE = ISC
>   PYTHON_SHELLINGHAM_LICENSE_FILES = LICENSE
> +PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
> +HOST_PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
>   
>   $(eval $(python-package))
>   $(eval $(host-python-package))
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
