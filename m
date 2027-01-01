Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C093C606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RTHNlNh9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 989F8405D0;
	Fri,  1 Jan 2027 23:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NqTIE8rr_it1; Fri,  1 Jan 2027 23:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A0542405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845821;
	b=CvJstNu1+VS6mHlrdEnyBW9RXirewmoKcp3jDoZ/iHTGHbJ4Gn7oh4uPzvAZcNzl5kPH
	 eFezax2cYIgYrKYjVoOB0h6jY9hEp6qaxCAi1a6RcU50eTgQdHVXCKqB8U2LqOTCT6IqB
	 9A3Ubl3/Re8Fhka2gHuXiFvXIwGK9jGoKiI6JLTbmi6wlqnhMmZAqgTaZf/+eGevuZgOp
	 FUZOZWjTBnlNpsZBWQj44mlxXOM3RmdhtzzBrPxH6lwkz+QBtXe7vV4Ow4nIy3zFgjkwU
	 tmYYcOCNa+VUylvfQnyLzVg0gq1ZKvcKFhrSLEIilv5gZP/A10LcaS7m95cEt8yytzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V8Zsr1Tf3q8apiN6cSdYJhYicuucRo1aCBOb8M6MhNU=;
	b=itxKTkPlIvtShxNf+PN6aK/gffZ5X1z+JEqDAzV9EDs5jpsQK8C//H0AwSF5Q4Yqp8PQ
	 KrP+ljNc2ciWBkDJIQeiwlNnYm0qI/u+o++LiUxXNrMy9E7Nxj6NebdOpgBljzbYqooGZ
	 ATeANHUDMuVMRNKHm+WPcUxiHKRIpP7vTRYzcXIvU26KkD6TqiNac/09ZUsKwf9UG2hTO
	 5x/gBCpmm7LW50LWYcCO4W/B5KIWyjFzPCiE7LK6wYSbqkeGyznxTMMZM1+Mx8dFJorG+
	 lXQx2H49CNNT1oBKVH+YYoF50tIzWs8nwPSyVMqPl1Nah38jXZd5HAJr/5b1F3XyL8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845821;
	bh=V8Zsr1Tf3q8apiN6cSdYJhYicuucRo1aCBOb8M6MhNU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RTHNlNh9X1Vp/ccZVvZBgEef7rT0O8uY2dTBFGG36ECTXLlLs1AIS3WyTCt4dRdLG
	 G2g5Z4p23GZgJOpxEiUYO3cJ5kSX64wfAUJu8J8jIX/6718gp9B8ZigngIRlBdW4lX
	 qRLf6p7Hffj/8vahezFuVOAVBGDf9iZOoe88jhmOO55C8W9dKYdKwbCskxod5Q+ACj
	 EHKVtF11otsU34dFruHyQKL4fKuLtnF4e5ZDpFLor72RSIsCHrHq41goGiis2NIdGf
	 YsFzOi06pIjsPALB70R+yLLpqXimBPQFcl9hjFKxbAwmrUTFi3FfGiu9/LCS/bOhyl
	 gZ8xcFGL1Yu5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0542405DE;
	Fri,  1 Jan 2027 23:23:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE9C6960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:23:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D03796063F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oY8XBzqOmfGe for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CD42660626
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD42660626
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:23:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 30694C6344F;
 Fri,  1 Jan 2027 23:23:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C22D608D0;
 Fri,  1 Jan 2027 23:23:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BDF0611550051; Sat, 02 Jan 2027 00:23:34 +0100 (CET)
Date: Sat, 2 Jan 2027 00:23:33 +0100
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org, Francois Perrad <francois.perrad.86@gmail.com>,
 =?utf-8?B?SsOpcsO0bWU=?= Pouiller <jezz@sysmic.org>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>
