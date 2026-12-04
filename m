Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F40B606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 23:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cIveWZU3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 039B440EF0;
	Fri,  4 Dec 2026 23:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rU_b187WI_Qf; Fri,  4 Dec 2026 23:52:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A39840ED9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796428354;
	b=FQB3sLpntIQKPfKkGn+wiFoeZpLHGTOKdWdZron+Pn3Nl8Tsi3jIfqjn0ul/OpWZawol
	 ODU0ipk/odb8Iil3nOqy+Ag1MFnHokRD0EPlNHDsNT1DAAGjAS5rzCQSVwteXFXLhX8kz
	 uXnyEyfBkcGfegnU/9KRtDbeNBHEJTuFvCkU+xYlqJHaHdDQ0yGQkgXe1H9r5H+yo4lkW
	 4r1jCiYliKLjklm4QBWRAFi7kwqCoXbEItiDjtRpI3ssNgD+GR5lG+7DCk4VhHUZfpPd8
	 zWhDeAgc/ZZddGhUK18ewh4BhbRbEXw0zE6XNYkDvzs7mBt88wMHInTGCape+wHkAjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796428354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=ky8BvwI+fA2eeet/56FHDcKwKdWf3MyFokLE5PyulIs=;
	b=LIRJX4mChNBp+1Kbb0yyQffG/bMJUNKOTQ9LMy6fo5uJtidvs70s+pBiz4SmBYlworJ2
	 H+KUhp/V7x7KXjnWPW15pQ9wzc0Mf2i8CB2YfstmRUgbPCBvxcDFfyF2yto6coJ7wBESW
	 LgwFPDwnKYfMZyOKqP3QxtT44S1hv4Gv7VAhSuT4CJfJqNFy+wQp754orL+LJVHtHN2Ju
	 BV4faLd/O3UIDItMMR6ZGFYV8yafz2pKkeqgyP/uggOJ4bvTph7kldEBnK3vZyYWZrXVY
	 JgoOScUZ/QGFoVBv+EiiNG7rLEQxXhyCGKkYyQWy4CRIIyVSm/1B51YLYyn6WuKpipg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796428354;
	bh=ky8BvwI+fA2eeet/56FHDcKwKdWf3MyFokLE5PyulIs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cIveWZU3jN86VBQ7HvjAsbRaKC7aakJhO3VdxP3nOZro/3XTYSDR8G2ErmKlBjdUw
	 c40noAaYnYrKs4g3vlJMnj470dy9DFNXq2Zu6G3fRa+08C9hvU3N1pwuCceBJlC88a
	 NlwQn22eve8lQ/0uijDyeRrHrTo/KIljy/dAj8hT+iFk/iP2G+r85PM//8sw43/e38
	 bedfB0iP/qNUWOsTRe3zSdLC4rl4z20SwTuyWDsnS9kpsO03rAgW/Rc7j1SHg8i14a
	 IqZP7pQpSR4ASDbvKdax2DTTpEtF4EcSQyttT8f/fZRqxfJwjldTbqCiBjRlBshPKC
	 +GVMj8/H3Pnug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A39840ED9;
	Fri,  4 Dec 2026 23:52:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 299862C7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:52:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F31640ED9
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:52:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1urCDfg5RfH for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 23:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BB7640ECE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7BB7640ECE
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 23:52:27 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796428345; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:g7iLuTQGZRs2MzxoUIEqIofxceld
 U2B+wg+0LkTlUtbe9poaqdT6uGKRmcXGXpCeqm+woxw8DG7y+s9IAfxfFWef3xGk5wwZS59m8J+
 JFDlf0d6Mg0szyxF6cp6P3RI5N3HCWv5yVKfBTG/4e5LUAAEVlTLKXstbDfaR70Hw/X2ekzHUZO
 XaO/F3/jV2qZ1P72MacsntAYH41sBbhGMkJzM+v3LXgF50yNmhgkgS0OKtRIpUgm4qSI/iew/th
 dG9v34yb81sMeU1IYVuH7wEZKaCpvVEnFyfNswnscZrFk/1BNDXhqFL0lm0wc/Fb0+rMec0i2eQ
 Wo9wQ9n35bjDJw==;
Message-Instance: m=1; h=sha256: WgZumHxoJhz6busohn5pxl2e4yqDwVKI70JZBvs6Poo=:
 3CHwesJYhEclwAlpBG90ajUl8woNjFUjTQIEJVSi0S8=, sha512:
 yMlwfDXxwm9h/qw7a3VivywdIWkeH6Y+ya1ylPsStrh6nr1liq/veM4dyzeXj/j3KlRFBCWHGF3SgPidp1BPhg==:
 +VPyG0T4LtBljemON+eDeYM4nbocVLxn1fHaVz5D1rdS1kHTfSpXU/3PtcoiEvENvgGxd8gMKBDqc+sTZU0dWQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MFKGP-1xfyqn3lAf-009KiC; Sat, 05
 Dec 2026 00:52:25 +0100
