Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144E8606A682
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TCm2bUrs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=i+ExvTHU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF6B881E97;
	Thu, 10 Dec 2026 16:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_8-TQxyCAti; Thu, 10 Dec 2026 16:42:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4E4181E8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920955;
	b=NvxAENIV9tbu0jDkP8qTQUmmMGdpXDrEyJQasEO9+YW00iWXr++xnMTOb9tbHwz7GXFa
	 ZRk0tnPYwGweJ1gQ1dQCyKOZrnyXHReEUAPidNYEuCdoiK3tccbHWytBTjrRTWQAyLTvg
	 vc3eOSyxWcYZtLawFrPqZUFlp64DxR5ngUxG134nTG6TBFdR1W1NmMp3aWJCAbI8YyjD7
	 En50brHUfG1ycL/T2OSAGn1/JoeEU7kesap00d+vIRXs/vU18vGxtK1jQwSa2Hujnf00y
	 n4QtFgB/oyBS67ZWwvGK6LNqp8MN1S/4CcO4SS98HCgM9DQnc8Dx3nwyyF5h24Ab4cA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=sB8V883kg9mXaRkKxXOT1yjb8T0MaJcA5X9030PUdFw=;
	b=tLgMzsaY81BRa36t79ssCWRk3L4ib3AC7q8qmC21QvZIpDTIAgIlLiuYc75ZcFU2VstL
	 1tYQBRE/irgrtZy4P6Pxqn+6yJqG04aN7j3jQCZwfl7aIaHhCTQlHW7Z8P7NrzB2+czHL
	 AXT7w8G45BuxwXxEATErs557cf8yzgmBx8zGVzKesHCgDoG/fFQForur7pCHHjJbeuWgj
	 mkcCL2DqlM7SvVVbGzvND50oZWb9mhB/u3eVomCMaNnQGQLWlC5MXigcsCUNuRFt3P/I+
	 nA6kOmZtLVumYmQrDGntUxAPSvuUcIn3ZYbk0LznE+9M4UTtrEdY4dsMSQvmR1tGkfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796920954;
	bh=sB8V883kg9mXaRkKxXOT1yjb8T0MaJcA5X9030PUdFw=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TCm2bUrsdEYZ58xZlmXbtR0hIK5tXd8ysJEDFL4+hmgDIwsAJpJ0b0zL7DvO73IGs
	 PQOSsIxvQbUObgcL8zvRICA6aGfXYTbHVi+W7QzQquRUWFE5lbwwx78WundTIMT97Z
	 V2fQEMjpwgYm0YeCjkDx8G8VwO3Y9j54PTXyrWJ6JAW8eiTGbZLGqSS4O6285566b7
	 A8EkE14K65PlgSV+kwpIRbmePjeACnHerGcYEkuk2cfq3jDB4v4VrU1sqTyWccPOpK
	 inoZXzpKQRMhHXMpxl4N+5ynGhfy6ii2QcBpY47dBi5kC8t4qyWKP9oq4scjIUU/Jz
	 pb0Stt2f1ktjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4E4181E8F;
	Thu, 10 Dec 2026 16:42:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B13D8372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:42:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9691440C8B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:42:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o6L6OM_vfXHY for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A7D140C85
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=i+ExvTHU
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1A7D140C85
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:42:30 +0000 (UTC)
Received: from [192.168.1.4] ([95.249.253.35]) by Aruba SMTP with ESMTPSA
 id bhDwxBithFYYXbhDwx54x5; Thu, 10 Dec 2026 17:42:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796920948; bh=uRWLiS1Ee9iz8Nm+A6hsx2VDuK0GXCN6QgmipXctj/I=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=i+ExvTHUJjx3D9aGGlHDTz32j0yw0oZ5i5fL+128UDFpAI6tYbRDr5JCjTpypAZGF
 7pr7skImjvQbbiDwdNZPw7ghM3h1dKGpJVIu8nn7nH1EPNE0GzkYq0eP04eqi7Ca65
 PaFufhQNVocBvgtZ8NUCuQ/ZWkFyDzTiucJJlm1RA4rTM0v0SK6mnSYR04GyK1W+0m
 gRaRfAYa8mU955JCdx/3sXkGK7qtX9ogAU0ferwgcbRwpG6lxo1i94hliBi28E5rKk
 I4L24OywYSmU6XEznVmvT20vhZav68SOdWLFoW3THWBkWuqs7AU0JJVNLbR1bAEmIa
 ShJzOHKv6wOwA==
Message-ID: <b7a89aee-a92b-42ee-9a80-2aa0d6c42daa@benettiengineering.com>
Date: Thu, 10 Dec 2026 17:42:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20260204192854.1471862-1-bernd@kuhls.net>
 <20261210161520.1594200-1-giulio.benetti@benettiengineering.com>
 <17135cc0-2a1a-42df-b2c9-e82ca5082689@gmx.de>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <17135cc0-2a1a-42df-b2c9-e82ca5082689@gmx.de>
