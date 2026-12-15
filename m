Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FEE606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 12:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cepUyVZO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0249340AD0;
	Tue, 15 Dec 2026 12:01:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l71YRS1G7IUY; Tue, 15 Dec 2026 12:01:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04DEA405D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797336076;
	b=ODKTmTUsh74I14m5tEL7yAf86rKeHhCxqrgxQAL0P89b7gzhLSYDNM0VHOUWCxo67ms8
	 7Mzjr+v4Fk2tDOjtpugr1QfBW7qbRQh9KxUtOrGaMTePCXetZUR8DWSGmkdWSRMfunV/6
	 HtPyOYiX1F5HZagK1VWxkydrUOpOUxWXn3BV5s3+aIb2nkznbKmN9l0RtlN5LZ7b+SwYP
	 VWqZJBCeksOIo+47Hk011kM/ot4rT0So5+9cZljQaTvy1Yg+tiKUQIFs1ESxpBd1t4xcD
	 UE1feZK+bgETZxDZy1eiGJaidLn9R43Q8b2YFEryZfc/vgc4lwgQZWTBBEFaNGtE2Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797336076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:References:Content-Language:Autocrypt:In-Reply-To:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=KRP0/E2iJmEFAT+SSe96xzzqe+jehUwrcp2nLLG4AyA=;
	b=Api6jeGr7F2dntCBEeptIDoHQi9LW3UovE26fv/77PAHq4IUzMrcqJGVti5644XZqawF
	 9Mw6EIqRxSfPOc3ivgQHCMmdB8ox8x9OEXGvdbB7OEMLiGHQwP3RIp/tW+NRzuY8k2nb5
	 qNyt3EahPh66DAjVtEUic6RfgKa8//P2nytSj7TWKAP2O3ZoOQUi16TYhDaFeObVwYPG3
	 xt+FJt97XUs3FYWLzDajdKmyW5qiDsKLP3R5Uw2EjPlcKC9kU1q5Aji0ssJSp0bpRZPjh
	 S4w7ShuuiXQp/DA1Yd/ZWqtaAG/g6boIxOwEBVWwBB9dQtGUuMGpec979oZtMHQ9rog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797336076;
	bh=KRP0/E2iJmEFAT+SSe96xzzqe+jehUwrcp2nLLG4AyA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cepUyVZOGwfT7V7WIvdzzqYWaTfr/xTiNXyV/c+9kO214P1RMhudGJuwJ40pRaplE
	 jXHbw5jks6u5kUx3C4kLe/Arh6zXPwXYob8ck7izagvGR/1DvG0IHfiKbBZP2cNUAL
	 dLg56njAAr4MEBwL5F2fhNv8uLnEoC7pNVlZyDwjfNd4YmQtVRrzVjwpSBwgpjy/Kt
	 X45PRM/QQplM83Ob7rRWAVfeG/b/SPQGcPDNHiK6wKyR2R2ucAeGldFAo0WMj6lEdz
	 5YEZk/RKMl788chh761pXWZw/PIH77oPGkmcSiBmhV0rXmQXPPkzxHBtC7OdtL8QR+
	 3IwElBTgHeGSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04DEA405D6;
	Tue, 15 Dec 2026 12:01:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 23E1113C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:01:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 096E080E0D
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a4MrXWk3GiQY for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 12:01:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EE8A680DE1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EE8A680DE1
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 12:01:12 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so4184725e9.0
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 04:01:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797336071; x=1797940871;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O08mR/1TFMpAMIqkrx695DlfVk5rA4bRt2gvFswWQzY=;
 b=GRB1Yelijf5YFcz3IqBY2apcPh9Xuat9sF8UERmdpLckhfLqQQTNt1BvWq3CTEKWf6
 +UvGeWStHJStQjSwmlSljG9jr466OSlVTcBfuvmoFOhcPMlwwLO80s14Tz/GqDU+cxqD
 jp64AFScCm0Lhe4YUFTMblFWoBJxxcyHeYH0JTM3CdYmS5fGp+ym120jmAb6prXYwHQv
 IJokX7djyG3Ajn8ugdOvYUVIN/rZLjoXC8r0wohKH8yP/4IyI25wEvkSBp9p7qfQuRMy
 EIZOugHcP9txpH7XmfEuac7KQRtCG/Ng2kr3iRxBykfEY6/VZLbnVPhTC41K6ci+YKJg
 AGrg==
