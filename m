Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6C1606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dve6ikpE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 883F0406E1;
	Fri,  1 Jan 2027 23:27:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3qAC9GQvTQvz; Fri,  1 Jan 2027 23:27:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A06C0406ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798846029;
	b=c071MQUqUucx0uMQ7lFcwqXdOHuoPqSoxNM8rxwoWea24cFKV/MJ+5uQ+uVgkKJXfkCr
	 IPF+O2tLzoHHlO49fMcgqca8RtmoclTf3LU6XVqe4EYhg9Y2p8X/6DGfDyNUwCB7FDDDI
	 QNntINuHErCqc95iQDRWqJo7tAy3WtsCjj7CnzK3PlBqQAanTxJORvieRcw5tEFLCK5Ux
	 adftbmbmE4cqmS1sUkC50DG9/PeJejm1jCx9vu6Sdu3KTIbVNIRWQm04x/Pkda+APz0np
	 Vv22Aj1Yeq49udFL88hNKTTWgs1epXU2QrGq6McXNL3iorR7XcCoEbjF0VuqeraW1mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846029;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JiqWEkeZkckdn86Q+wTbq3EWOo3OObuD3m6BAguRRxo=;
	b=pMU4ktJcwAJ2I4nb9h4IBhLgcTWRnpNKYlPRoDGORPGltMJcep4Ab2cIDF8pRBUZ2XhD
	 HVj00yYeUnaxdrT0pvEUGdLj5c8QUuLDUrYBMpuMzhqjZi5phwLTECuyQqr0wJveVvgOK
	 iIl2IXimgPptrNPLRAaZCP4icJQETpHbHpfRTqXdDGGIm7UiJSWvZ+K+g76+30cpZ2uPn
	 PT/dJXKrbBS0884Dcx8yc76Yth9NHE7XXr67Os82jXfb3ylfE3RNq4QsyxETbXvYwMa3O
	 QeZ0niBEN0mKKdvU2BIUthidwFEkx7y27U20BdUarxWq4jOX0uDe5ZL5pzV3/XP4GeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798846029;
	bh=JiqWEkeZkckdn86Q+wTbq3EWOo3OObuD3m6BAguRRxo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Dve6ikpEsQJF3Ably7BdjOrJ4cOZU/0SNAfBOOp0HqxEadpIgLYv7GTte9WDC9B7C
	 S8VENNLswXND/cE/4EdQt4xS+hV8XcRZLMeTSUUhvYwTweAyCLDnP0ZURr/LQy2Tkv
	 h/X/l7g6Do/Ztz/LLQhg8uxbI67hwQrAFmMsPP1WBushJ0rp/Of+3U7ZH0VUTiRYOp
	 A916RiJeEDbg+zG+QIZqJFDsBg8t6XH+38CXj/GKRu4YqTs8Pi636ZAXnEqqaQJqAn
	 LI6YhJqp2gmT4leNhOEyyt3EZCmXsCaq8E+vfzDY500lyFpRLsy1xQmR7Lwr/jhpbg
	 g42yJX0oc9V9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A06C0406ED;
	Fri,  1 Jan 2027 23:27:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ABAE960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:27:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 580D780BB0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:27:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hm8Y3dn3CQ_c for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 559A980BAA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 559A980BAA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:27:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6B2C01A03D6;
 Fri,  1 Jan 2027 23:27:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 39271608D0;
 Fri,  1 Jan 2027 23:27:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9717A11550051; Sat, 02 Jan 2027 00:27:03 +0100 (CET)
Date: Sat, 2 Jan 2027 00:27:02 +0100
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org, Francois Perrad <francois.perrad.86@gmail.com>,
 =?utf-8?B?SsOpcsO0bWU=?= Pouiller <jezz@sysmic.org>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>
