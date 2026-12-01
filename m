Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D36606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ojbZaw8g
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96B5C608D6;
	Tue,  1 Dec 2026 10:13:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fiQ4r5qD0jhA; Tue,  1 Dec 2026 10:13:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 854BF608B2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796120031;
	b=RbtNa8R2GzghEsFh7kup13sc15kpmjnCk+sd7+n5r58p91GFX6d03xaIHb39BOt949Up
	 AI7HPwaY9oigSmwTua7IcO6cUw3LrFJ6pgz1Qr9kvjxVpCreiN6XR35n6ihFJLGakM9NH
	 S1kMCbRRhLSSoJHNNuXQoh6DMGSdl6v1C0IZfqAG7NMO+XdnE/rX7jA/TUDwJMWBtUUWW
	 07MLR04xVGTnav6vXZV8SgZ31sZcq9XZ3sk90QY6tJU1n8zORBRZ1xO7oqu7Dz/p8yn4Z
	 ktW/GN+exwekp9IsaUrNv9aWsjfmRlmOzbqLweWpozxyp0y3EP6ubEmgdArEq8KCjcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=M8dYZ5BiNhDUqw51jk3b5LC9GVFdWeSZKAOPn7D9U8E=;
	b=ZbPAmmSoDUdTSw9dfNeTs3lw7sGSMXOTNIOKV2UmhTugtM50TXBvZYBbVz3qDuT2Yp/I
	 zpld49HlcW8aOiiIu9X1Z1tXHaiBrkqwoJ2yDitouB/BlwiCPdCiBlGvrsEc8gQmmQMdW
	 Hz2PUh4Z3x7SCV3xNng89BzzAbvhOk3My1Aru/jLt7YWt5cUAgvj3CxUq3DEcPQDC/q7k
	 9xPSehsczIo9cMrCnoYHkh1wkkPUUnBRF57giSes+EvF0iyFb+mSi48Bh3ZQFSG10QfBU
	 xvapB7CNi+9Oc2jpWDmSDabAhibsNSLDNOHI4e8Pgss4mxWeAO57iTmHn4m2KTIvOng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796120031;
	bh=M8dYZ5BiNhDUqw51jk3b5LC9GVFdWeSZKAOPn7D9U8E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ojbZaw8gXgwLhorUV2e9Y1LMQziJEsk/s8WMFbNdtg8KPXRQ20UZqbum229bVtF8a
	 H7M6x17O9lzagemvRO5wZRtwCHuyi/ySS77lz2C5wfeVwLxZHKnDOMQ9ddTo3Gg1g4
	 74EKOIn612TPd8RbAbZeMp9slADGzfrTu1ELC7Pai+o26TjklShicuAOG7n3z2QOFg
	 RMGhYrbtZov0FW+MFC8L3beY5g7Jkk9qCU06M4n9hofTTceKCrQyPgRf4adYSBkRgv
	 3SwXLuSJ/uLaiS2R6uAXaP4RbTU0N6bPZ+d5+DIRKToqQBobO8VETv0RIuUxh0Zx8Z
	 MOCq2+ehO01UA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 854BF608B2;
	Tue,  1 Dec 2026 10:13:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61508158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:13:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0AAD24078C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:13:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnObhSnqGmrj for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:13:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97715406F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 97715406F5
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:13:46 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796120024; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:DkSBWY4SH0GoPla/AnJM8cV1ZtSr
 OlyCSWAC0+Fcj9rdQHhPoHRMNAdsrKru+fHpq5/ehBvwSmLNMgEcbNMFD0Smzb8q274yuuItskj
 o3RUhFF3umVNjSmhEq+hFQ6lodnFH0CH6fC4H3jO0DtwfBnNvXlCgqESupkPGDCUNcHMRLhWTEN
 4pGpKvP32D7HvJ9U22u3vaMjZMFrfxHyndcRjyhF0DsSQQ3IbNqCKxfTn9mtwfMI1XUI0zJhF2A
 a80CIVghTWuMeuPjdkEjS34pVs6RSgkRoTb0Qnf+d+FbWmMqRWwUE6ZlkBXCzOc+jqfoUp78XQQ
 sFD9TYK4ZtELFA==;
