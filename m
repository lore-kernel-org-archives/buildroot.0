Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF01606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nR0u34d3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6747C808AD;
	Wed, 30 Dec 2026 09:00:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qVtOjunEEmMd; Wed, 30 Dec 2026 09:00:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 780CC8085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798621235;
	b=gfD1mrbZPQzkOBTx6SKtKcQ/RAdbnLISH5Na9nYrssKg9A4lfW10f6osCKdPdXw39L1B
	 zHrcS4hXus0XZv1wQ8krKTtTMuw8NZDDiXGDfDKC5VQZqpStmD7c3nJ+ftyOP+kCHRI4v
	 aOxCKI73r6/PggMNxKhV9NjRL8uVOzJkuHC4HPaCH+I7+kget669o1+aj5Slve1LK87qV
	 Ojt6g2GjM7aIEO/Vcz8ut/t2K8rc1MBG4z4Bx5l4JNasDq7MU3X9mfRViIoZI44/WIxI1
	 JZYej/73Qw644V0cyCH8kOxfj3rXfGKIFjJTWTiJvpcYnMqvIb367bQaVz3Hcr+p2/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798621235;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:CC:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=UkX0OLkxsUBlvASQAv0/DRU7vaClab3b3xzJTUUIkuE=;
	b=SIxsWFCY1/MaxWZV0MQ0Jza8K7bOCpXiDbLJP8mFMmzHxljYppCJ0BZooqDpxN9Qytct
	 6evq3sxkWFSJ9+D6VUfFj7iNOOapWPI8bg+oXPFcFnmGpIjcPNNCRnRmgm2mxkhos+TFu
	 b1uNQwN7G0AoxbWUkRNWMoP0bsFG2JKrqOcJJrbHY1CBMcr1o70ZPVDJM7PfQ2hfLkj6V
	 TV/4ajDcBOkDYrZbiQhld5E+fVlAPibUz37RnMz0eJmet/o2jL936ingSLwdV3xTU0IxY
	 IlV9xIu29bSiGr1AA7Gh2maC/ZJ7Bjf+mtRe88uIbKAb+vZ8tcFCmupC0ZV7rLwjezQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798621235;
	bh=UkX0OLkxsUBlvASQAv0/DRU7vaClab3b3xzJTUUIkuE=;
	h=Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nR0u34d3WUVtcox9xLidzOgS1JK+2z1VrQX0tmU8tkQ5Glovao7R4Q7sFFBRIZXCF
	 eIsay3Gwgy+Nlkf3YMcjaPp9WnhKCExIqZUnX88LVV1wk/VcTojxkck3kk902iuaDq
	 1Y9BQMfWu4SGvqGPgJ3+zj6qr76fmH0wJhZ+rGQDMoy1OjMbVkl+CS15oXaNqfN0F+
	 w6gcGVOzn6xeAseYUyLVEXWvGC3GmXu02SE+KJo2nuuSkWEQ8ujuaXxeEP1JGxZVp+
	 9dxfNEAEPhUUWpV8beWzVtpb8EazoUJR+j24OP1NrPPlU+gw3yqbUd4VVcv/wjUztE
	 PALI4vAhs/Jcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 780CC8085A;
	Wed, 30 Dec 2026 09:00:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C2B0D3F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:00:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFE97606A3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CsqtvMCHqORl for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:00:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8FD50606A0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8FD50606A0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:00:31 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 10:00:27 +0100
Message-ID: <a32be531-1830-44d1-adbf-4cc8234e4c08@actia.se>
Date: Wed, 30 Dec 2026 10:00:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Joseph Kogut <joseph.kogut@gmail.com>, John Ernberg <j@j-ernberg.se>
CC: <buildroot@buildroot.org>, Bernd Kuhls <bernd@kuhls.net>, Romain Naour
 <romain.naour@gmail.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adam Ford <aford173@gmail.com>
References: <20261229214816.576530-1-j@j-ernberg.se>
 <20261229214816.576530-3-j@j-ernberg.se>
 <CAMWSM7iGUQ1Y7-FyFK+pbcPoOcUvouD0Z+0LDK4jUBZK8FRAzg@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAMWSM7iGUQ1Y7-FyFK+pbcPoOcUvouD0Z+0LDK4jUBZK8FRAzg@mail.gmail.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7D65
Subject: Re: [Buildroot] [PATCH 2/2] package/libglvnd: Drop the package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: John Ernberg via buildroot <buildroot@buildroot.org>
Reply-To: John Ernberg <john.ernberg@actia.se>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSm9zZXBoLAoKT24gMzAvMTIvMjAyNiAwNTowNCwgSm9zZXBoIEtvZ3V0IHdyb3RlOgo+IEhl
bGxvLAo+IAo+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDE6NDjigK9QTSBKb2huIEVybmJlcmcg
PGpAai1lcm5iZXJnLnNlPiB3cm90ZToKPj4KWy4uLl0KPj4KPj4gLWNvbW1lbnQgIkdhbGxpdW0g
VkEtQVBJIG5lZWRzIGEgc3VwcG9ydGVkIGdhbGxpdW0gZHJpdmVyLCBpbmNvbXBhdGlibGUgd2l0
aCBHTFggdy9vIGxpYmdsdm5kIgo+PiAtICAgICAgIGRlcGVuZHMgb24gIUJSMl9QQUNLQUdFX01F
U0EzRF9HQUxMSVVNX1ZBX1NVUFBPUlRFRF9EUklWRVIgfHwgXAo+PiAtICAgICAgICAgICAgICAg
KEJSMl9QQUNLQUdFX01FU0EzRF9PUEVOR0xfR0xYICYmICFCUjJfUEFDS0FHRV9MSUJHTFZORCkK
Pj4gK2NvbW1lbnQgIkdhbGxpdW0gVkEtQVBJIG5lZWRzIGEgc3VwcG9ydGVkIGdhbGxpdW0gZHJp
dmVyLCBpbmNvbXBhdGlibGUgd2l0aCBHTFgiCj4+ICsgICAgICAgZGVwZW5kcyBvbiAhQlIyX1BB
Q0tBR0VfTUVTQTNEX0dBTExJVU1fVkFfU1VQUE9SVEVEX0RSSVZFUiAmJiBcCj4+ICsgICAgICAg
ICAgICAgICBCUjJfUEFDS0FHRV9NRVNBM0RfT1BFTkdMX0dMWAo+IAo+IFdhcyBjaGFuZ2luZyB0
aGlzIGNvbW1lbnQncyBkZXBlbmRzIGNvbmRpdGlvbmFsIGZyb20gfHwgdG8gJiYKPiBpbnRlbnRp
b25hbD8gSXQgc2VlbXMgdGhpcyBjaGFuZ2UgaW5jb3JyZWN0bHkgZGlzYWJsZXMgdGhlIGNvbW1l
bnQncwo+IHZpc2liaWxpdHkgd2hlbiBHTFggaXMgZW5hYmxlZC4KCkl0IHdhcywgYW5kIEkgdGhv
dWdodCBJIHRlc3RlZCBpdCBvdXQgdG8gYmUgY29ycmVjdCwgYnV0IGxvb2tpbmcgYXQgaXQgCm5v
dyBJIGNhbm5vdCBzZWUgaG93IGl0IGlzIGNvcnJlY3QuIEknbGwgZG91YmxlIGNoZWNrLgoKVGhh
bmtzISAvLyBKb2huIEVybmJlcmcKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
