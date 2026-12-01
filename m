Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97257606A322
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tw0S75KT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D96380E45;
	Tue,  1 Dec 2026 18:37:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDucThjXf8bc; Tue,  1 Dec 2026 18:37:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E975810DA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796150228;
	b=pN9mEppdn0/Du49vhsd7M5zxipQumTUzzk2PJ1Ct7Q1b71/ozSeGzRWnD21GuzWyvCSF
	 nTzTeiESuCZb/DaKe9VhkZxn6LYX6sc5oAcWmtd6+FMvJMg8ovL8dYlbWQpCOndo4n0dl
	 8//YzEznJBU1uGYKq4B8ztuuZIrReHPfQADCMmc6G4o8b2R1ocnHZ3l9yfh/SjmuscOpl
	 75kdbOxhtYG+Ik5G7lT55pott9OCWjberIWlhb/V9AafQhkLZ58tscahyeAhqe+lq+iQu
	 2Wx+RduxRD83tw1Qrk1nfSG8ZKLpoSz46jkN96qFhyLOxKo0/d4Z6IU3WKQgUiFUn8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796150228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Cc:Message-ID:References:MIME-Version:Content-Disposition:
	 In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5LABzHiOQL096BgrrQfLCBT2ksyxAoTBIzYHRp0imvQ=;
	b=oJVGkW5TAOZ21OEMz15nVAh76TvNw2jrUJrfgUQ6allUAT+ZGCQ3V23BtWnpjUGsW4T/
	 iHXTP80xvCoIb31+OWdZII3GJbCAqo3wPxEUXsZPT2mlyEpLNfe3EZpC5VBpUxLEzlkKH
	 xg8ZD2WNMabAGAxi7j3uuVHpp1Sk4gUEtVEJkQ5FdTWhbewuUxwIWDVsSz38s7rBpBy8c
	 touGSyCHwWXOagslmftHOTdKdyvOTMDKiFPGmIWT1yxnBk/b5aWniHafaeVGu8UYAKBV1
	 cT3ZunTS5GumDuB9+K8EDbcPArxiw/VcJiI1QLyJL5cFowA5QqpIvPxejCJtjRwaFtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796150228;
	bh=5LABzHiOQL096BgrrQfLCBT2ksyxAoTBIzYHRp0imvQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Tw0S75KTqS69I+x+qKXIpg3+i6DE2pU6+SkYgkuCaYz3nPRxqxHp2OhxMyTmxaSKf
	 tI6Quoq1yH5AjTLbutkQIwd0fW4aXs5by5rQ3+gAyxVjBX8f2uTwUkF2/argNqQUHA
	 k+CNZBTE2KxrYah13xdGlA37u4LcCcgzqEkwhAaFkwFVVXSwJzDDI81LPRSEOYfdLE
	 fEhAfTO+mPJSkQDrNXpzFxfzTrN1YKTMUMIDjDjElMPHx5FT/ypQATSgn8EnYHnRIa
	 6n4PEDABhajdSYe135wKEdeJHmQxIl2Areh+k2myAoK76O62/KVNfsaXy5Wk26pYT2
	 IJlw5M9ad43qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E975810DA;
	Tue,  1 Dec 2026 18:37:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E7C0B472
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D9054406BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVI28QdhkfgC for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:37:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E81B44057C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E81B44057C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:37:05 +0000 (UTC)
Received: from L30177.local (unknown [78.241.214.214])
 (Authenticated sender: vjardin@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 53B005FFB4;
 Tue,  1 Dec 2026 19:37:02 +0100 (CET)
Date: Tue, 1 Dec 2026 19:37:00 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org
Message-ID: <aw8TzEH6fbJtz_iO@L30177.local>
References: <20261201173330.2841118-1-maxime@leroys.fr>
 <20261201173330.2841118-2-maxime@leroys.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201173330.2841118-2-maxime@leroys.fr>
Subject: Re: [Buildroot] [PATCH 2/2] package/grout: add optional systemd
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Vincent Jardin via buildroot <buildroot@buildroot.org>
Reply-To: Vincent Jardin <vjardin@free.fr>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IE1heGltZSwKCkxlIDAxLzEyLzI2IDE4OjMzLCBNYXhpbWUgTGVyb3kgYSDDqWNy
aXQgOgo+IFdoZW4gc3lzdGVtZC5wYyBpcyBmb3VuZCwgZ3JvdXQgaW5zdGFsbHMgZ3JvdXQuc2Vy
dmljZSBhbmQsIGlmIHRoZSBGUlIKPiBwbHVnaW4gaXMgYnVpbHQsIGEgZHJvcC1pbiBmb3IgZnJy
LnNlcnZpY2UgKGZyci5zZXJ2aWNlLmQvZ3JvdXQuY29uZikKPiBpbiBzeXN0ZW1kc3lzdGVtdW5p
dGRpci4gV2hldGhlciB0aGVzZSBmaWxlcyBhcmUgaW5zdGFsbGVkIGRlcGVuZHMgb24KPiB3aGV0
aGVyIHN5c3RlbWQgaGFwcGVucyB0byBiZSBidWlsdCBiZWZvcmUgZ3JvdXQuCj4gCj4gQWRkIHN5
c3RlbWQgdG8gdGhlIGRlcGVuZGVuY2llcyB3aGVuIGl0IGlzIGVuYWJsZWQsIHNvIHRoYXQgdGhl
IHVuaXQKPiBmaWxlcyBhcmUgYWx3YXlzIGluc3RhbGxlZC4KPiAKPiBGaXhlczogYzNmN2YwNzBl
NmE4ICgicGFja2FnZS9ncm91dDogYnVtcCB0byAwLjE0LjIgdmVyc2lvbiIpCj4gU2lnbmVkLW9m
Zi1ieTogTWF4aW1lIExlcm95IDxtYXhpbWVAbGVyb3lzLmZyPgo+IC0tLQo+IFRlc3RlZCB3aXRo
IHRlc3QtcGtnOgo+ICAgQlIyX1BFUl9QQUNLQUdFX0RJUkVDVE9SSUVTPXkKPiAgIEJSMl9QQUNL
QUdFX0RQREs9eQo+ICAgQlIyX1BBQ0tBR0VfR1JPVVQ9eQo+ICAgQlIyX0lOSVRfU1lTVEVNRD15
Cj4gICBCUjJfUEFDS0FHRV9TWVNURU1EPXkKPiAKPiB3aXRob3V0IHRoaXMgcGF0Y2g6IGh0dHBz
Oi8vZ2l0bGFiLmNvbS9tYXhpbWUtbGVyb3kvYnVpbGRyb290Ly0vcGlwZWxpbmVzLzMxMzc5MDI0
NjQKPiB3aXRoIHRoaXMgcGF0Y2g6ICAgIGh0dHBzOi8vZ2l0bGFiLmNvbS9tYXhpbWUtbGVyb3kv
YnVpbGRyb290Ly0vcGlwZWxpbmVzLzMxMzc5MDI4OTIKCk5pY2Ugd2F5IHRvIGNvbW1lbnQgdGhp
cyBjb21taXQgOykKCj4gT24gYm90aCBib290bGluLXg4Ni02NC1nbGliYyBhbmQgYXJtLWFhcmNo
NjQsIHBhY2thZ2VzLWZpbGUtbGlzdC50eHQKPiBzaG93cyB0aGF0IHRoZSBmb2xsb3dpbmcgZmls
ZXMgYXJlIG9ubHkgaW5zdGFsbGVkIHdpdGggdGhpcyBwYXRjaDoKPiAgIC9ldGMvZGVmYXVsdC9n
cm91dAo+ICAgL2V0Yy9ncm91dC5pbml0Cj4gICAvdXNyL2xpYi9zeXN0ZW1kL3N5c3RlbS9ncm91
dC5zZXJ2aWNlCj4gCj4gIHBhY2thZ2UvZ3JvdXQvZ3JvdXQubWsgfCA0ICsrKysKPiAgMSBmaWxl
IGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKUmV2ZWl3ZWQtYnk6IFZpbmNlbnQgSmFyZGluIDx2
amFyZGluQGZyZWUuZnI+Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0
cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
