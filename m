Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5435606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WXopeiPb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7526841026;
	Fri, 18 Dec 2026 10:51:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fxl3BMnmsXex; Fri, 18 Dec 2026 10:51:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 63E8E40FEE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591085;
	b=R5pLPwK6Y3qv1uIzej7+xkKwrt7yOg/J319RXQ6AWR/sJadMpofNaKdzojrew8BZpJNS
	 eLzoSVRsMgUHDedJCIIvB56UBk7cVWQgepQXbyhLlyrg3347YxEeOcQ/LMMrh9DZXHGpq
	 h45DZfJJLFsXGSxfLAMzOc3Ra68+XLq4CKgbJ/QWb1+7orPgWUq+7EQ41prJ2Zj5rsata
	 kJKsFSZyH8eGblwi3tNy4XUcYtcH8UOX8SIyL5fbjKfAspVZan+/qr4aiIKM2kPKW2qE0
	 T+kjm4p7vuFbiJ/+2jaio3zWXx7yBkHkEBazquO73zaUd89hAD8vlWC0h2ajco6t3dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=HA69OaFXProsLIxPS9QgZpejLJERb1fZUtH8s/djxHE=;
	b=k8YUUrX0LECWp4EJUzf6N0+VRGaYdCiQjPQ4Td629/1yu55B7H7FfKm3gkn1LC39cQDF
	 dpX9FA8w8C4fZppCpjSwx4MvsuBt1SwAkjo/3nLyS6Ncnpp8xHqmfT27B6lKgFXzMbhES
	 HxcQX3BE1gnHIa66suhl7syE1bfcgaLey6y31kb11w3tMBjV4q559yYKaIT1a5FJ8IRt1
	 5YyU77F9rQKf8/xoSyK6lp1l14xN70DJ7VVnQRRc9VjkI2ikm0NWgAcQWY281z30ROx+g
	 Y87cumrCzvjP2kbkfjt9mXSgXO6hESUB5u4L2/okHEndBIvgxk2dmJmaeiNgYx+joUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797591085;
	bh=HA69OaFXProsLIxPS9QgZpejLJERb1fZUtH8s/djxHE=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=WXopeiPb5o3RScp2QHxq/Tn3CLTcYwIVOV8s5WSQTwv4rc+QmV7rC98ZEQoiQaJlv
	 c/a/pHomHxtzPcjxBoTrEhZl4zfEfAPXdXLMrPkn2oyNbLnznf11X6xwezMm43nUv3
	 jYXlZJe1a2YxwDkz9A5G8Ye8yPXLnH4+EiWG4F6IXdzZ8ZEyvkWxwZZQ/He1DBXrwl
	 foXw+ADlsPQYl47rO4SKIUVH0M55bOLVRYXvOokafvQCw/4WOw1imQWCnERww6GS92
	 y/BVMurX8mjEXOGQxGavQHCRwpUavqj6U1KiftXuHz0lxuzLrrjuKf0Hpe64LDK78v
	 KJLLDKq9/dTEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63E8E40FEE;
	Fri, 18 Dec 2026 10:51:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7901425C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:51:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6917D822D8
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lF7NX3r3OZCK for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:51:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCBD4822C0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCBD4822C0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:51:22 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797591080; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:D+6K5SeHHk/u4VGLmYJpR9xuKmJS
 ZOgryAvuC9mF6bjnPQjI9w8qo4pYv9RlreR8GtiIRZf7TRgZpRe5XEIxi7F2G89Tl2+z5qDnB4u
 QiDNzebVR8LVX8yoAO4GPYBhblOl7JY9FgL6bxUkCAjQiAUZqpbXdgWdbAn/4Mf2ja9VLr/ZTqa
 N+nmg1PtUUSFTX9ksn+1PR26jbi/9MKXOE5rpF9PnmibPmsVMtQ6wX3YBR61/6MWSKAZZdy5kEx
 N68zx+yL7na8RZDRXb5LNelOsAQbhAyVk8X4/rGo5HpbKg1drfRjUe9sNXWfNgGN0L6pMmcGhsY
 P5rfSn3JX28h3w==;