X-CMAE-Envelope: MS4xfBvKGl9mla8BtfC3LSG9viovnB6wsq34LdL9UbHSv2FuSGyj4QipK6x9ffz2YMiQHtnIPmHnMDghlbaiYJ1wnJHCtm9ku+gSbL5+iyLIsEOgMLXzzkp7
 9R2ioquZ4Gjkh8pqrh8iVFZM+LW+5DaLKNx0SYxxzMYSiOpHBriugb3TFbWjZSOHHAFkMbkvwrm4dNY6B1jhGUllpG8IWxlocZvqc0Yllq7ns701FLdW/hEG
 ULySPxFaJ7Qyzfaf/4DVvAz1eiAc+RZ0MvwxBmSSlTExcDaVcEe70Kj0KgJKL130D+AUBLC9oS0VRlEld2K3Fg==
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmlvbmEsCgpPbiAxMi8xMC8yNiAxNzozOCwgRmlvbmEgS2x1dGUgd3JvdGU6Cj4gQW0gMTAu
MTIuMjYgdW0gMTc6MTUgc2NocmllYiBHaXVsaW8gQmVuZXR0aToKPj4gSGkgQmVybmQsCj4+Cj4+
IE9uIDA0LzAyLzI2LCBCZXJuZCBLdWhscyB3cm90ZToKPj4+ICstY21ha2VfbWluaW11bV9yZXF1
aXJlZChWRVJTSU9OIDIuNikKPj4+ICsrY21ha2VfbWluaW11bV9yZXF1aXJlZChWRVJTSU9OIDMu
MjApCj4+Cj4+IEJ1aWxkcm9vdCBhY2NlcHRzIGEgaG9zdCBDTWFrZSA+PSAzLjE4IGJ5IGRlZmF1
bHQKPj4gKEJSMl9IT1NUX0NNQUtFX0FUX0xFQVNUIGRlZmF1bHRzIHRvICIzLjE4IiksIHNvIHdp
dGggYSBzeXN0ZW0gY21ha2UKPj4gMy4xOCBvciAzLjE5IGhvc3QtY21ha2Ugd291bGQgbm90IGJl
IGJ1aWx0IGFuZCBjb25maWd1cmUgd291bGQgZmFpbCBvbgo+PiB0aGlzIGxpbmUuCj4+Cj4+IEVp
dGhlcjoKPj4gLSBhZGQgInNlbGVjdCBCUjJfSE9TVF9DTUFLRV9BVF9MRUFTVF8zXzIwIiB0byBw
YWNrYWdlL25lMTAvQ29uZmlnLmluLCBvcgo+PiAtIHNpbmNlIHRoaXMgaXMgYSBwYXJ0aWFsIGJh
Y2twb3J0IGFueXdheSwgdXNlIGEgbG93ZXIgdmVyc2lvbiAoZS5nLgo+PiDCoMKgIDMuMTAsIGVu
b3VnaCBmb3IgQ01ha2UgNCksIHdoaWNoIGF2b2lkcyBmb3JjaW5nIGhvc3QtY21ha2UuCj4+Cj4+
IEknZCBnbyBmb3IgdGhlIHNlY29uZCBvcHRpb24uCj4+Cj4+IEkndmUgYnVpbGQtdGVzdGVkIG9u
IGN1cnJlbnQgbWFzdGVyIGluIHRoZSBCdWlsZHJvb3QgQ0kgZG9ja2VyIGltYWdlLAo+PiBhYXJj
aDY0IGdsaWJjLCB3aXRoIHRoZSBzeXN0ZW0gY21ha2UgaGlkZGVuIHNvIEJ1aWxkcm9vdCBidWls
ZHMKPj4gaG9zdC1jbWFrZSA0LjQuNDoKPj4KPj4gLSBtYXN0ZXI6IGZhaWxzIHdpdGggIkNvbXBh
dGliaWxpdHkgd2l0aCBDTWFrZSA8IDMuNSBoYXMgYmVlbiByZW1vdmVkCj4+IMKgwqAgZnJvbSBD
TWFrZS4iCj4+IC0gd2l0aCB5b3VyIHBhdGNoICgzLjIwKTogYnVpbGRzLCBsaWJORTEwLnNvIGlz
IGluc3RhbGxlZAo+PiAtIHdpdGggeW91ciBwYXRjaCBjaGFuZ2VkIHRvIDMuMTA6IGJ1aWxkcyBh
cyB3ZWxsCj4+Cj4+PiArVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS9wcm9qZWN0TmUxMC9O
ZTEwL3B1bGwvMjk2Cj4+Cj4+IE5vdGUgdGhhdCB0aGUgUFIgaXMgc3RpbGwgb3Blbiwgc28gaXQg
d291bGQgYmUgbmljZSB0byBzYXkgIm5vdCBtZXJnZWQKPj4geWV0IiBoZXJlLgo+IFRoYXQgaXMg
bm90IHNvbWV0aGluZyB3ZSBkby4gRm9yIGFuIG9wZW4gUFIgbGlua2luZyB0aGUgUFIgaXMgZXhh
Y3RseSAKPiB0aGUgcmlnaHQgdGhpbmcgdG8gZG8sIGlmIHRoZSBQUiBoYWQgYmVlbiBtZXJnZWQg
dGhlIGNvbW1pdCBvbiB0aGUgCj4gZGVmYXVsdCBicmFuY2ggc2hvdWxkIGJlIGxpbmtlZCBpbnN0
ZWFkIGFuZCAqbm90KiB0aGUgUFIuCgpQYXJkb24sIEkndmUgbWlzc2VkIHRoYXQgbGluZSBiZWZv
cmUgc2VuZGluZy4KClRoYW5rcyBmb3IgcG9pbnRpbmcKCkJlc3QgcmVnYXJkcywKR2l1bGlvCgo+
IEJlc3QgcmVnYXJkcywKPiBGaW9uYQo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