X-Forwarded-Encrypted: i=1;
 AL+hErF36JvLd4N9rGZj6uebb45YAOgEghNCMoA1z2UYP9NEKbQsTMVgr0sd59DTFJBiVP57fZ1iSX/h17A=@buildroot.org
X-Gm-Message-State: AB4q+uGigeaFD22k//PIcjdo3EbhhChS8lNmJRg5R4EuRQIOSlM14xtd
 KPG/i0BGNC9kvUL0jrEdxXl80ITSqYIZs8pWAfviNIa6YQsH+c9juEuMq1q0cjzlajI=
X-Gm-Gg: AZFdTZfD3379+04hGOcb8X+WU7nYTM3sTVeQjepLLvXcgm2ZP7w1eZLNUxpPpVMpG1u
 Y3aGWNknUKJPCjhs8ZDe23xbcrI2qyGyeUtM0GEqQZlkkJr0N66o2TLNaDOnSLGUT2Pw92pUtgk
 RV4TB1b9STUsQk+/AZjC4TlW1h1FeySCfz/+o8yqdrC8qCELvyUZbnh1WoImDTNOekNX7X+4iRr
 Cr8lRyqdCBPo0Mbik/OLBidsFUSVzv6ARjoUdWr+OGOCMj9X2p9Y+qNnkF1NYA76rImA+9BDmuR
 vtMXNDCVdrpiJrrD0cKw8VTEyyL4pt+/6UXF28B9zuGxFEjdjCNkMy4NAoG7CfeBaCU3PBJF/kN
 JnreIhYJA9H1thGlN/CixP18PLQoXIWRR4y6rESzG9WPvzFnY0+a2iwZZp9APqzhw3bm7U+hgQM
 RkS9Cn53Gbkf1HsDVONtU90Hhuu0N4+fmsE28C0lAr9M0bJYpfMYSyVXc44p5owQhxP8s3hfytl
 XZSriBvgUknOD6kZOnZgzKYqJdipnr7Xr5vSFktIaI1m47or7Uc2GzusXYWK/HgoW3Mv4ca+qDu
 vbuCpK43czfjMhPqqw==
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bc368dfe08mr181367885e9.32.1797336070574; 
 Tue, 15 Dec 2026 04:01:10 -0800 (PST)
Received: from [10.140.0.3] ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27a0e290sm222585805e9.0.2026.12.15.04.01.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 04:01:09 -0800 (PST)
Message-ID: <febf3fdf-d1f5-434d-8c19-cd296c43804a@mind.be>
Date: Tue, 15 Dec 2026 13:01:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yegor Yefremov <yegorslists@googlemail.com>, buildroot@buildroot.org
Cc: Peter Seiderer <ps.report@gmx.net>, Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261209205515.3025811-1-yegorslists@googlemail.com>
Content-Language: en-US
Autocrypt: addr=raphael.melotte@mind.be; keydata=
 xsBNBF9jhjsBCACmkrLRBR22D1FiSlmQGKiSPPLY0lAYe6/DnBT7OsgiGIOWqmQL1ryGJmxI
 9PDMDGEBngJ6RyrsVlREt7ugoBEg75CrtYwXdTCB40fEPweceHtWwAQoOS3MDgFhdvd6uZvl
 YWenR6RcbCo/LZaV/novslE1eCnADNChMOkp8jTAA0K2jIlEYexrzO+G3CcrKmo6naVxn56r
 dn0kLnff4f/wvj+1l+J7m6GVL/8ckQ8fVQagLxQ5LHoxhIcOxKH1IEzf+gri/e+16gka7bWE
 4QUCEeGo/pBYysLinUP/6ArAmWoZXfGH3S0HiLBc/Yf4klnJ1nd6vZmxYKppOmy814+tABEB
 AAHNK1JhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVAbWluZC5iZT7CwJQEEwEI
 AD4CGwMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQSjAZBvHnwkHJEj52rDTCsxdUfmrAUC
 ak+EAAUJDM0xRQAKCRDDTCsxdUfmrAq+B/9jCJC+OUOxt3t4W/Iorf6qbMWf2LyX9fnhCwfJ
 j4D2n9sZZZQzhQWvbgadZdfRigt6G0CXbQeomPRpSqjiI03ZK949++CXnaOY8eUkyO9a+LcK
 ldAg0Tnn6b8Ctzmz26Ad92fgjXHGApyWlA8eOdlJq7v2QitsETy2WfW/W+OUU83eDpdE6x9k
 xQKWiCoxYEpRqBYrKY5gFS7gMC2SzjBoscuY2XZHpdWeTWjgJkPyJrsAsgL1m2Tqr1YFp0Sr
 A5oZDtUbL1pr/ds7s4t/hpnjFlFaVFmOsb43MeXV8fb8SVYEzKzYKY5Tf6oRgwiWVR6QphOl
 V0oUMxLmLT+TifE0zjgEak+FQBIKKwYBBAGXVQEFAQEHQBGpVdJ784oGuZ9UHdNMBh+D3Wxx
 Tuhm2m4PM12o6UluAwEIB8LAfAQYAQgAJhYhBKMBkG8efCQckSPnasNMKzF1R+asBQJqT4VA
 AhsMBQkB4TOAAAoJEMNMKzF1R+as9sAH/0u4E/aKnSsc2k82/mWbgEVhVtPuKHxF5vwbWEz2
 CcPluDN2VruhYXaEMhn6iIGHaiajq4/6vytdJowQZ4s1vlP4Jea5/iuIJOvQo9pKI1V2/l3S
 Ji1o934tEkF6F4wV2tLiPW19Iq0Rtgi0hlrdQfw9Iqx4Y1L8zH7iXNHdHQdEkzdg9f6o6Vn+
 e8MaeJfN31TxQEJWyJjRYa0mlWOLwmlUz14EYNgnXhv/hKHdBdyJ/9f6HWn6ZBRHQiS3+Tx6
 kt2XcCDBF9w5QI2xoVTyCUchbN7vSiEx8H5vhl5Pwjf9Jzw5ts5XsCZnWZEAVCyNjTb+UwfO
 37Y2HGJAe9GA0kM=