Message-Instance: m=1; h=sha256: Aaj1sjF8JvBv15/PSfoa7iCza9iVWgXCtdxotJaqLjw=:
 S59W3z8okJm6Dujn0hudIdWxY+qBNA6dqkcnyLWXiro=, sha512:
 wmrY3s1DLVYkPAs2wiaz05inANKtbU06ueqOss4Ow3hgGoXG7BPa6RtA5piq5BD1kx+Hu1+1jT4oT2xY46t2vg==:
 PRvR3RGWPUIrwJqtJViCW3xWow+QlZZzJI3XqrI2Zik9UwryO/GBCyaldD5QMolEvT1byiNVZzO82kXlk9DL8A==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MNswE-1y2lbz0tpY-00Xr3X; Fri, 18
 Dec 2026 11:51:19 +0100
Message-ID: <fde551e9-9ca2-49e6-babc-974a9c5a1f87@gmx.de>
Date: Fri, 18 Dec 2026 12:51:18 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
 <20261216132823.2581281-6-angelo.compagnucci@gmail.com>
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
In-Reply-To: <20261216132823.2581281-6-angelo.compagnucci@gmail.com>
X-Provags-ID: V03:K1:to/gfmnFgr3FVZ/NNnHKSBGBoEbuhnxkPwCyu4J44Y6LrB54UTP
 ng/e11h1ZjJxD7MzBmSfG3lsU1v5US7KlI9DyaedY+/mqpPR1TTPWJKNLdJREidZi7Ddkgn
 M3TG1Lh8BYPo70dOx7V2CvhkALbaJuzcYr5DAgRyaN6U4V7BA6HTal5fzA4kseuhFA5Zb8Z
 yuOFh1wgqgDLj4Cao109Q==
