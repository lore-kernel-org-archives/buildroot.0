Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4CD606A6A8
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UpDR0LeI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94A4D80E27;
	Wed,  9 Dec 2026 10:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BQPsDAR9lnNN; Wed,  9 Dec 2026 10:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C521080E1F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810755;
	b=D1OfpGSqBNOg2BP4zIZ6f8fs/heV4oukU+aeXQaAjeDHkw3MNg1QhcKHa2SDwyBWmU/z
	 ITzrhpwStEFXSnENfBEzGpMFe7boHYbMHZTjuOHI11k/TYVhC4/LABxQI98i6S+snmP4+
	 z6vMI2+75eyZluAW6mlBt1oU09up3S7sANagagrBgCZIF60bsEVyz3FNvmQ5f7UVuVnOF
	 ef9mdgqnFLodePpzEQABMcQfZRAiiFR2oEU97HWDtyF/NolVNO3+kP3o/SgmoukAjltET
	 271FZ2mUnSGEdM2cRuknOMdX9ParQXnpWe32fzpe+oyM8/+rn6FjMQdTcEc+H+9+bDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=EilmB7hD3ac2F4nSkZg36ihYAgt2T0eU6s3LEz1mDWg=;
	b=KXCSIhLHDmwNI8Q0cOoP5pSK9wyVU1SLxgmULlOEg78z97gU5vPiIQmSqVRyrkMPZYpb
	 kc5ObH1m1s+lVopmtnXC7IjYXxXsdVpfqPZqaTJ8gFlyRAkjF0ZTd4AVfcZTl6k/ORaDj
	 dYSISTQw2EbSlDFX1IRKPMnYbu+A2AJ3fp6G+Zi3/AeH3Bpg4wGNNIO+ctxWqkP4R5QC8
	 3P1IMsCo+ymrh+F6rsO7K7AWWHmbK9HL0CFDdIP64cvuVpXqYIKPSBDtypX33s2Ym+CS2
	 vH/S7cDsciY1dbQL4K8wpnnrYuBJZMXWs2Z81Q6XXjpFsk8/pl6hdYa2bJam4/zNs6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796810755;
	bh=EilmB7hD3ac2F4nSkZg36ihYAgt2T0eU6s3LEz1mDWg=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=UpDR0LeIvOGYhgQqDVfFIBwuiJQP2LPeosjyDCWAUAmqnu5SO2JAYN5rikHcpQBCi
	 SPUi8NPMTWMOWslUV10g/vVYWM75RBkzod62SCIrs5LhlrCGA9MOyI2+2q+Xm71Eho
	 Sz1bTciO2Y8mkAo4VHpb3WpZS9BGm8DtajP3iYvDMC2ktITwaqNSrJV/Gx4qlguOVJ
	 APfKL8tE8X+MDPTLdpYsafdhr3k19grDexDvGkm1RMdcPYK9v0VwTmPB7ymWVnp7Z0
	 F8iUo23Ri6cnof9sQwbilOdcPiDQ5FCxO3CpEwC9/tDSjJtZs0AG7V7kq6/OZst0Me
	 1JYOLdToo6Q9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C521080E1F;
	Wed,  9 Dec 2026 10:05:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6401F4DD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:05:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55D8B400EA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3iRJnN9THswW for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:05:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 63ABB40076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 63ABB40076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:05:50 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796810747; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:neuKyc9lfhXaiZ6UTkh40f2rQWdh
 hpoBnvg5grfyMzfYfgHdFDVYh4Y6DXldamGRseQdjkUn9llNTFVQEhvjpPfbHv21Oz8d+vCaMW6
 x8/kQ7Q9WNzNFvO0Yi2QWz5ZIllr2KDhswq1ty4GDp57rgh7n+UsXWBft97AjZ8NMt1TQbN5axt
 P68NbTZma4dG48VDiTtcx77fxFVpzGaqngjiBPfkSpNOXAV0reW8afdL0l8H8u7ijNd/FGMhyRy
 Pnj3pznL6vJrl2rttcAw6aVo5B4DCJufN2biS6vgIus601GgZQCJZwmH7ln93qN1cL65sV0OZrI
 pHiNmPkX3/ja8w==;
