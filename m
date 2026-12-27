Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71EE606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jZ4zcD3p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C02B40505;
	Sun, 27 Dec 2026 22:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PBsGCUWD4V71; Sun, 27 Dec 2026 22:32:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 81B9440509
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798410733;
	b=EZ6Xt7Yw/+G/Rc7Fly99kimy/HjHm6eZ+BFCTFlB8l/R5gwN5VC6EJddaq6Xfb8D7VE/
	 5NSfGEs3/vsIbMmFkHMN0ov/pDUlL5nPJKuWONZ7xOeksKO5KSKjAe8KMGP8nOergV5XW
	 ln0o7wYZ0937NT1afUDRx6+jaEpp49U+ECZCMwdDxq5E13gLPWuan7mW8wX4EFoFPtAHf
	 RJLhRWyXItQhE0niBnkstJfKjs1TfNPbB/0QBlICgxsLdsEMZ/uz3NroLI5VMVPyRr5md
	 CC7sNPpwdLkNkefC4aZBPMh8YKGebWes30Lb0L8bXUnb3mi+fLCTlfeAK/8BlmhTZAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798410733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0Nc8Lgdm0MeXj1lpzRHds8qEsPi+EqBe24CReEUuHO4=;
	b=sVrQItzm8NKTKidZc19bgZijf8lHVOZRPsB1xZJT4YLR8SfhUp53IFkTS/v35JRrSle9
	 dHoWlgWRhGFOWJTTH3BY5USooAKBFCkIl3XZvjXzPsVCIXUKasbB3b+T6tAFVGQVKUtZp
	 CngkHblfPrkAsaPoXrLJbSyN/bRPje+e7gdiUi3kgA5t0IhiRgEe8HyKJSDI3AyAvg/hv
	 2jcvHZvo0SNZ0a+DbTyyVh8BgEoYnbB7Uy2ecnGIjDEvoZvmQ8BBk4TfT6nz6xWtwhUFW
	 OnsMHpS4ufbN3mHbwg8fRjzMdV4ZJUqHzNha1T34Cl2/fu5VH/Te3sneVivBQqiONlQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798410733;
	bh=0Nc8Lgdm0MeXj1lpzRHds8qEsPi+EqBe24CReEUuHO4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jZ4zcD3p+DrpsTr0j5R6M3OztY93Zkk8MREUjbafpXsLRGud07S13rddR/sI1T3bc
	 w4IK9W0UNkQdJANATmjdptRLbqFagm/1cIoJX0BrFhoaNX5DzdgW01MAr6azrRqwhA
	 M0RjfgdVxYtFsAmBYoxrunCtJDdsxyw4RN9aY+QAk4mLVgei1rpRrLkJHFAn8mUVJf
	 rRXRAZdJv7CWPX/SkI8g0PrjucCX630tPO2AAQCfnoDdg7T/u7Ry5kkAage647BRFd
	 iZNAEQKmP1/I8rgiXcxf9Sl0YizYM02TAO63g7ginPuzVWUewLu6OARgx3LnrPex65
	 UBk8b7cb3+3Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81B9440509;
	Sun, 27 Dec 2026 22:32:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EAD2FD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0F736060C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u9WSnlbttXDI for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3354E605F9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3354E605F9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3177FC12D4B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:32:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 27960604C9;
 Sun, 27 Dec 2026 22:32:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CB4B111550051; Sun, 27 Dec 2026 23:32:04 +0100 (CET)
Date: Sun, 27 Dec 2026 23:32:03 +0100
To: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
Message-ID: <azGRNDbIz9m5z7Yt@windsurf>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <CAOf5uwmmOGSxr7cQ=+u24k3V0ZHTnQ4yX1gpJNFekUm5E5YDmA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOf5uwmmOGSxr7cQ=+u24k3V0ZHTnQ4yX1gpJNFekUm5E5YDmA@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 00/22] sstate-cache: add shared state cache
 support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpPbiBTdW4sIERlYyAyNywgMjAyNiBhdCAwMTo0OTo1MlBNICswMTAwLCBNaWNoYWVs