UI-OutboundReport: notjunk:1;M01:P0:lOwzgkrYpqU=;U0NGJ8IF9AN/Q2FKtkBJpsv8Dbs
 RZkSBrw5HD/abIaBhAC+2lT83axaAqr//+aZta9IF0+W3njNnIoddL0veHs8o4CORq+h9koCB
 /bT2x8QRundb2TWuuJLEUxRpyu7/kFhniPha/NF/puPAVMsrTG0IP/Bipz1BFmvl4clvceTgS
 iOeFjXREfE8V+Wyqp982qAD6TYfvMhSRrEk4nOUbE2skFA9HdmYTtAm3uWIvGQ2NKAcXUegch
 vqzpwCeuG6ydekPg56ESgTLGBj5tvCljVpoQ79kxtyLqSq7bzbA/n062x+v7q7Lz3J1rhURc8
 4YMtEh1SY5tSQS/6C/9ydFXlZZArmrIG8mlo88px/TPA//ep/LJsgmUJuzOHf9Lc1/XkJwQTv
 nu2HOxId3djcOMIxQ//F3xsu3C2JihWLhxmO1XGKNtZg2cabG03mX1FWtXlsQGpNxZEt3VZYl
 c4ZNTWQ6sZiYrgjJb2nmsSjC+fJPRJKKtCYzNbQg3NnHayV+sp8HwSyAW7uvVRB8wLUEV5Sg8
 U4U+YX+FCKZX4Z5WbGBbE+4ZFfW7uKBp1dd63wcF+QVa9x8//rr42L6TY9nGlq8vVCxQcDIen
 dWIJ2+8Kyxvr3+Xl1QZE3Ii8ut2nqYjwVa+lnBFfexpFU7gFsYmOAdDi2MTWZVwscj1OdFTgp
 xHIi3HUmnPwpF6nKGgwMjhk9ASuYq7S3IM2Z0z/o0JkKtHuG5AG+JUffaYmOJMfpNzm847j+0
 vcwcJ9kAcHSWDEiO47jjOzLIxAahUID9MTVXRKSue3HCThbiVVWhs3jJYFWK+o4vPqXhmx8Zz
 oMK/3UITUHLfku51vdYCeG/uZIvtQKdF/SEiLWA6J7FgQIRi0Euc4kvxMNuPrYLdrm7MekQTg
 qO1io+yE8SUMAFkTgYvI2nK8Ok0XkaZ7DL1xjjaI6ubhO7+9dejqjMiTenMYpVFK0amcNq7lK
 34U3MD+ePi0IgdkT5A5RW+bexu60yvTNdg0y6RJiQb3IixKoYpOC2WYAcund0KJsCplbD6GZc
 V9Us3Nd17ab143XPcy6TXbrs7QRqTl1tNev9AUatH6UzOm7gfYDwxcJ3B+TCMcfPmyCC/e2dn
 ZbfSPjknYnaawoSx/y0lGg3cp+xOwV7uGR7wqAIYgqy2PPEci+gXWLsID4eSnGk5TeEskeAo2
 iqtoO6D77Wh4U45yb62deCmmW7e+27w8mxKLoIcjcnNt4AvKPTmzHEDFdcNGZGTB7KAdGLDhe
 JLpQEA7f747OpSCEBqZ1V5PgYW5KBZQjZq8I4wTZbXMniT6pbaJNE+QSum8XYhv2ezw7PSEr0
 w8ilgzFkJyDzbqFDLjmfrate6fiNw0vAHINtF0IIcIzCvPv1faMFS/MzDqZXL+lHvStjAdx3x
 KzVW4BwcLIqPyRsBkYPjKuuokFUtxfZJ8w34afIaBeyBzJkcimSLSIvSfuxKHC61HWAtIpgdC
 E3c60+FKQ6QlAsSO5m6XRDu0hWU9fNJ86owiBQZy4LkxR9xobk+nPFyOkAkOo0NGrgyicBgax
 ScpD5d51wzM/Y4YSxv/7Nr1s9d2u0IpPAdRx32BovGd/ehygmu7MsFQ7DAtRRrHJY1fUMlZkE
 e9YchZ0TMQGUmCg/3gMsdhNpzbvUj1ubEnI5NfvmHn6LIUEU9LL8KFNiFs37FsSIdRnjV3irG
 kC9Ml/3ndPKID6cnEG+U62gnpqVJJBdCssADpehBfuBNl35OB0kE0FfE+qIXNt7Zg5agys7mM
 uWk9B/77+r8d7R1tKi6FIhnXUIRoDbjt+2a4GweASwb7OxOFRXi2KZq59jjtvqkGV3aBeA1aU
 bb3Psf8mC0AyS3y/jYS64qNSGiebNW38IkIDIBRiuZDUFR0XexCd8w6BGgnXEdGNMHyavZ4Rm
 yOt+Ujc98oyv82b/vu4W2WAawcluLHRXmeS86ClAolwqCg6PgmuMcF8++a+9Gw4EWf8v5thT5
 PGkKYbBasFhG8PUD3So9nLuZhh9AQNpRUOwZn2oBIpepYZN6nryd4YskcewFcMBLpWv/7Wqfr
 nbnxTZZl1Ev6kpeIYq3INvivRf/kAOdEvGTxiG8l8i8kwKC7unflZiSXqSalTvmQmavg5u+DX
 0/OyRYYEzpPqPLulE+lo3JCA15vIUywkqUAhsagkvk/NusG2CTCQQtebihAW3nFwiQGsuxf70
 2b+hRB8dYJyGMlK1b572ZmrsbqBFUKGx8AYsQ2SXV8xH6FC+ptopvUyOZnMvRirePxc0r8eor
 yZobi9ysCJaiF9ITepTLDFl13+ypmAYanu6P4oynIIYhmf2VAmN9wJeNvhJvKBsuWCdxNrAJb
 2EAsq+vRBfd9/2WYqDCFei5GduTwm/GszF4ryqcJxYbbRd9AZNryqGHQc91jM121Rpc8uAp0X
 /iOM5tGJbXldKSK/w8yfRkdgRXnUyWlct/FZhyTuLZeYlfhaxmRmiRaxxJuL88tqHd6CfPlLq
 Bgx/sPK+CHS5MVTVqSEDZbfi+aEwrwHe7OKMvl4io5xTIfcpS5m62L2CbLLW1XGcEiuXQK8+K
 ZURoWYNCUvPFc4DO5elD/CpHRmlerK+LrLlBLLOOOF+MdsPTZ58W+mwMtl09Au4zXDWyoKy4T
 RGa/zB5qC1kVirtVMIfMIBgsOzS4efKzjzCDjaeIrObiqANBPBdaa6gMGmzdjv/SgYij3a+N+
 WhFXQxrwyKzZPG7Y+JekJNU/ntFwZcu5G/ipmhJgYgfX19Deo5LyF0vd+Vw9o7hYxgtJjtzml
 NgT+exILV+jxXu22nvWSezdE15dQwGihXVuLsByTlMuWkEOPL2o9TUCPM5b63ypDBCpv0GU6Y
 sxBB5cAPYZ2i+ZDB40DAwbVn4XoxLKOQ+lf4i491SqcC97RNm5JQYI6FyP7jbPTMovI4JQ/Rx
 RFyjK/XeQ6srnrHJO7ZGTaQkXSiGXai4ESR+nv2P+Ecv1KWaeW+1p4gnsQ1XXLFVlQIUBGy7m
 Tl+hJEEes3UpDKaKz5xbxCgbmh68Dp9LSD6XDpg+Awc40/wlgwbbvCaYo2UTnXv7EYA3KoUP1
 6d5CrJSQSED841lcLVdIkx3I0xjG2qxoG4oNUp0dkoD0eNL3gPKMRt3PpbqCtHu5U4RaO0aOO
 so67UVT3wlXqXwfzAU6OY3mki1E1fUU32tC9HQD1Rcr+t2NDmkOgHqwhHdYVFo0fiR8gpW4CO
 TYjpkmees88R6OZUSXHeI0Buw+o0XmYp9H9mY9KcQW3K55c0WxBFlGJURRoYe2JlyiJzPhwmr
 405hl4yOSBEVOOvaBBfH0hvhZ1px+mbeAfVtWSwB5nOjlngQ13pJphClQRrqWDldrSdvvVbtF
 XuEFfpJEumq5Sv3L7eD1mUhB0iKAGFrqL1S+N2ikP3HsCCXD3ZNE0+O698TI2WzAA/rphfiJC
 /Y/n0oMbWwixgwdQfApD+F7L7QspEZygSjpZPJABKRRxY7ZFAm9G8AgsxUxW1YAFZZOCjNevQ
 hcartUQKQKoJLyfpEuU0IlREIf1hRnrY1fhq2xt1Yu6zKj8mpPl07+DMcwagLSw6YA1YuPjK1
 2p7VcGiAkl3OrAQ165bvly9a1prS4FGEloiz/DM+sinmf6S5OZtaiWrPmTwbTpzGZqVKW2VQf
 ucRARF+EswClVaQBr+FsVLmrtWz9z/QnKnDHuqMxDL0+NgFvNlYsY/iLRhQqBZBfBh0D+c5EE
 K2h2gHvDgFHvLveUaIkQZGpmHFsFhoXQA1LwItRwJnwssORDdNv8ufSeJ0kmnrGL8GTz4v7i0
 sTwJSEPr0Zik7gLSey7USUkQrv7kFRzKI67iix9WGo/q3nzELmAoCoAAbOQ5oslny8vUYlj7g
 iAWGVeoWZU4TO6dpdvo8BeRmFvjLh82Bd7rsTaqinT+GfSw6kUk3S0W+dZVaQPkz2o9YEKmKz
 ZdOFMouJUZBmE9JQ7iU+5N8mJJI4YPkmQQKm229DuDEsRWszkE8WQtue4s04pAreu+e9DDkdG
 qru4yqalJizEBSopKMzEndWYASB76ONwUBLSauf1ccyPZwid/zZHItkyv2TbmwkCFNAmMMOwR
 KtaF5DkFjidD7zJ8R6xYclKrGGq5BEd9MqTjcVUNtq9PW0dXjQvLL3GOQoYOFORZRDYf7mpTO
 7xh5wPDdgP9BY8T0wRzgzcyaSiOqsdiaL1xd3/gmnj9CzXrkAozB/grhBHiAfWkteHCH7mOXg
 8rOvRAI3CG0fJYwA4Q2TbuFMdZTanVJEkFkyY7dcCTG/GAv3m3SPcHhKkONUErEIyD76oy8KE
 lRqIs18U4j1XusefUYBRU9NkAiko3B1nB+c6WWBcS0DLo4PUPSPQX/OSsPYSyQ7rYhkoCqye7
 /E7ljUYZ7+0F44ZKYrG5we6lON1Owd8hYDlFWxNZkgiVmaSQL1TAd2wWGbY4EZpNAs0alwzmI
 i5EK5HcrBjD5aNGdaGrUDTE/d9+SVgNyFAfSXdTpuzFi7wLl/0MYbLL+P2YxJ/qJ+D5n5x3Z/
 RXo7pI9RKk7Z6FV3RAUJxFBjdXikc6Jpd6cnGo0gC0+/e96aaIp8KtwedMR4l/x7T4fglPWQY
 feKBgEeD6zWN3yF3FBEbOy8daOq7V0ZVbdxytllqmagf4QwJL9tYt95igb2rjqISKpQe0wOEp
 cuvNaQ/sOgGx8aaO5uyl+zTdGGuOA0LDDObhBbSBe77oAp1cP5MQW55GQqTikPNgQHetdnBcB
 0H5WJUPbFNPcAeXltDUit+SKTAel8rYSrubL5AH1+Hfhjhtq9pc2KCeK2ptbIyEB+cy3Fk3Kb
 abu66Y8RFg86GMLL1e58otHKqBMarfV+mvKJADhsanyFlr/b1hTPahso+QdQtYfRYh17fLa4d
 bQprB68Kpp7Z5MaNj/82f+jhWUZHTh3eX630mp2EersHjfdRiRHGFN0yhU55ofJ1Jj3yOTh12
 x2blZZS+L9KypDBfc87xJDcLaZ9MZlA3ioIQlB0quxZPO/QgCsqc5jKvwFufwlYB9jnV/Ibrz
 bXYO5sA6KGt3Y9c9KXGvBdW26hAJfk/+uY7B9F6T1ztMngsiwOWye0PPfcKpw43KV86ZxI4rN
 5fcNIDfBgOW1A4i/jxubYojAVLXpa56QrDk4rIHztj36jks3mDZ9JIJzMg1GZijJuxNpW6NEU
 ygtnFKj+JeAbPSZMf/jMON65qE2mKW3cWPS5NOhgdLnVc1vyX3/whINGXmXceG5UeLVenkfLJ
 wuZfzb/7DKbDT8tPJmqra5MuIkpqnVVj0e/f2WZ4hsuLpmRxcAEgS4A3c7GHG70zMO0ckMasy
 JSjIRAIg3gM+HMyzz0s01Uy5qlvk24Su6x/WB6DTXZbgLv8YPYPcYiQEr8RHaXnFgSxUhUpDc
 +aFUxHuJ2/5nPl7xAY0196CBlGgs6zAZ/OdA4+xhn62GfDiX89lw7uSJ8ec2OysAcPSfSkm8o
 8iYAeY3mBXCqS3LT9K0fPfkj5qUNpjU/me7F/7zTHq+NEMswmkhUkVAablIm/mpSkzEEJGDr+
 iL6V2WMDkCWRQ7eRdTZRLgXtlb2S7ptbnuDUyjX0es8hKc2qXwYzlJOOZU/JGICtW6IPv3BR/
 Ih5DkKjhiXvOxnXOwl67PavP2pufdj8DwzvlJaYJtkrE5i1DN+wk2FBH7XkYRc9323+a6Ggb6
 IiFckJSmBxG4jn/1WXBjKZ0N2vYQNAt/hNbXmX901d9f4mh8GDKBPQHIBUYknGKlLjGVqxPYy
 XX4VoK37iE0EAEV2qhvshLQAq0kQeG3H/42/85lA8zMjdOHmtR7z+U0npl3GYYTZJEYufiOSI
 LvnydXt78rNNgGjzJESTih+tRnn555jI+GvAVDkawgBLB8cLmBoB9TsRNEkB6SjcKg+OB9NNf
 1imPvmch5OHTCmm41lVOHp+2x71HjoaMlA83kvQ92TiCfyikRr4vdd+KjsrA8kRIKCtV/uNjv
 QNYmzavKGrZL4jpo88Cs4Hal4om2R4Hk5WCPfLrhCIGLbmu2N4cP8TiHRsOOBqHVaAgXp5bpm
 OPQWxs2xrL/Cx/X7SBI3Az64z16W5xxKsomMym4ufSc67uMpHJ2sa5X9c8JIh89phRFZq4Yrl
 glHE/75Tsvl/5VtDdoDdYK9yZmLlBFlMZUn+yyTblywGmWevKGqgbTeagmx0fI3DMyovwHktn
 7wuipKh12La/W7mrTpP26ioGQaPdtHW/oDjVchNj7N/rLg8L6V+kjBwlQ2QX7wWdHTSQ23kLW
 SCy2V00YGmuaCTAFmAKrQz3sSvnqQBslzzBNKlJO+hIQovkJf+neJn5aLp2LjQHDVvKc9nBTD
 Oo3aH95u+bY40DyCYthj6NRHvDdJOwuQVlrgNwaa9BNQpGWRVe1uisuWwAuYeB3RFNsroEDWq
 QMKSV22VcHEbOsbf/RfT8h5F25T7ikzdU418nVcJrOTyt83WNy+tiCCuWVmsgausTHHc+9Gj5
 jOZifRmoXm65dTB+vCYQFm1ZSti+WwSa95iSpHL9Xgt47D0dLx9MSgrWR9cV75Ia7vItxtJOe
 MtSCpl/izm6xN023KR6zgTEePESAQgmvjWFF2DLTLr256FkFyNaXOrnC4NSr0ufGkEbNgFXhV
 Jzibl6PRC+Bn/zm6NTIBzplZN8GuOdtnTDJZ3W2QBeNFwnwtwAWxhqYb3c7knhgaLXHSh0z+F
 xM5jUvHRDuiVRjJV7/3WjKokRggHEFtCA5RQearRZk8rRHTaVN2YCavIoLxA3e69cVjNqRgJt
 keZ52/utCompNgNRJNTDGQFo3JbGpfUH6cEM7OtNePRfCxrT30Ks5mriy8Ob0S+xvJz2bNzLp
 7/hLmCbqLWuw5wfZ7F1TUrQu/wto1WuY4vc/SJ5jUNIkAgUuixEm3U7QBLzedXzI8MFw5jOQu
 065REqxiNjBRYUhy0IyoFzasJF61ev3DL7r6if4YmpMupP25uOl6Lz7rAwn7EkpzotzPnof3g
 OYk3yctgugGO8HhClT/xhJkGfgB/7pR/VDiO9CY5Evw3iQWHpJNsrKcgIhucuK+ipYK4KiEj+
 /nrlWfen6AekEF9d/jQS/rgMGUilBDP9a+s+QZq1ZrlaG/2JIofv97rxZg2CCWv/GFDgbKpoS
 /FbGuM/y51niLrh3McuD8K+/1B5suqxjEERRgSGQUpC79tQAyZEugPhJotr1dc6UaydzdVraN
 WGwdqW5z3ec54VeMSORpk3Pn852SswsgtBSCIWmutp6p/94Ve5R1g5HceBQ5iUof4ZOeIX3WH
 dCUuupGLX7X4h0U/joTSKruHl6jMspkAQ4sUUHIbiEtcoM6Svp39BglKTwfq/Emj5Hh0/FmJu
 Ow16YS6U43HBtp/6dSS6PjI/F0rlc3qSF6qLFDZd9q9ggC1Fl3hke6ntMR24rIJEjf2vBzPL8
 wCC7FH4w5fwJ+Nxs9biKHzw2ji7VnbEcfpCBqSAO0vez9tLYXJei/vrNnk=