Message-Instance: m=1; h=sha256: Nu6XY5StKq1BBftkf/XBOh5fwGIvbeO/4ETtD95ixRY=:
 3xII2SpS+bI0LH9wUi7lfNnK3Y0I4zdv5Eo8lQCNr1c=, sha512:
 3lISlrAHZ3vvIvzGsUcmywYy/6wcJGuQKs1Uc0TIEQV0TB8/P1UOwxw33aSHRgbRwZcCTZwTt0RkKHaocid7EQ==:
 xQb39GUsUxrAiWB86+shwrG0G610wPMLmqi744CsdriaFVC6CY5qiFoFgkCfmr0oVwuLACze1BJ8ybqjKafRtA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mof9F-1yCU2F2LIP-00kcew; Wed, 09
 Dec 2026 11:05:46 +0100
Message-ID: <6cbf90a6-3bc5-4eaf-822d-8a4fa225809f@gmx.de>
Date: Wed, 9 Dec 2026 11:05:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261209064444.206118-1-bernd@kuhls.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261209064444.206118-1-bernd@kuhls.net>
X-Provags-ID: V03:K1:yzkpc3FaSXtfD9r/pUVyVJ3GVOXF5hxJ+JKMIRpKp9NQSwVuQ4l
 IIFiGXJNOL5qTugRGvzyB2v8d7ZvetWR7vJVW/POseMUk/xrmqlkeB790+rROtjN5tzeMJO
 rJta1uD638n7rOKRX/EKtL10xmlRsGE9Iok1ymluLHbyfYmocGkxPfFBfSYwgEV5O4U71Vy
 5d1+b03vEsxeaS0Y/U0Xw==