Message-ID: <azg2QADclhi9ripC@windsurf>
References: <20261106163355.833305-1-thomas.perale@mind.be>
 <20261106163355.833305-3-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106163355.833305-3-thomas.perale@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/3] package/mariadb: fix build with
 LibreSSL and GCC14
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMDYsIDIwMjYgYXQgMDU6MzM6NTVQTSArMDEwMCwgVGhvbWFzIFBlcmFsZSB2
aWEgYnVpbGRyb290IHdyb3RlOgo+IFRoZSB1cHN0cmVhbSBjb21taXQgWzFdIGNoYW5nZWQgdGhl
IGZ1bmN0aW9uIHNpZ25hdHVyZSBvZiB0aGUKPiBDUllQVE9fc2V0X21lbV9mdW5jdGlvbnMgZnVu
Y3Rpb24uIFRoaXMgaGFzIGJlZW4gaW50cm9kdWNlZCBpbiBidWlsZHJvb3QKPiBjb21taXQgWzJd
Lgo+IAo+IEFzIGEgY29uc2VxdWVuY2UgYnVpbGRpbmcgTWFyaWFEQiB3aXRoIExpYnJlU1NMIHJl
c3VsdGVkIGluIHRoZQo+IGZvbGxvd2luZyBlcnJvcjoKPiAKPiBgYGAKPiAuLi4vYnVpbGRyb290
L291dHB1dC9idWlsZC9tYXJpYWRiLTEwLjExLjE4L215c3lzX3NzbC9vcGVuc3NsLmM6Nzk6NDU6
IGVycm9yOiBwYXNzaW5nIGFyZ3VtZW50IDIgb2Yg4oCYQ1JZUFRPX3NldF9tZW1fZnVuY3Rpb25z
4oCZIGZyb20gaW5jb21wYXRpYmxlIHBvaW50ZXIgdHlwZSBbLVdpbmNvbXBhdGlibGUtcG9pbnRl
ci10eXBlc10KPiAgICA3OSB8ICAgaWYgKCFDUllQVE9fc2V0X21lbV9mdW5jdGlvbnMoY29jX21h
bGxvYywgY29jX3JlYWxsb2MsIGNvY19mcmVlKSkKPiAgICAgICB8ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn5+fn5+fn4KPiAgICAgICB8ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfAo+ICAgICAgIHwgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2b2lkICogKCopKHZvaWQgKiwgc2l6
ZV90KSB7YWthIHZvaWQgKiAoKikodm9pZCAqLCBsb25nIHVuc2lnbmVkIGludCl9Cj4gYGBgCj4g
Cj4gVGhpcyBjYW4gYmUgcmVwcm9kdWNlZCB3aXRoIHRoZSBmb2xsb3dpbmcgZGVmY29uZmlnOgo+
IAo+IGBgYAo+IEJSMl9UT09MQ0hBSU5fRVhURVJOQUw9eQo+IEJSMl9UT09MQ0hBSU5fRVhURVJO
QUxfQk9PVExJTj15Cj4gQlIyX1BBQ0tBR0VfTElCUkVTU0w9eQo+IEJSMl9QQUNLQUdFX01BUklB
REI9eQo+IEJSMl9QQUNLQUdFX01BUklBREJfU0VSVkVSPXkKPiBgYGAKPiAKPiBUaGlzIGNvbW1p
dHMgYWRkcyB0aGUgdXBzdHJlYW0gcGF0Y2ggWzNdIGluIHRoZSAnMTAuMTEnIHN0YWJsZSBicmFu
Y2guCj4gSXQgd2lsbCBiZSBpbmNsdWRlZCBpbiB0aGUgbmV4dCByZWxlYXNlIE1hcmlhREIgcmVs
ZWFzZSB2MTAuMTEuMjAuIEl0Cj4gZG9lc24ndCBleHBsaWNpdGVseSBhZGRyZXNzIHRoZSBMaWJy
ZVNTTCBpc3N1ZSBidXQgZml4IGl0IGFzIGEgc2lkZQo+IGVmZmVjdCBzaW5jZSBpdCByZW1vdmVz
IGBteXN5c19zc2wvb3BlbnNzbC5jYC4KPiAKPiBUbyBhbHNvIGFkZHJlc3MgdGhlIGZ1dHVyZSBz
dXBwb3J0IGZvciBsaWJvcGVuc3NsIHY0IGluIEJ1aWxkcm9vdCB0aGUKPiBwYXRjaCBpcyBrZXB0
IGFzIGlzIGFuZCBub3QgcmUtd29ya2VkLgo+IAo+IFsxXSBodHRwczovL2dpdGh1Yi5jb20vbGli
cmVzc2wvb3BlbmJzZC9jb21taXQvOTE3NWM2OTAyYThlMTQ1Y2EyMzkwM2Q2MDU3NmY5MGViMDcz
ZDQ2MAo+IFsyXSBkNmEzZjcwYmVlIHBhY2thZ2UvbGlicmVzc2w6IHNlY3VyaXR5IGJ1bXAgdmVy
c2lvbiB0byA0LjMuMgo+IFszXSBodHRwczovL2dpdGh1Yi5jb20vTWFyaWFEQi9zZXJ2ZXIvY29t
bWl0L2ZiNjQxYjBjZDE4MTBlN2QxNDhkNmI0ZDcwZjkxNWMwNmMyYzBmOWUKPiAKPiBGaXhlczog
ZDZhM2Y3MGJlZSBwYWNrYWdlL2xpYnJlc3NsOiBzZWN1cml0eSBidW1wIHZlcnNpb24gdG8gNC4z
LjIKPiBTaWduZWQtb2ZmLWJ5OiBUaG9tYXMgUGVyYWxlIDx0aG9tYXMucGVyYWxlQG1pbmQuYmU+
CgpBcHBsaWVkIHRvIG1hc3RlciwgdGhhbmtzIQoKQmVzdCByZWdhcmRzLAoKVGhvbWFzIFBldGF6
em9uaQotLSAKVGhvbWFzIFBldGF6em9uaSwgY28tb3duZXIgYW5kIENFTywgQm9vdGxpbgpFbWJl
ZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nIGFuZCB0cmFpbmluZwpodHRwczovL2Jv
b3RsaW4uY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