Subject: Re: [Buildroot] [PATCH v2 6/6] package/cryptsetup: enable dm-crypt
 in the kernel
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
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Etienne Carriere <etienne.carriere@foss.st.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 16.12.26 um 15:28 schrieb Angelo Compagnucci:
> cryptsetup sets up dm-crypt devices, so it needs dm-crypt in the
> kernel. Enable it, like lvm2 does for device-mapper.

CONFIG_BLK_DEV_DM is definitely needed, CONFIG_DM_CRYPT depends. Not 
everyone selecting package/cryptsetup will use dm-crypt, it also 
provides veritysetup and integritysetup, and we don't know which will be 
used. For someone who uses only dm-verity CONFIG_DM_CRYPT would be 
unnecessary and they'd still need to select CONFIG_DM_VERITY manually. 
Same for dm-integrity and CONFIG_DM_INTEGRITY. And in any case people 
will still need to select the right crypto/hash algorithms for their setup.

Lots of words to say: I don't think we should force any of the 
CONFIG_DM_* options.

Best regards,
Fiona

> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - new patch, split from "package/cryptsetup: enable the kernel options
>    it needs": enable dm-crypt only, not AF_ALG [Baruch Siach]
> 
>   package/cryptsetup/cryptsetup.mk | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
> index 23395aac40..8ecf9c862a 100644
> --- a/package/cryptsetup/cryptsetup.mk
> +++ b/package/cryptsetup/cryptsetup.mk
> @@ -62,6 +62,12 @@ ifeq ($(BR2_STATIC_LIBS),y)
>   CRYPTSETUP_CONF_OPTS += --disable-external-tokens
>   endif
>   
> +define CRYPTSETUP_LINUX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_MD)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_BLK_DEV_DM)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_DM_CRYPT)
> +endef
> +
>   HOST_CRYPTSETUP_DEPENDENCIES = \
>   	host-pkgconf \
>   	host-lvm2 \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