UI-OutboundReport: notjunk:1;M01:P0:mjI7I/Ck3aA=;c9H5JIYCGpmG0G8rtHLhdO+zoZy
 ItkVUWydD8VrPjLqnAGJWr+XaSHxa97KZhfyRuC9qARxQDXCM+U9gshGKmGfC4gCgt2X89XNW
 OK/HGpHmRKRwqSbcKDyQ7p9dPZyGCNEgjpZUse3XTMwMTcdjCvYNZzBLRTd1vi8bGmZj3mCr7
 9l6Hf7qw9XvWTB92Wjmh5h5paS6nyq5LCNaJ3YQVYUbqYQrALBMP99UM4Mi6a1cCGpJ51zUgl
 srroXhgOSC8XRBSP/6yDkAun7peTkZfWsBx2IsiSZU63OrAJhQ/L68ArdHNvsaIcRTuxl5EWB
 0iDTwZRlS2V4W9Ba5Io9OAJVsjphPEFdFGVQ8YegZ0X/pQh7j9iHdD+LIh+MK21eMUeJHuHy+
 CRW8mjq2IiBDcVenjrkZd6YjtpZxsZ0LkYMS6FaMkNnoteXIqJx6Dwmcj40ArOOlg+sWJDr86
 kgIttJgaO4If4YaixB1KVZ1uJARH43ILuLZ4xAzOqC44iAZl9jOEjaJB7SeDPZz3LLIOCXfx4
 gi0ilXTnGZCZuTy2p17owesLuqrfs5/mqgPrMDDzUm1zwAjvlxPqEvkQTsE290I7I2i2KE6d3
 te+qt9txqc52oxekdKB5CC3ymLqAQTr3ejkDztQf1sd7aHMJFKe2G/twDu40YSqG4odnh1TB4
 cGLwagEoXfs/pfin/8cwHoallDAN/Baw55qUSpzupAvYJaOdlP+XK1oNdyev2j+czbuysmQmP
 cK+XJytgoX9I8To1C0oPtiFx2u5JXKDMuP5JLCgG4uKjwEipYaK4nA+JEWZhBEC+jcwFaRTi0
 b7gVC/0nK0MgG4veGSmUYjRQK55MfiYgz35FWA0vHJLd7bJrVUvja3reX5joVGUrTCGb9Low4
 4I9u1kYg3CyWsqA0+mCrVMs79hfTgwiuzeXWtto20yJOoAe+WsBZKXwtLryQVIJq+5w28bZgr
 4S4uUZhAbpuO1sB1UiG4dQnCiL27pFbSJgos3B8/tX0eh4Z/b2KiBXzrK4zuEV73vA3BpO13M
 i9Au1yyA0nBrWLuRTXgLCX3V2rUJoiYaVhoBVEkOMB/FVT8Ej0AKuXHBdC82ucnjPtjoBLP3F
 BHiKzeYPfLfclniHJe0+Csx/cYjOG+5Ft8vck5Ew7KrbVjCYjgg0eXzFV4toNJNFRyQfSa3rb
 AiXs4CvhAMcQLpikGU0oGLXYfKiTs1Kspg1wVENmzWxe0b055qxPT2aePqXd3igDYqmn228Pp
 dZgqtei7gUkiJismvPOT832kLNPbiBVUu+nGHtD8ekac3nqoKsi4hyXroSoJlZSIjHQBlR3jk
 yS18drsD6hNIgN70YS98+GpsULlxrcJy2xmJiHBuQ7Ew4gt1MJX67GkohLgym8rOPKCOPCdpZ
 4u52gereP4vNHIhqF10frUiSmtCzh2i+1dIgzdXEIUbDJFv7cB1jXgn3Lceaw1oCRVKFDD+vH
 t2BpUO6STqv3+VLEyhPBjPGdI6VocDJMk4pK6Q6p53ZB4sVsKKcboKSgz9i3UqpN+ydJhT2No
 IKLKGgKcfSDSfXKTrAGAfYn8QEoYrk+Q+hIRNQAbGKusCkFci8thAsNPk4IDfVtaD1MIByZiS
 7A8LVH7RRbsBmCDpqsIkkBuZrZ9NpH9BFdXEqCoCCsxZ2KjuQghNsbPLhF4kJmZiTmbqDwYQ6
 TUmJnC0Q6f5t7TZzh9BgkUFgd1B5l4qeH9Jr1dFXKkl1rVo6WdUeOE76Q2RDWoik0bDgoj5H6
 IZToaXL9tj1f4sRGAzsFZak/SHjTlKNnrklmvHz9RaxM2RnqaD8Fb6TzvT/hZrpN3Cmlry03N
 qEdmAMJzrNCMFNl1oSAdaCTNSCw3ovPHPv3tFfWXz12Yzskg3cNjbH+RhYzCkMhpkj8Grt7LH
 XtfZuOVheq1c47J+lEBrqjkJbSW7/hM3xapPRmPCjGuHZN8rvThNQorQY3TunaC9DwbzcXGoO
 LwzH6wygKhocPpWcgQugBrD+Vc8E3D9TxnSxJV5vFZlOWQEysonJI5nN5+uRJpBSYzMqZVtN8
 Faxq2z0W6d5y7cR6HEtgpQoEzj31gjWIjs/PF6Mk6CivxmrOOm4HKjxNeXS1bWShZsUftN6Q/
 nsvWN+qIuLX2/MqW+YWB6RfTwCDEak5b3uqyS7gmgrG0yEY0JmiwysB+Z1Vzky7XvumaK1fG0
 dNHdjWml6dldQUhNuKnb8xEo2lSZJBfZYvy54wMhl3D+nf9neNvwuwdCJzZiavlN960R3luQe
 ynsd1hmoRETdq90IA0hgOAgiAg8P1haOnSm2Xc8SjGCW/4/GwSoFyDuyHH5CM4K08SHrdwZGF
 OhlgZS2bBgibSLte/a7t92xoBhzZaWY/YxqU1VyeLQBSidYwACh1tp7JjLER90r9YKwP31Y0q
 JkyPo5hjQmW+6AcMsaSsESBlcUkSCVL2rZL/USq4VZPNCuK3ySPVF15BINq42cY5RyWi/yi6T
 qBqevh9YesJFAUVYNasTi5t0gs4aUf4iBC6hll7JQk5wHuZFklcQOqD8jMf/Vv45j7Gngv1vM
 1Ju9MoyLR33+77eP3R2+Gz5TVn2DDKWsgisLM5Sp+4G+FOgXht93pYbxCMzYQxb5Exi745KN/
 OKpOxkCc3Gd7Msg12z1MoR9EVnmmqOZ87VllprPzdQjiSG30wcbptnWHRxM6TV1dvXQLJQ4Bg
 ybwO1DJXqvAL0yYRHUDIdkF/adVNzxREtuV2UQF5Yw/GyqtA/gwpJCDon6zgtVg0gI4IP+Gsz
 5IyAEi8HSVf+qLUZOv7ghdXr+JV5z4mOvKkYrG/mOKvBsmo/zSowl+DowaI3s1n5nDC69776j
 ns9/hsflKtRC/4gvXyXpTEBnVRmliezxutx31xktD6FaePXp5Ex8go3QxH5KGfNiwxhe+1FRK
 yvHb8eLUD9TixRBTHuaRypLfn6RCB+R5kod4oOG09sxB8JfiACazDS/a0sFBnUXRpcKqW0Bja
 46hqxYbiKX3RUYSk6z8d5Nl2aWEuDifve9xX3y5G/ekVGPx/xsNm5CYGXpDftgNMXtGoJbntC
 BYtjuq9ubwC1GjneHn8+zIkS1Rr9CzoZZzDxls0s+plZlosofIt7rPn2iGbNjRHSVc1lOkphu
 8n4DxSVuF2aI1ju29QPbCPJ76x2s/V/2PuzH7AOZ+wETOo8d0iG8Q15lsQ+UA2QPxZbiqjjsz
 gqoOM9jL6vhDK17XYcEVR/9ZaBGc4XmuCmmNqWNOY+My30ITa7MQ8kSupbbIH4D3d/SjhzCi9
 STKcWwEJ4utzvxgmLwLq72naF5pIdxz+QO1NodtPCY5ZEJeKCNjXvgVUbJkLv0M8EyK+WWEaP
 G2vqrzZeWiZBVdBd+Wcwt9J4GI82BciiUnR0ZU/4tFcImTyBDnX37Q1lkNZLjCjmkWzSumTwK
 qEt/bod0vf5nlv4Eg9+fUPwJJfpaZvwcvsFCA9WS90vNs/3PwC4UmlnZ+mVxyP0/xyqc4A0mc
 XuxdAXo4acAUM4mNq2JqqbIaDzUDjaEARbP7fqZMmBBnIpdNyugJANq49pBN0CmtxI2uQ++V+
 +Zx/Ps1nRCtYbeKMo4rFk4gm3IvyK6FJMRe00r47fW6VCFiPlOKKojGdHEgWwZWbG/5JTLhoj
 UDapyfEnD3Ib4rrjxqPzBgyJe2Nywt+zb9VK+6hkigyhzI5xZ5+L3gsKDYE/GAHSLaPaBitWk
 1hDLdl4JuVYLAjRIIww7Jhot4dkHzE8q9vrNICZTBWMdilapEkc8H3LFC4/6wLX4Gd2/urDyc
 YkkMcBpqb7Jaf8ee3EVsnhO9JZD39o8dHS7XIK54wFs6clqSJmpHUrhr973lwP75cgLedK+Xb
 ulieHptlxRJg2xKxdcpNZ984cAcBh54xdQv5uiBXn8Jb9TY/JYtbPBXmgJbJVgnntJKgt32G0
 CTJZ/XaRPBE8PKqmH+WccXyZf2SWyTNfzMOD1OSiulJmSdnla5xsi9WuLU/YJlHEGB1L4WvRx
 O7XiwAyUSe8mu7mjHeLWL9ZRXuS2j9PqDkva0efu45Ai3ie33FtEk+MgIznYrDsXywaqOsprz
 UmAn5OEr6/U5cOJeZcFecA/MnJER33anEvDklcwUJSBSkUQ7xAupqOKOa8GpuYNcco5FSdZ/i
 jXckhO10sOSIpYwonA0D1CC5Jq99ugr1PxFY6OQZq36OqdTKN3D13usHiBc/HsUFRciyUEBTk
 x7UKdM9Hx7FlFYhph1xKAA9fFlPv3NmG329M6k28pS5ZQNTmdTg4qMiT7XYCV8dg8+dpUJGA5
 AS9phHAUuFzN4cTEtrB6ckmj38WdFfFLLIx2iXdAkA6CfkG59t0AcyTAYp/R4g+t9z96mdwKf
 XHK1jzQz4L0IR0i37d2cXDGP0hl17Yp4rqGJG/G014GAZIALORKsYw2oAHIXGjHQMUzMjAom1
 CpXvT8Hot3C0XPlyIfaXUmsAlsfe7t+tRnKMMqjbugfoDwJamnPrmfva8h7L3uJFxC+Ay7BpO
 pw8z1qcLDznWiKkHy/pd84w9fKygFaBXHyrC6DjcnsdMYRrb7KbMHQ5OG0ut8f8dovDhb61Pt
 4P2RekFcRQtbAMbcGiByDvJ/e7Me1MttYA+kZXlLhwnyJR6/aLtHK47AcFue6b00gnW44Sh7W
 Ysn9qYx6rvjFWpAjQ0xRqrpkKKzn8P+r/P9x/NnCFMtMXE6ukZxWa/2NuCIur/cEd+DHHlm/j
 fyGdSv5fm/ivlh+41nViZJWEDN60zCVrdQtKVmEQ8jtw+dY8OCPpAU15U/oYrPo4oQfw5P39Z
 QrpJfbSfyn/IEavzb2vYesPrPxCL0uA4ogJMQjyzcQmlEir8t9tEYDstMZtcu2bs1KazpkmCg
 s8QFnyNfdJI0MlMxre1TIVx5TbI4EE6Z/Hj5k5qLE58Jbb9oiANVaj/4uzY/em4+jzatwEaaP
 84BlIEEn7duwtLAheoZq5RSqJwUcVWCbimnf0Z97fQgZDUPXCbnxCgkHHEx0kM9irymK/irUu
 k8MmZHkyXgdNVV8P0PzNkprWJs5Lj56gA1xIRN9H7izuh+yIOYHL/VqMOIDD+LYlf/r0SSNVa
 ZbKSwW67tfj4X8YaEKjEa88327AIsP3fxWkAz+ph5ZJghk9Ge/tZIk5eVnsfoZcbsxGunDJ1I
 cIroM4vDwCWTbg7Cabjbeokk9GT2HMfHM9b0KpY5XWcatzzmAeJCeVhdS/WgcQK8QDSpMlakX
 NEjSdhC8OB8Ump6QCwL6drGODZBHwU9DTZq6NGXK6oEtuzswj/GxoOLMGosEuMKmSPn/d5DJt
 etakzg/jRZ+/mxb5t9I4vefcYwaE9TelcGvfAVDysXlE+d2d2eSEZ71PD2y3sm3aIY5vYhsnD
 tVZafOcLNarBtfjkd0sSGMrMVf3AxDqG/y0bbKFzLHWT5STkWGgDuiK+Q2Gr093esFd2Btmcj
 yxJ3oMiirBEvtgJc/FwCr2xqm5s0Ea0ALVKis2nCpAY9WrkmrEN1Cp+dFpXJYR2iTYCHMKh6b
 0vggj02D5gsqtQHqNQrRuNP3qLZCoJhwiqM8neStq2VWhC/L/AXzE1vZ7DdSUUnWDP/3htYPR
 vFW12HCrg1tI1yL4j72/vRXkCzsnItbll5fJ5hR1h53Br+xmlA6V/MAgeTy7CptLdb6nV6CQQ
 5L4g7sUVycXNJLR3Jd4u2hjvwy6MBC/4U9FNOduUi50ceYGY0akXph9yWTnSwLiXCLeVxr5aC
 QpXsU52rQVGwg1b5eIXk/b6mnR0V+vN6ASAfECmQbI0wgNVdIlZlIuHzMvUpdrmDZ1gXvNmJ4
 5/Su+z0hfYb1gnKVPDQ/CVxeoVypwcHqbQD+8bmsoEPNYttgQTqCJbreGYP53I18tCWOSJ7Y8
 hkI0KVR9asxDisHLf0N2Q0FLAp23S3WzEURoKNfB7RU7KhKpyR8GcTV2oN3y5cX8Evfldi0Fj
 QA/q5tO15JdU8iZHZ54w90TxtrmGaXVYthFaYqvBIhWJ8vbCXa9ZRyg75a+pqUYaN9AbdfcX5
 DajmJmoPd4a8MSj6QWhBDu4dtlMMHcqyo8aqvgxXlIftp+RMw79vTGcTj+2ylgy35CYVmZaQ8
 BNk1d2C8CmdRu3x2BJewAsbeMhC435veRfp8OBIRTxR5bt8M25oTPlIR/kxzYK0peutsukBgH
 NNh5cVz+bAvXjSquRV4hRzhwG8fodxQQgx5kluBkm0MFN+YVmdA2xypQeOWNskAtTpvLjPgeu
 JIKJiqjVYixtNXedGjJcEc75MY/y8UXqPuw2eWrXAiyjlKGSbDtsQefelrltD5swk4bo8f8bf
 wxEFtpTAbNYD7DsmaXEVzkQt+RJO4iulfrpB02+3/yingJ6oXJ1jEtfIi/IOCxYMd66z3EUd0
 j0AU/UfdmLRxpTckelgG/slt2x86WjOxczeCwRJQU/PyY/S7AqIBZE/V+Ipc9zw1myDHe49xL
 3WJNEe4WzZcfdLCTyyVc9YFvGhbPBKjWOV+sSxSjKXIuWxEgQOcArmaiL/fq0bOs6aJ2u8Xmk
 YkHeiOcAmihP7nuuFXHF1fRmuHMTgagi4nM7b2+lHgz79wF5SPj2GIu5D8P5Pqcbu6U44brgH
 QzGIcUWo2Iz/WJ7dwgSRlMNmaU+o+zw5FWPgf92FH3oGGVdoKUg3oRHHMHLZn/P+wg1/65g0y
 xmdc9us5d+28l1FV0U1ZkUZ3dYrx662UEdVVm3E/4jHqmi2gL7azEEfhy8iJQkVP96VG0K32j
 UWiXJEpttr0TzEhxUJQ5wlKLlqLGYzxc2YbXHDM4JjUhLxIbF8D5wGEk1j/+eqSYeL95D2Lk1
 zg7UH6npgROjUE/aVgOnTd/eT37KULZk9NxZyboozVLXOauAneJf28tl2QJup4PRVKvJVL7J5
 jV2qvsZBg+w1NrOS1wb2FmLkyZ77Cb9CR1YygmLvvbvOoRGLWHHY2lfxPPXpzr2ZDp4xJMb0N
 HGrxwY38iPDcVMjt9JfK5j2Er8vmpNSp52QJSuOWSfQzma5PA1jQQ0T0w9ga1QdhI61j8aaGV
 sFxZgWqRvrD+0V5l0yMDXH0JQdwcQyjnsccP/ggg7YU3kKsfwxS77sOmX5ZnGah7t9eLEN6UF
 KLS9KmqUQE2dBRbW0zU7GakXqTQYGr6pi0jrUyA1CnfJY2bLIc2EypsZdJ7nTdMWktNkwyVmi
 u+Mm0JgTIoWxe/RvQYCXzxQjsQRlZydePMB/Jy8YOrUrkornpk/ZSVpITzCeRdF66qKYLJExG
 ssVH+ve9E1ExnATbPrm4YUIu4DJ2V8NOrYMUR3R6DHvgfluldGlHSo5Bj2TuKQSws/aBLlXgD
 KlZdPz5yxndvA2Vcc+Uze87n+VBPmS6SXc2wp3Sv3cY9m/O1JzqaiI2K/euphu51FEnSbeHsJ
 l+YyZZ7trqv2Zdd+CMUk2NMDT1UzsTQnFc/Fg==
Subject: Re: [Buildroot] [PATCH 1/1] DEVELOPERS: remove Bernd Kuhls from
 eudev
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 09.12.26 um 07:44 schrieb Bernd Kuhls:
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks!

> ---
>   DEVELOPERS | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index b1495ac737..fb506eb8ec 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -394,7 +394,6 @@ F:	package/dovecot/
>   F:	package/dovecot-pigeonhole/
>   F:	package/dtv-scan-tables/
>   F:	package/ethtool/
> -F:	package/eudev/
>   F:	package/exim/
>   F:	package/fetchmail/
>   F:	package/ffmpeg/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