Message-ID: <235caa2b-e47e-4227-95e4-be40b0412966@gmx.de>
Date: Sat, 5 Dec 2026 00:52:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sam Walker <samuelrandolphwalker@gmail.com>, buildroot@buildroot.org
Cc: =?UTF-8?Q?Ga=C3=ABl_PORTAY?= <gael.portay+rtone@gmail.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Martin Bark <martin@barkynet.com>
References: <20261203035154.469-1-samuelrandolphwalker@gmail.com>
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
In-Reply-To: <20261203035154.469-1-samuelrandolphwalker@gmail.com>
X-Provags-ID: V03:K1:Hn98WXwAWi+5FbTEZQyqVtvauagJIzblCgBHlfG/TcPymm8tj06
 NVwwQGCmE02wBERDDYlTe+7WB1A+8c16QzRxaE1mgHGrGelk3gviXeN5a1mwSxU/AyLXvwi
 /OGLwMB7tlSe17N4V2KNbqfm1/CQ58D0xnTWF2TYHBwI3LdI952vuS0pc1JHcABYG+SwJYC
 Wu0IpLA/VMP5+zbYEftTg==
UI-OutboundReport: notjunk:1;M01:P0:+FT5TqrxEOs=;W8ZeTIT+pOHC6zcW/SAUKcqhudO
 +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
Subject: Re: [Buildroot] [PATCH RESEND] configs/raspberrypi5: install the
 DTB overlays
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

Am 03.12.26 um 04:51 schrieb Sam Walker:
> Raspberry Pi 5 boards with the BCM2712 D0 stepping (2 GB boards, and
> 4 GB and 8 GB boards of hardware revision 1.1) do not boot an image
> built from raspberrypi5_defconfig: the kernel never mounts the root
> filesystem.
> 
> The firmware applies overlays/bcm2712d0.dtbo on these boards, and the
> defconfig disables BR2_PACKAGE_RPI_FIRMWARE_INSTALL_DTB_OVERLAYS, so
> the boot partition has no overlays directory.
> 
> Drop that line, so the option takes its default (y) and the overlays
> are installed, as raspberrypicm5io_defconfig already does. Mention it
> in the readme note about overlays.
> 
> Tested on a Raspberry Pi 5 Model B Rev 1.1 (revision c04171, 4 GB,
> D0) with 2026.02.3. With the stock image the board does not boot. It
> boots when overlays/overlay_map.dtb and overlays/bcm2712d0.dtbo are
> added to the boot partition and nothing else is changed, and it does
> not boot with overlay_map.dtb alone. A full build of this defconfig
> with the change also boots it. Not tested on a board with the
> earlier C1 stepping.

Is this still needed? Looking at 
https://github.com/raspberrypi/firmware/issues/2044 it seems as if there 
was a firmware bug, and the fixed version should load a different DTB 
for D0 stepping. The closing comment sadly doesn't have any details, so 
I'm not sure, but at least it doesn't say the report was wrong about that.

If that fix applies, "broadcom/bcm2712-d-rpi-5-b" might need to be added 
to BR2_LINUX_KERNEL_INTREE_DTS_NAME to actually built that DTB.

Best regards,
Fiona

> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/59
> Signed-off-by: Sam Walker <samuelrandolphwalker@gmail.com>
> ---
> Resend: the first copy (2026-12-02) was rejected by the list because I
> was not subscribed yet. The patch is unchanged.
> 
>   board/raspberrypi/readme.txt   | 2 ++
>   configs/raspberrypi5_defconfig | 1 -
>   2 files changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/board/raspberrypi/readme.txt b/board/raspberrypi/readme.txt
> index 8e1009f254..d6a7efe3e5 100644
> --- a/board/raspberrypi/readme.txt
> +++ b/board/raspberrypi/readme.txt
> @@ -165,6 +165,8 @@ After building, you should obtain this tree:
>       and 4s) use the miniuart-bt overlay to enable UART0 for the serial console;
>       the Bluetooth uses the mini-UART instead. Alternative would be to disable
>       the serial console in cmdline.txt and /etc/inittab.
> +    The Raspberry Pi 5 installs them because boards with the BCM2712 D0
> +    stepping need the bcm2712d0 overlay to boot.
>   
>   How to write the SD card
>   ========================
> diff --git a/configs/raspberrypi5_defconfig b/configs/raspberrypi5_defconfig
> index 6043db67da..564d08fe8a 100644
> --- a/configs/raspberrypi5_defconfig
> +++ b/configs/raspberrypi5_defconfig
> @@ -20,7 +20,6 @@ BR2_PACKAGE_XZ=y
>   BR2_PACKAGE_RPI_FIRMWARE=y
>   BR2_PACKAGE_RPI_FIRMWARE_CONFIG_FILE="board/raspberrypi5/config_5.txt"
>   BR2_PACKAGE_RPI_FIRMWARE_CMDLINE_FILE="board/raspberrypi5/cmdline_5.txt"
> -# BR2_PACKAGE_RPI_FIRMWARE_INSTALL_DTB_OVERLAYS is not set
>   BR2_PACKAGE_KMOD=y
>   BR2_PACKAGE_KMOD_TOOLS=y
>   BR2_TARGET_ROOTFS_EXT2=y
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
