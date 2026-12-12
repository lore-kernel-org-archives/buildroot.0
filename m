Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E83606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 19:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FVK3BgPg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3507F606FD;
	Sat, 12 Dec 2026 19:50:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xlExG8wtsd_Y; Sat, 12 Dec 2026 19:50:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 327B860634
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797105058;
	b=aUuuUhShdHPMUZnlvk4qP5kTKNBXSs6lEccPTAD9Rv59hi8HZfmi/n3cbx7vJtdE+rS6
	 cEt+kM4/Ds+DrilB1vyGpfSNi2JfMZi+iCStf51nvKujdFdp1TASBwZVZooV/DcMidTGM
	 8DcyZWXQVmBqtFY2dEiZ5y8vNzxHmDsCyvz44CsVCnPcIeRH2JqLBBoo4YZ+F7LBWRqa5
	 Kjvk+AQ1AlmmEAVxzZksho0N3vCPh8w0OHvnXfx4mX7zOj/DNqMS7dP+VRy1uhnaeNSU/
	 Dtp4QeHlZMOtgmVQh6/BIIezrU/a4+Lv3vQQ6ndoCj4gEyMOC2mQ7CI/CxAdq27VzJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797105058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Cp9PXJA1G84gvS/LM44DPP1iwM9s8+vKzoRxNhucwLI=;
	b=fqgkvSr/kdEZ/txc0sJWTJc1zjwvwQTsMy51yK6x/tfkCFIk2yXWPNAubYQ9bcj4qDl8
	 XTDNk+SQVG24WFYi5DQrTrxNzRrjtrh/3p3Z+7Y5N8TotLtsiDwfiEr1brjzDxHuxXJnQ
	 THkHKpc5QFHSJ7c5jVzfu8TPiNO+/Y1mTYTCRuL21G3NaOhqCHka2xPWNJGXCq7kZshKk
	 gQqhmM5OI0+yQksdoDQP2DsCVQR734l5lMsunRQc4AxBsokgcmV3bkM0BivVfJUCS5tCD
	 lTIOjCEdcvY8Hjm1MiBN3irx+fGhUHPseUA01me/Cb+ZAD9WrJvHPAnwgazLfaeasuw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797105058;
	bh=Cp9PXJA1G84gvS/LM44DPP1iwM9s8+vKzoRxNhucwLI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FVK3BgPgdT7SXKNBKO47Qnm7KJBb1vcUXtpXWq5E+4iGRw/9tRfTtVOWfUUCrWkFY
	 1ruRZw2gQRdWvf1q9bWa6IbHspSyMYFZZYMIAW7/gEg58V7dNdKZjiZaIxAI5m1ddk
	 G7CBREmM3sPRkqThOqTlGxqKxfoyroecvttQBaf8PMv4uliVvUGgxUcNQIUG7mjG5B
	 dhINSqN9/8Dhg7Us+jgrLI/BvyuZ2BIU1QN5mAw2ziJgAY7u79MvUYOyutjUs6lia+
	 G8YDCPTVLmthbh4WoZEkQV0a9UvbpV2c+8/r5dg7VMsZmF8GsqYLdr2vbPbOCiGjh3
	 L6FqluVS2HgKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 327B860634;
	Sat, 12 Dec 2026 19:50:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 960FE426
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:50:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7BD744004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:50:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cs2MONwGcgpE for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 19:50:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1875C40049
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1875C40049
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:50:52 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8BF782C85057;
 Sat, 12 Dec 2026 20:50:50 +0100 (CET)
Message-ID: <da55292f-d952-4d3f-b499-a248120a3f94@bubu1.eu>
Date: Sat, 12 Dec 2026 20:50:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20260204192854.1471862-1-bernd@kuhls.net>
 <20261210161520.1594200-1-giulio.benetti@benettiengineering.com>
 <17135cc0-2a1a-42df-b2c9-e82ca5082689@gmx.de>