In-Reply-To: <20261209205515.3025811-1-yegorslists@googlemail.com>
Subject: Re: [Buildroot] [PATCH] package/libffi: fix linking with glibc <
 2.34
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgYWxsLAoKT24gMTIvOS8yNiA5OjU1IFBNLCBZZWdvciBZZWZyZW1vdiB2aWEgYnVpbGRyb290
IHdyb3RlOgo+IFNpbmNlIGxpYmZmaSAzLjguMywgY2xvc3VyZXMuYyBjYWxscyBwdGhyZWFkX2F0
Zm9yaygpLiBCZWZvcmUgZ2xpYmMKPiAyLjM0LCB0aGlzIGZ1bmN0aW9uIGlzIG9ubHkgcHJvdmlk
ZWQgYnkgbGlicHRocmVhZF9ub25zaGFyZWQuYSwgd2hpY2gKPiBpcyBwdWxsZWQgaW4gYnkgLWxw
dGhyZWFkLiBsaWJmZmkgaXNuJ3QgbGlua2VkIHdpdGggaXQsIHNvIGxpYmZmaS5zbwo+IGVuZHMg
dXAgd2l0aCBhbiB1bmRlZmluZWQgcmVmZXJlbmNlLCBhbmQgZXZlcnkgcHJvZ3JhbSBsaW5raW5n
Cj4gYWdhaW5zdCBpdCBmYWlscywgZS5nLiBsaWJnbGliMjoKPiAKPiAgICBbLi4uXS9zeXNyb290
L3Vzci9saWI2NC9saWJmZmkuc28uODogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBgcHRocmVhZF9h
dGZvcmsnCj4gICAgY29sbGVjdDI6IGVycm9yOiBsZCByZXR1cm5lZCAxIGV4aXQgc3RhdHVzCj4g
Cj4gQWRkIGEgcGF0Y2gsIHN1Ym1pdHRlZCB1cHN0cmVhbSwgdGhhdCBzZWFyY2hlcyBmb3IgcHRo
cmVhZF9hdGZvcmsoKQo+IGluIGNvbmZpZ3VyZSBhbmQgYWRkcyAtbHB0aHJlYWQgd2hlbiBsaWJj
IGRvZXNuJ3QgcHJvdmlkZSBpdC4KPiBMSUJGRklfQVVUT1JFQ09ORiBpcyBhbHJlYWR5IHNldC4K
PiAKPiBUaGlzIGlzc3VlIGhhcyBiZWVuIHByZXNlbnQgc2luY2UgY29tbWl0IDA3YzBiYzM3NTVk
NyAoInBhY2thZ2UvbGliZmZpOgo+IHNlY3VyaXR5IGJ1bXAgdmVyc2lvbiB0byAzLjguMyIpLCB3
aGljaCBicm91Z2h0IGluIHRoZSB1cHN0cmVhbQo+IHB0aHJlYWRfYXRmb3JrKCkgY2hhbmdlLiBJ
dCBvbmx5IGFmZmVjdHMgbWFzdGVyLCBidXQgc2hvdWxkIGJlCj4gYmFja3BvcnRlZCBhbG9uZyB3
aXRoIHRoYXQgY29tbWl0Lgo+IAo+IEZpeGVzOiAwN2MwYmMzNzU1ZDc0NjgzODAyNjI0MDFjMjYw
MmFiNjU1NzkzNTViICgicGFja2FnZS9saWJmZmk6IHNlY3VyaXR5IGJ1bXAgdmVyc2lvbiB0byAz
LjguMyIpCj4gQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUKPiBTaWduZWQtb2Zm
LWJ5OiBZZWdvciBZZWZyZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+Cj4gLS0tCj4g
ICAuLi5pdGgtbHB0aHJlYWQtd2hlbi1uZWVkZWQtZm9yLXB0aHJlYWQucGF0Y2ggfCA0MSArKysr
KysrKysrKysrKysrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgNDEgaW5zZXJ0aW9ucygrKQo+ICAg
Y3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvbGliZmZpLzAwMDItY29uZmlndXJlLWxpbmstd2l0
aC1scHRocmVhZC13aGVuLW5lZWRlZC1mb3ItcHRocmVhZC5wYXRjaAo+IAo+IGRpZmYgLS1naXQg
YS9wYWNrYWdlL2xpYmZmaS8wMDAyLWNvbmZpZ3VyZS1saW5rLXdpdGgtbHB0aHJlYWQtd2hlbi1u
ZWVkZWQtZm9yLXB0aHJlYWQucGF0Y2ggYi9wYWNrYWdlL2xpYmZmaS8wMDAyLWNvbmZpZ3VyZS1s
aW5rLXdpdGgtbHB0aHJlYWQtd2hlbi1uZWVkZWQtZm9yLXB0aHJlYWQucGF0Y2gKPiBuZXcgZmls
ZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAuLjBmMDQ4NDM1OTMKPiAtLS0gL2Rldi9u
dWxsCj4gKysrIGIvcGFja2FnZS9saWJmZmkvMDAwMi1jb25maWd1cmUtbGluay13aXRoLWxwdGhy
ZWFkLXdoZW4tbmVlZGVkLWZvci1wdGhyZWFkLnBhdGNoCj4gQEAgLTAsMCArMSw0MSBAQAo+ICtG
cm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCj4gK0Zyb206IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bnb29nbGVt
YWlsLmNvbT4KPiArRGF0ZTogV2VkLCA5IERlYyAyMDI2IDE5OjE2OjU1ICswMTAwCj4gK1N1Ympl
Y3Q6IFtQQVRDSF0gY29uZmlndXJlOiBsaW5rIHdpdGggLWxwdGhyZWFkIHdoZW4gbmVlZGVkIGZv
cgo+ICsgcHRocmVhZF9hdGZvcmsoKQo+ICsKPiArU2luY2UgYWE5YWNmYjYgKCJjbG9zdXJlczog
Z2l2ZSBhIGZvcmtlZCBjaGlsZCBhIHByaXZhdGUgY29weSBvZiB0aGUKPiArZHVhbC1tYXBwZWQg
aGVhcCIpLCBjbG9zdXJlcy5jIGNhbGxzIHB0aHJlYWRfYXRmb3JrKCkuIEJlZm9yZSBnbGliYwo+
ICsyLjM0LCBpdCBpcyBvbmx5IHByb3ZpZGVkIGJ5IGxpYnB0aHJlYWRfbm9uc2hhcmVkLmEsIHdo
aWNoIGNvbWVzIHdpdGgKPiArLWxwdGhyZWFkLiBsaWJmZmkgaXNuJ3QgbGlua2VkIHdpdGggaXQs
IHNvIGxpYmZmaS5zbyBoYXMgYW4gdW5kZWZpbmVkCj4gK3JlZmVyZW5jZSwgYW5kIHByb2dyYW1z
IGxpbmtpbmcgYWdhaW5zdCBpdCBmYWlsOgo+ICsKPiArICBsaWJmZmkuc28uODogdW5kZWZpbmVk
IHJlZmVyZW5jZSB0byBgcHRocmVhZF9hdGZvcmsnCj4gKwo+ICtTZWFyY2ggZm9yIHB0aHJlYWRf
YXRmb3JrKCkgYW5kIGFkZCAtbHB0aHJlYWQgaWYgbGliYyBkb2Vzbid0IGhhdmUKPiAraXQuIFdp
dGggZ2xpYmMgMi4zNCBhbmQgbGF0ZXIsIG11c2wgYW5kIHVDbGliYy1uZyBub3RoaW5nIGNoYW5n
ZXMuCj4gKwo+ICtVcHN0cmVhbTogaHR0cHM6Ly9naXRodWIuY29tL2xpYmZmaS9saWJmZmkvcHVs
bC8xMjA0Cj4gK1NpZ25lZC1vZmYtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bnb29n
bGVtYWlsLmNvbT4KPiArQXNzaXN0ZWQtYnk6IENsYXVkZTpjbGF1ZGUtb3B1cy01LTUKPiArLS0t
Cj4gKyBjb25maWd1cmUuYWMgfCAzICsrKwo+ICsgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9u
cygrKQo+ICsKPiArZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwo+ICtp
bmRleCA1YTJhMTZhNC4uOWVkMmQzNWEgMTAwNjQ0Cj4gKy0tLSBhL2NvbmZpZ3VyZS5hYwo+ICsr
KysgYi9jb25maWd1cmUuYWMKPiArQEAgLTg2LDYgKzg2LDkgQEAgQU1fTUFJTlRBSU5FUl9NT0RF
Cj4gKyBBQ19DSEVDS19IRUFERVJTKHN5cy9tZW1mZC5oKQo+ICsgQUNfQ0hFQ0tfRlVOQ1MoW21l
bWZkX2NyZWF0ZSBta29zdGVtcF0pCj4gKwo+ICsrZG5sIEJlZm9yZSBnbGliYyAyLjM0LCBwdGhy
ZWFkX2F0Zm9yaygpIGlzIG9ubHkgYXZhaWxhYmxlIHdpdGggLWxwdGhyZWFkLgo+ICsrQUNfU0VB
UkNIX0xJQlMoW3B0aHJlYWRfYXRmb3JrXSwgW3B0aHJlYWRdKQo+ICsrCj4gKyBkbmwgVGhlIC1u
by10ZXN0c3VpdGUgbW9kdWxlcyBvbWl0IHRoZSB0ZXN0IHN1YmRpci4KPiArIEFNX0NPTkRJVElP
TkFMKFRFU1RTVUJESVIsIHRlc3QgLWQgJHNyY2Rpci90ZXN0c3VpdGUpCj4gKwo+ICstLQo+ICsy
LjM0LjEKPiArCgpJIGhhdmVuJ3QgdGVzdGVkIGl0IG9uIG1hc3RlciAoc28gSSBjYW4ndCBhZGQg
YSB0ZXN0ZWQtYnkgdGFnKSBidXQgRldJVyAKSSB0ZXN0ZWQgdGhhdCBpdCB3b3JrcyBhbmQgaXQg
aXMgKGV2ZW4gbW9yZSAtIGR1ZSB0byBvbGRlciB0b29sY2hhaW5zKSAKbmVlZGVkIG9uIHRoZSAy
MDI1LjAyLnggYnJhbmNoIGlmIHdlIHdhbnQgdG8gYnVtcCBsaWJmZmkgdGhlcmUuCkkgdGVzdGVk
IGl0IGJ5IHJ1bm5pbmcgCnRlc3RzLnBhY2thZ2UudGVzdF9weXRob25fZ29iamVjdC5UZXN0UHl0
aG9uUHkzR29iamVjdCAod2hpY2ggYnVpbGRzIApsaWJmZmkgYW5kIHRyaWdnZXJzIHRoZSBwdGhy
ZWFkX2F0Zm9yayBmYWlsdXJlKSBvbiAyMDI1LjAyLnguCgpLaW5kIHJlZ2FyZHMsCgpSYXBoYcOr
bApfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJv
b3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVp
bGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