IE5henphcmVubyBUcmltYXJjaGkgd3JvdGU6Cgo+IEkgcmFuIGEgdGltaW5nIGNvbXBhcmlzb24g
d2l0aCB0aGUgdHdvIHNpbWlsYXIgaS5NWDhNTiBjb25maWd1cmF0aW9ucwo+IHRvIGV2YWx1YXRl
IHRoZSBiZW5lZml0IG9mIHNoYXJpbmcgYW4gc3N0YXRlLWNhY2hlIGJldHdlZW4gYm9hcmQKPiB2
YXJpYW50cyBpbiBDSS4KClRoYW5rcyBhIGxvdCwgdmVyeSB1c2VmdWwgZGF0YSEKCj4gUmVzdWx0
cyAod2FsbC1jbG9jayB0aW1lKToKPiAKPiDilIzilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilKzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilJAKPiDilIIgICAgICAgICBDb25m
aWd1cmF0aW9uIC8gc2NlbmFyaW8gICAgICAgICDilIIgIFRpbWUgICDilIIKPiBTYXZpbmcgdnMg
bm8gc3N0YXRlICAgICAgICAgICAgIOKUggo+IOKUnOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUpAo+IOKUgiBiYXNlLCBubyBz
c3RhdGUtY2FjaGUgICAgICAgICAgICAgICAgICAgIOKUgiA0Mm0gMDdzIOKUggo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICDigJQg4pSCCj4g4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkCj4g4pSCIHBybywgbm8gc3N0
YXRlLWNhY2hlICAgICAgICAgICAgICAgICAgICAg4pSCIDQ2bSAyMHMg4pSCCj4gICAgICAgICAg
ICAgICAgICAgICAgICAgIOKAlCDilIIKPiDilJzilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQKPiDilIIgcHJvLCBzc3RhdGUt
Y2FjaGUgY29sZCAocG9wdWxhdGVzIGNhY2hlKSDilIIgNDVtIDM0cyDilIIgfjEuNyUgZmFzdGVy
LAo+IGVmZmVjdGl2ZWx5IG5vIGNvbGQgb3ZlcmhlYWQg4pSCCgpJdCBkb2Vzbid0IHJlYWxseSBt
YWtlIHNlbnNlIHRoYXQgaXQgaXMgZmFzdGVyIHdpdGggdGhlIGNhY2hlIGVuYWJsZWQKKGJ1dCB1
bnBvcHVsYXRlZCksIHNvIHBlcmhhcHMgeW91IG5lZWQgdG8gcnVuOgoKICAgICBlY2hvIDMgPiAv
cHJvYy9zeXMvdm0vZHJvcF9jYWNoZXMKCmJldHdlZW4gcnVucz8KCj4gVGhlIGJhc2UgYnVpbGQg
c2hhcmluZyB0aGUgcHJvIGNhY2hlIHJlc3RvcmVkIDY4IG9mIDc0IHBhY2thZ2VzIGZyb20KPiBj
YWNoZSAoOTEuOSUgaGl0IHJhdGUpLiBUaGUgNiBtaXNzZXMgYXJlIGV4cGVjdGVkIGJlY2F1c2Ug
dGhlCj4gY29uZmlndXJhdGlvbnMgZGlmZmVyOgo+IAo+IC0gbGludXg6IGRpZmZlcmVudCBEVEIg
YW5kIEJSMl9MSU5VWF9LRVJORUxfSU5TVEFMTF9UQVJHRVQKPiAtIHVib290OiBkaWZmZXJlbnQg
Ym9hcmQgZGVmY29uZmlnCj4gLSBhcm0tdHJ1c3RlZC1maXJtd2FyZTogZGVidWcgb3B0aW9uIGRp
ZmZlcnMKPiAtIGhvc3QtdXRpbC1saW51eDogcHJvIGVuYWJsZXMgdGhlIEVYVDIgcm9vdGZzIHRv
b2xpbmcgYW5kIGZ1bGwgaG9zdAo+IHV0aWwtbGludXggY29uZmlndXJhdGlvbiB3aXRoIGhvc3Qt
emxpYjsgYmFzZSB1c2VzIHRoZSBtaW5pbWFsIFUtQm9vdAo+IGNvbmZpZ3VyYXRpb24KPiAtIGhv
c3QtbXRkIGFuZCBob3N0LWx6bzogbmVlZGVkIG9ubHkgYnkgdGhlIGJhc2UgVUJJRlMgcm9vdGZz
CgpJJ20gZ2xhZCB0byBzZWUgdGhhdCBpdCBpcyBwb3NzaWJsZSB0byBleHBsYWluIHdoYXQgZ2V0
cyByZS11c2VkIGZyb20KdGhlIGNhY2hlIGFuZCB3aGF0IGRvZXNuJ3QuIEluZGVlZCwgd2hhdCB3
b3JyaWVzIG1lIGEgYml0IHdpdGgKc3N0YXRlLWNhY2hlIGlzIGZvciB0aGUgdGhpbmcgdG8gYmVj
b21lIGEgYml0ICJtYWdpYyI6IHNvbWV0aW1lcyBpdApyZS11c2VzIGV4aXN0aW5nIGNhY2hlZCBh
cnRlZmFjdHMsIHNvbWV0aW1lcyBub3QsIHdpdGhvdXQgYmVpbmcgYWJsZQp0byBjbGVhcmx5IGV4
cGxhaW4gd2h5LiBCdXQgaW4gdGhpcyBjYXNlLCB5b3UndmUgYmVlbiBhYmxlIHRvIGV4cGxhaW4K
Y2xlYXJseSB0aGUgY2FjaGUgbWlzc2VzLgoKVGhlcmUgaXMgYWJzb2x1dGVseSBubyBkb3VidCB0
aGF0IGNhY2hpbmcgd291bGQgYnJpbmcgc2lnbmlmaWNhbnQKYnVpbGQgc3BlZWQtdXAsIGFuZCB5
b3VyIG51bWJlcnMgcHJvdmUgdGhhdC4KClRob21hcwotLSAKVGhvbWFzIFBldGF6em9uaSwgY28t
b3duZXIgYW5kIENFTywgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVy
aW5nIGFuZCB0cmFpbmluZwpodHRwczovL2Jvb3RsaW4uY29tCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