Message-ID: <azg1ccOb-tY__BiZ@windsurf>
References: <20261106163355.833305-1-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106163355.833305-1-thomas.perale@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/3] package/luaossl: force libopenssl usage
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMDYsIDIwMjYgYXQgMDU6MzM6NTNQTSArMDEwMCwgVGhvbWFzIFBlcmFsZSB2
aWEgYnVpbGRyb290IHdyb3RlOgo+IFRyeWluZyB0byBidWlsZCBsdWFvc3NsIHdpdGggTGlicmVT
U0wgd291bGQgcmVzdWx0IGluIGEgbnVtYmVyIG9mCj4gaW1wbGljaXQgZGVjbGFyYXRpb24gZXJy
b3JzIFsxXS4KPiAKPiBUaGlzIGNhbiBiZSByZXByb2R1Y2VkIHdpdGggdGhlIGZvbGxvd2luZyBk
ZWZjb25maWc6Cj4gCj4gYGBgCj4gQlIyX1RPT0xDSEFJTl9FWFRFUk5BTD15Cj4gQlIyX1RPT0xD
SEFJTl9FWFRFUk5BTF9CT09UTElOPXkKPiBCUjJfUEFDS0FHRV9MVUE9eQo+IEJSMl9QQUNLQUdF
X0xVQU9TU0w9eQo+IEJSMl9QQUNLQUdFX0xJQlJFU1NMPXkKPiBgYGAKPiAKPiBXaGlsZSB0aGUg
bHVhb3NzbCBwYWNrYWdlIG9yaWdpbmFsbHkgc3VwcG9ydGVkIGxpYnJlc3NsLCBzaW5jZSBsaWJy
ZXNzbAo+IHZlcnNpb24gMy40IChidWlsZHJvb3QgY29tbWl0IFsyXSksIGl0J3Mgbm8gbG9uZ2Vy
IHRoZSBjYXNlIGFuZCBmYWlscwo+IHdpdGggdGhlIGZvbGxvd2luZyBlcnJvcjoKPiAKPiBgYGAK
PiBzcmMvb3BlbnNzbC5jOiBJbiBmdW5jdGlvbiDigJhjb21wYXRfU1NMX0NUWF9zZXQxX2NlcnRf
c3RvcmXigJk6Cj4gc3JjL29wZW5zc2wuYzoyMTUyOjE2OiBlcnJvcjogaW52YWxpZCB1c2Ugb2Yg
aW5jb21wbGV0ZSB0eXBlZGVmIOKAmFNTTF9DVFjigJkge2FrYSDigJhzdHJ1Y3Qgc3NsX2N0eF9z
dOKAmX0KPiAgMjE1MiB8ICAgICAgICAgaWYgKGN0eC0+Y2VydF9zdG9yZSkgewo+ICAgICAgIHwg
ICAgICAgICAgICAgICAgXn4KPiAKPiAuLi4KPiBzcmMvb3BlbnNzbC5jOjIxNzU6MjA6IGVycm9y
OiBpbnZhbGlkIHVzZSBvZiBpbmNvbXBsZXRlIHR5cGVkZWYg4oCYU1NMX0NUWOKAmSB7YWthIOKA
mHN0cnVjdCBzc2xfY3R4X3N04oCZfQo+ICAyMTc1IHwgICAgICAgICAgICAgICAgIGN0eC0+Y2Vy
dF9zdG9yZSA9IE5VTEw7Cj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAgXn4KPiBgYGAKPiAK
PiBUcmlnZ2VyZWQgYnkgdGhlIHVwc3RyZWFtIHByb2plY3QgbWFraW5nIHNvbWUgc3RydWN0dXJl
IGludGVybmFsIFszXS4KPiAKPiBUaGlzIGVycm9yIGlzIHByZXNlbnQgb24gdGhlIGF1dG9idWls
ZGVyIHNpbmNlIGF0IGxlYXN0IDIwMjIgWzRdLgo+IAo+IFRoaXMgY29tbWl0IHRoZW4gZm9yY2Ug
dGhlIHVzYWdlIG9mIGxpYm9wZW5zc2wuIFRoZSAnQ29uZmlnLmluJwo+IGNvbmRpdGlvbiBvbiAn
TElCT1BFTlNTTF9FTkFCTEVfREVTJyBpcyB0aGVuIG5vIGxvbmdlciByZXF1aXJlZC4KPiAKPiBb
MV0gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzL2I3Ny9iNzc3MzY0ZWIx
ODZlZmRjYmNjZTEzMmYxMDk5YjhhYmUwODc2MmQwL2J1aWxkLWVuZC5sb2cKPiBbMl0gMjVlZjJj
MjZkYSBwYWNrYWdlL2xpYnJlc3NsOiBidW1wIHRvIHZlcnNpb24gMy40LjEKPiBbM10gaHR0cHM6
Ly9naXRodWIuY29tL2xpYnJlc3NsL29wZW5ic2QvY29tbWl0LzdiZTY5ODFjOTBmZTM4ZWUyMTM0
ODk2YzFkOWVlN2YyN2E1YWM2ODAKPiBbNF0gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9y
Zy9pbmRleC5waHA/cmVhc29uPWx1YW9zc2wlMjUmc3ltYm9scyU1QkJSMl9QQUNLQUdFX0xJQlJF
U1NMJTVEPXkKPiAKPiBGaXhlczogaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1
bHRzL2I3Ny9iNzc3MzY0ZWIxODZlZmRjYmNjZTEzMmYxMDk5YjhhYmUwODc2MmQwLwo+IFNpZ25l
ZC1vZmYtYnk6IFRob21hcyBQZXJhbGUgPHRob21hcy5wZXJhbGVAbWluZC5iZT4KCkFwcGxpZWQg
dG8gbWFzdGVyLCB0aGFua3MhCgpCZXN0IHJlZ2FyZHMsCgpUaG9tYXMgUGV0YXp6b25pCi0tIApU
aG9tYXMgUGV0YXp6b25pLCBjby1vd25lciBhbmQgQ0VPLCBCb290bGluCkVtYmVkZGVkIExpbnV4
IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWluaW5nCmh0dHBzOi8vYm9vdGxpbi5jb20K
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290
IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxk
cm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
