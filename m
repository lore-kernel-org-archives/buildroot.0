Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C74606A33C
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 14:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mXk1/ioV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D50D4054F;
	Wed,  9 Dec 2026 14:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fdnVKjExUQV8; Wed,  9 Dec 2026 14:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E5464052E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826528;
	b=Ov+FGL+H/X0I77mnyZu9/tJ0PnerlpdBRcw3HA/74d8envHW4INeJNR1+jVoRApoupMC
	 h8fdqRzd0phgvJOVcosapr8K75oFpLAYz2LoYgkTQ2gpe8T8TID6tg/m1IH9wrhRqHbR4
	 6lucwtw7RPkeIyN+Dw3gOAg13eDxTCBPNZLF6VQiIVsgeaHjr6QB5jqGNFLNfNWxZ1/Gt
	 aghmv6pudbHPsBAGVryWpNpuRJsChce+dJ3l/rlSe5JPzCZH51Vt1a+Dm9PjHiyKCx8DD
	 pxTmXj+IbVhlii6vo636oeBnwZB3EWIMBUO6MYVV4wbw/TaJoVsbQI0YWytcH5weYmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:In-Reply-To:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=GHP7gZTX4Mcy5gJlFf6BNH++xmMEPwlmJrf1c9t5hHQ=;
	b=ePaCGJKD7wZ5t9vfBj363oP/sC996JWZiOGk0N0obS+1bMRntneBMUl2xlPFSj6t1AZ9
	 3T6fizAV/FdojM7mLZQW5xeHS7CIjYPzhlKaXtUWKob0rZzSc9MC5ZAdYqgVRZ9XNTHfS
	 msJali3oESy1yqmPLdBtFmQOcupbiPGx4r3nh76z+CbAJ2XTNXv3acXI2YTHaJke+btLy
	 Te8MYd15wb8Cg6DXtaft7aLSxh98WNpTi3MnPJby0p7yL3Duw3/+Ibs4AxIknvgzZZmTt
	 rW/IB4EDYuM9WC0lnrxlRJdlVW0fGA1DnSHynTFnE9u5661nakUdFcXaJVGVfv4asZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796826528;
	bh=GHP7gZTX4Mcy5gJlFf6BNH++xmMEPwlmJrf1c9t5hHQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mXk1/ioVL/Y77J0cUx/hsM93AxKc4LMqt8H2JIuBb0uCrJrnTE7el3k30uW8jukq/
	 iPJwoX917sBPKqHESTZe/t2fHk8G5f/Ns3jlw+48KC6BS8wcyxEBMeDYxNjAEYI5cW
	 ym5XT5JHu4cejs2yd1h8RUbBrba+kQTxeEakRzRhi+/VqxkBjDoVSANqDEqSGxstz1
	 knI1sKCvHssOVmsG4gJKpw043q41ifCC6G3Ocvp9MRqY0BEqdS/eiv9V9iGWbLYuci
	 VeKcVz12hcpuUENAQILoeohTVDVFCn/mEA5/kwyW5sRLoTkewaeuy2DH5Lu4wyOezC
	 rg+LcryhHSSOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E5464052E;
	Wed,  9 Dec 2026 14:28:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 242F4317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 218054052E
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7gd6XcLowQC for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 14:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBD364052D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=kory.maincent@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DBD364052D
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:28:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CD86FC08C9F;
 Wed,  9 Dec 2026 14:28:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B14C9601DE;
 Wed,  9 Dec 2026 14:28:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5D3AE11ED19CA; Wed, 09 Dec 2026 15:28:35 +0100 (CET)
Message-ID: <d15bd1de-27b8-4cff-833e-c1942fa69776@bootlin.com>
Date: Wed, 9 Dec 2026 15:28:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Vincent Jardin <vjardin@free.fr>, Romain Naour <romain.naour@smile.fr>,
 arnout@rnout.be, buildroot@buildroot.org
References: <20261003210614.1376879-1-alexander.sverdlin@gmail.com>
 <atUeDroTYvzii7To@windsurf>