Message-Instance: m=1; h=sha256: nNg6vhjeOWs8nDaN/YfaKoKXVzq5W+SaUVHUNIGkILw=:
 0e0pWW7TniUxzyS06q2BMtCGYBJkZVACJx3hsMeS+GM=, sha512:
 HgSA8twZi4QXT0dBAVdPzUF1F1yedSLuI/PfIs/k4yTK2dA87dc+EStagRwkgCbc9gAp/Dczd+wk/l5mDXAlcQ==:
 gFb3ubeqiLNp+pZQUeWrGanF/S1eGBzcM5f9+qIQW3riHZ8LCR8TLal1Y0BdlJ7NcQYSMKM2v7gdaLlNvrcqPw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MzhjF-1yTidl1XHt-014ZRE; Tue, 01
 Dec 2026 11:13:44 +0100
Message-ID: <c1dc698f-053c-4afe-a691-cfd2046dbe74@gmx.de>
Date: Tue, 1 Dec 2026 11:13:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
 <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
 <6f01b18d-d0d4-47f7-9409-b9312f91c3a5@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <6f01b18d-d0d4-47f7-9409-b9312f91c3a5@bubu1.eu>
X-Provags-ID: V03:K1:NY1t9m/GL31CRtGd9tA4K6wRbxxBBtQR14rqK15sXKgk0WLCbaF
 i8tnje8KU1Seza9tT0yxbO+9/P2GwvxNoSTE0SLVMFThwgh57iaZRRm8GyyhCQX1RVhTeyu
 /rNLaqIbu5vBLaw5xmY5n7hFVFneRbJJaYmOGJTi4Qria9XwuLB5FEO4Np6QVFLdG+Y9w09
 oRYIFhPXQ6tyf2S4YfhUQ==
UI-OutboundReport: notjunk:1;M01:P0:rqUJDSwmP4c=;dQRceCxADRHbAZ257WiiJ01ukSD
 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
 osTg9MHCQFUOyXPe+Gcoc=