Content-Language: en-US
In-Reply-To: <17135cc0-2a1a-42df-b2c9-e82ca5082689@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: fix cmake 4 compatibility
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTAvMjYgMTc6MzgsIEZpb25hIEtsdXRlIHZpYSBidWlsZHJvb3Qgd3JvdGU6Cj4gQW0g
MTAuMTIuMjYgdW0gMTc6MTUgc2NocmllYiBHaXVsaW8gQmVuZXR0aToKPj4gSGkgQmVybmQsCj4+
Cj4+IE9uIDA0LzAyLzI2LCBCZXJuZCBLdWhscyB3cm90ZToKPj4+ICstY21ha2VfbWluaW11bV9y
ZXF1aXJlZChWRVJTSU9OIDIuNikKPj4+ICsrY21ha2VfbWluaW11bV9yZXF1aXJlZChWRVJTSU9O
IDMuMjApCj4+Cj4+IEJ1aWxkcm9vdCBhY2NlcHRzIGEgaG9zdCBDTWFrZSA+PSAzLjE4IGJ5IGRl
ZmF1bHQKPj4gKEJSMl9IT1NUX0NNQUtFX0FUX0xFQVNUIGRlZmF1bHRzIHRvICIzLjE4IiksIHNv
IHdpdGggYSBzeXN0ZW0gY21ha2UKPj4gMy4xOCBvciAzLjE5IGhvc3QtY21ha2Ugd291bGQgbm90
IGJlIGJ1aWx0IGFuZCBjb25maWd1cmUgd291bGQgZmFpbCBvbgo+PiB0aGlzIGxpbmUuCj4+Cj4+
IEVpdGhlcjoKPj4gLSBhZGQgInNlbGVjdCBCUjJfSE9TVF9DTUFLRV9BVF9MRUFTVF8zXzIwIiB0
byBwYWNrYWdlL25lMTAvQ29uZmlnLmluLCBvcgo+PiAtIHNpbmNlIHRoaXMgaXMgYSBwYXJ0aWFs
IGJhY2twb3J0IGFueXdheSwgdXNlIGEgbG93ZXIgdmVyc2lvbiAoZS5nLgo+PiDCoMKgIDMuMTAs
IGVub3VnaCBmb3IgQ01ha2UgNCksIHdoaWNoIGF2b2lkcyBmb3JjaW5nIGhvc3QtY21ha2UuCj4+
Cj4+IEknZCBnbyBmb3IgdGhlIHNlY29uZCBvcHRpb24uCj4+Cj4+IEkndmUgYnVpbGQtdGVzdGVk
IG9uIGN1cnJlbnQgbWFzdGVyIGluIHRoZSBCdWlsZHJvb3QgQ0kgZG9ja2VyIGltYWdlLAo+PiBh
YXJjaDY0IGdsaWJjLCB3aXRoIHRoZSBzeXN0ZW0gY21ha2UgaGlkZGVuIHNvIEJ1aWxkcm9vdCBi
dWlsZHMKPj4gaG9zdC1jbWFrZSA0LjQuNDoKPj4KPj4gLSBtYXN0ZXI6IGZhaWxzIHdpdGggIkNv
bXBhdGliaWxpdHkgd2l0aCBDTWFrZSA8IDMuNSBoYXMgYmVlbiByZW1vdmVkCj4+IMKgwqAgZnJv
bSBDTWFrZS4iCj4+IC0gd2l0aCB5b3VyIHBhdGNoICgzLjIwKTogYnVpbGRzLCBsaWJORTEwLnNv
IGlzIGluc3RhbGxlZAo+PiAtIHdpdGggeW91ciBwYXRjaCBjaGFuZ2VkIHRvIDMuMTA6IGJ1aWxk
cyBhcyB3ZWxsCj4+Cj4+PiArVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS9wcm9qZWN0TmUx
MC9OZTEwL3B1bGwvMjk2CgooSSdtIG5vdyBsb29raW5nIGF0IHRoaXMgYmVjYXVzZSBzb21lb25l
IGp1c3Qgb3BlbmVkIGFuIGlzc3VlIGFib3V0IApleGFjdGx5IHRoaXMuKQoKVGhpcyBpcyBhbiBv
ZGQgdXBzdHJlYW0gdGFnIHJlZ2FyZGxlc3MuIEl0J3MgaW4gZHJhZnQgc3RhdGUsIGZvciBzb21l
IApyZWFzb24sIHNpbmNlIDIgeWVhcnMuIEl0IGFsc28gYWRkcyBzb21lIHVucmVsYXRlZCBjaGFu
Z2Ugd2l0aG91dCAKZXhwbGFuYXRpb24uIEkgZmVlbCBsaWtlIGV2ZW4gaWYgdXBzdHJlYW0gd2Fz
bid0IGRlYWQsIHRoaXMgd291bGQgaGF2ZSAKdmVyeSBsaXR0bGUgY2hhbmNlIG9mIGdldHRpbmcg
bWVyZ2VkLiBUaGUgcGF0Y2ggZm9vdGVyIGNvcnJlY3RseSBjbGFpbXMgCnRoYXQgdGhpcyBpcyBh
IHBhcnRpYWwgYmFja3BvcnQgYnV0IGF0IHRoYXQgcG9pbnQgaXQgZmVlbHMgYSBiaXQgcmFuZG9t
IAp0byBsaW5rIHRvIHRoYXQuIDpzaHJ1ZzoKCj4+Cj4+IE5vdGUgdGhhdCB0aGUgUFIgaXMgc3Rp
bGwgb3Blbiwgc28gaXQgd291bGQgYmUgbmljZSB0byBzYXkgIm5vdCBtZXJnZWQKPj4geWV0IiBo
ZXJlLgo+IFRoYXQgaXMgbm90IHNvbWV0aGluZyB3ZSBkby4gRm9yIGFuIG9wZW4gUFIgbGlua2lu
ZyB0aGUgUFIgaXMgZXhhY3RseSAKPiB0aGUgcmlnaHQgdGhpbmcgdG8gZG8sIGlmIHRoZSBQUiBo
YWQgYmVlbiBtZXJnZWQgdGhlIGNvbW1pdCBvbiB0aGUgCj4gZGVmYXVsdCBicmFuY2ggc2hvdWxk
IGJlIGxpbmtlZCBpbnN0ZWFkIGFuZCAqbm90KiB0aGUgUFIuCgpBZ3JlZWQsIGJ1dCBpbiB0aGlz
IGNhc2UgSSdtIGFjdHVhbGx5IHRlbXB0ZWQgdG8gYWRkIGEgInN0YWxlIGRyYWZ0IFBSIAppbmNs
dWRpbmcgdW5yZWxhdGVkIGNoYW5nZWQgb24gYSBkZWFkIHVwc3RyZWFtIHByb2plY3QiIG5vdGUg
dG8gdGhlIHRhZy4gCjpEIChPciBtYXliZSBqdXN0IGluIHRoZSBjb21taXQgbWVzc2FnZS4pCgo+
IAo+IEJlc3QgcmVnYXJkcywKPiBGaW9uYQpNYXJjdXMKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RA
YnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5m
by9idWlsZHJvb3QK