Content-Language: en-US
In-Reply-To: <atUeDroTYvzii7To@windsurf>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] boot/uboot: support custom DTS with
 CONFIG_OF_UPSTREAM
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Kory Maincent via buildroot <buildroot@buildroot.org>
Reply-To: Kory Maincent <kory.maincent@bootlin.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMC8xOC8yNiAyMTozMiwgVGhvbWFzIFBldGF6em9uaSB2aWEgYnVpbGRyb290IHdyb3Rl
Ogo+IE9uIFNhdCwgT2N0IDAzLCAyMDI2IGF0IDExOjA2OjEyUE0gKzAyMDAsIEFsZXhhbmRlciBT
dmVyZGxpbiB3cm90ZToKPj4gU2luY2UgVS1Cb290IDIwMjQuMDcsIGJvYXJkcyB3aXRoIENPTkZJ
R19PRl9VUFNUUkVBTSBidWlsZCB0aGVpciBkZXZpY2UKPj4gdHJlZXMgZnJvbSBkdHMvdXBzdHJl
YW0vc3JjLzxhcmNoPi88dmVuZG9yPi8gaW5zdGVhZCBvZiBhcmNoLzxhcmNoPi9kdHMvLAo+PiBz
byB0aGUgZmlsZXMgY29waWVkIGJ5IEJSMl9UQVJHRVRfVUJPT1RfQ1VTVE9NX0RUU19QQVRIIHdl
cmUgbWlzcGxhY2VkLgo+Pgo+PiBEZXJpdmUgdGhlIGRlc3RpbmF0aW9uIGZyb20gdGhlIFUtQm9v
dCBjb25maWd1cmF0aW9uLCBpbmNsdWRpbmcgdGhlIHZlbmRvcgo+PiBzdWItZGlyZWN0b3J5IHRh
a2VuIGZyb20gQ09ORklHX0RFRkFVTFRfREVWSUNFX1RSRUUuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6
IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQGdtYWlsLmNvbT4KPiAKPiBU
aGFua3MgZm9yIHRoZSBwYXRjaC4gSG93ZXZlciwgSSBkb24ndCByZWFsbHkgdW5kZXJzdGFuZCB0
aGUKPiB1c2UtY2FzZS4gSWYgeW91ciBib2FyZCBEVCBpcyBub3QgaW4gdGhlIHVwc3RyZWFtIExp
bnV4IGtlcm5lbCwgd2h5Cj4gd291bGQgeW91IGVuYWJsZSBDT05GSUdfT0ZfVVBTVFJFQU0gaW4g
dGhlIGZpcnN0IHBsYWNlPwo+IAo+IFRoZSB3aG9sZSBwb2ludCBvZiBDT05GSUdfT0ZfVVBTVFJF
QU09eSBpcyB0byB0ZWxsIFUtQm9vdCAidXNlIHRoZSBEVAo+IGZyb20gdGhlIHVwc3RyZWFtIGtl
cm5lbCIuIEJ1dCBpZiB5b3UgaGF2ZSB0byBjb3B5IHlvdXIgb3duIERULCBpdAo+IG1lYW5zIHlv
dXIgYm9hcmQgRFQgaXMgbm90IGluIHVwc3RyZWFtIExpbnV4LiBTbywganVzdCBkaXNhYmxlCj4g
Q09ORklHX09GX1VQU1RSRUFNIGluIHlvdXIgVS1Cb290IGNvbmZpZ3VyYXRpb24sIGFuZCB1c2Ug
dGhlIGV4aXN0aW5nCj4gQlIyX1RBUkdFVF9VQk9PVF9DVVNUT01fRFRTX1BBVEggb3B0aW9uIHRo
YXQgY29waWVzIHRvIGFyY2gvQVJDSC9kdHMvCj4gYW5kIGRvZXMgdGhlIGpvYi4KPiAKPiBDb3Vs
ZCB5b3UgY2xhcmlmeSB3aHkgd2Ugd291bGQgd2FudCB0aGlzIGNoYW5nZT8gSSdtIGtpbmQgb2Yg
bWlzc2luZwo+IHRoZSBwb2ludC4KCQpJIHNlZSBvbmUgcG9pbnQgd2hlcmUgaXQgaXMgdXNlZnVs
LiBJZiB5b3VyIGN1c3RvbSBkZXZpY2V0cmVlIGRlcGVuZHMgb24gCmEgQ1BVIG9yIFNvQyBkZXZp
Y2V0cmVlIHdoaWNoIGlzIGluIHRoZSB1cHN0cmVhbSBkaXJlY3RvcnkuIERvIHlvdSBzZWUgCmFu
eSBvdGhlciBvcHRpb24gdGhhbiB0aGlzIHBhdGNoIHRvIHNvbHZlIHRoaXM/CgpSZWdhcmRzLAot
LSAKS8O2cnkgTWFpbmNlbnQsIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIGtlcm5lbCBlbmdp
bmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWls
ZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1
aWxkcm9vdAo=