Subject: Re: [Buildroot] [PATCH v2 1/3] package/dracut: security bump to
 version 113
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gMDEuMTIuMjYgdW0gMDI6NDggc2NocmllYiBNYXJjdXMgSG9mZm1hbm46Cj4gT24gMTIvMS8y
NiAwMjo0MSwgTWFyY3VzIEhvZmZtYW5uIHZpYSBidWlsZHJvb3Qgd3JvdGU6Cj4+IEhpIEZpb25h
LAo+Pgo+PiBPbiAxMS8zMC8yNiAxODoxNCwgRmlvbmEgS2x1dGUgdmlhIGJ1aWxkcm9vdCB3cm90
ZToKPj4+IEZyb206ICJGaW9uYSBLbHV0ZSAob3RoZXJtbyBHbWJIKSIgPGZpb25hLmtsdXRlQGdt
eC5kZT4KPj4+Cj4+PiBUaGlzIHJlbGVhc2UgY29udGFpbnMgc2VjdXJpdHkgZml4ZXMgKG1vc3Rs
eSBzYW5pdGl6aW5nLCBzYWZlbHkKPj4+IGxvYWRpbmcsIG9yIG90aGVyd2lzZSB2YWxpZGF0aW5n
IHZhcmlvdXMgdmFsdWVzKSwgYXMgd2VsbCBhcyBmaXhlcyBmb3IKPj4+IGNyb3NzLWJ1aWxkaW5n
IGFuIGluaXRyZC4gTW9zdCBoZWxwZXIgdG9vbHMgYXJlIG5vdyBpbnN0YWxsZWQgdG8KPj4+IGJp
bmRpciAoZm9yIEJ1aWxkcm9vdDogJChIT1NUX0RJUikvYmluKSwgc28gaG9zdCB0b29scyBjYW4g
YmUgdXNlZAo+Pj4gYXV0b21hdGljYWxseS4gQnVzeWJveCBpcyBub3cgc3VwcG9ydGVkIGFzIGFu
IGFsdGVybmF0aXZlIHRvIGNvcmV1dGlscwo+Pj4gYW5kIGJhc2guIFBsZWFzZSBzZWUgdGhlIHVw
c3RyZWFtIHJlbGVhc2Ugbm90ZXMgZm9yIGFsbCBjaGFuZ2VzIFsxXS4KPj4+Cj4+PiBSZW1vdmUg
dGhlIG1lcmdlZC11c3Igd29ya2Fyb3VuZCwgZml4ZWQgdXBzdHJlYW0gWzJdLgo+Pj4KPj4+IFRo
ZSBkcmFjdXRiYXNlZGlyIHZhcmlhYmxlIGlzIGF1dG9tYXRpY2FsbHkgZGVyaXZlZCBmcm9tIHRo
ZSBpbnN0YWxsCj4+PiBsb2NhdGlvbiBub3cgWzNdLCBhbmQgZHJhY3V0LWluc3RhbGwgaXMgc2Vh
cmNoZWQgaW4gUEFUSCBbNF0uIFdpdGgKPj4+IHRoYXQgb3ZlcnJpZGluZyBkcmFjdXRiYXNlZGly
IGFuZCBEUkFDVVRfSU5TVEFMTCBpcyBubyBsb25nZXIKPj4+IG5lY2Vzc2FyeS4KPj4+Cj4+PiBB
ZGQgcGF0Y2hlcyB0byBmaXggdXNlIG9mIERSQUNVVF9JTlNUQUxMX1BBVEggWzVdLCBzbyB0aGUg
dGFyZ2V0IFBBVEgKPj4+IGlzIGNvcnJlY3RseSB1c2VkIHRvIGZpbmQgZXhlY3V0YWJsZXMgdG8g
aW5zdGFsbC4KPj4KPj4gwqBGcm9tIHdoYXQgSSB1bmRlcnN0YW5kIHRoZXNlIGRvbid0IGZpeCBw
cm9ibGVtcyBpbnRyb2R1Y2VkIGJ5IHRoZSAxMTIgCj4+IC0gwqA+IDExMyBicmFuY2gsIHNvIHRo
ZXkgc2hvdWxkbid0IGJlIHBhcnQgb2YgdGhlIHZlcnNpb24gYnVtcC4KPiAKPiBzL2JyYW5jaC9i
dW1wLwpObywgdGhleSBmaXggYSBwcm9ibGVtIHRoYXQgZXhpc3RlZCBiZWZvcmUsIHRvby4gSWYg
eW91IG1lYW4gdGhleSBzaG91bGQgCmJlIGluIGEgc2VwYXJhdGUgcGF0Y2ggSSBjYW4gZG8gdGhh
dC4gSWYgeW91IG1lYW4gdGhleSBzaG91bGRuJ3QgYmUgCmFkZGVkIGF0IGFsbCBJIGRvdWJ0IHRo
ZXJlJ3MgbXVjaCBwb2ludCBpbiB1cGRhdGluZyBkcmFjdXQgYmVmb3JlIHYxMTQgCihhc3N1bWlu
ZyB0aGUgcmVzdCBvZiBteSBmaXhlcyBnZXRzIG1lcmdlZCB1cHN0cmVhbSBieSB0aGVuKSwgaWYg
aXQncyAKZ29pbmcgdG8gYmUgbW9zdGx5LWJyb2tlbiBiZWZvcmUgYW5kIGFmdGVyIGFueXdheS4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9v
dCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWls
ZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
