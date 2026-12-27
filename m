Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A8A606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q736CIMq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=j1YInqv/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47A6E40534;
	Sun, 27 Dec 2026 23:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SEJ5FqILSEQq; Sun, 27 Dec 2026 23:05:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 25BB640536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798412759;
	b=BTev4fS7VsQnea2E7B6xvpdBJ5RvdyhEXtiajKCT3nym5DEZltw2gEGRHPVY9e/Nnr8Q
	 cYrCqclQQ7o2UUlSFf0NiwEsyR4zsDZYFW6bS8W+4hj17kBelHB3lV/fmnEYA6RzISH8c
	 7PYjOQ1kr0TfM+rojik02UiMllYG8pLkwdZVlRAMpcJbU1uY7NhwqQLabbJMHToJZmiip
	 oULoGuNx30JYyVZy375fK0WBREKqRObBZF+LiFBjIji5XbGa697dOMOrf+PCs4DNT9ThK
	 1LKnOXcStij/ZOOPNne4Tz4C8rnachzCAomQCd4GQgnQVrGi3FnkpdHMW7fZlkeeBeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798412759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+OxV9jpd1TtokK2ClrmDZ4xG7edsOzqtmfACPGGohWg=;
	b=j9+6EJAO4kUi+g0F2KRBpHrQpvMMKVCP33nCIw0lSfWcshHrLhp8mcgnMxxy0pUhDaii
	 RJ72QeDFgQD+CpL0Ju4t62uPL7PZGG4dZak5fSp7XrEri2te6xZJTfK6qMFNaeou5Ptj5
	 z2JX3ZFjSbXFIXo5ivM9d9ZURxqUsytvcFdTVJluKBfx3EMK7sl4cQ7q+6mY6UYxmpK/L
	 EypKlczzdIxy8oZrJSIEJbLd6ecZv2sO0fQlSZKtZjYkduiwwxR1Oc7zeKXijEZZsZqQv
	 AilDG9Nr4VQnsP8PxTX8qGxSKvw2cepb+p/RnZ95AvdTxw35PJlPODRHv5PMdfXdCTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798412759;
	bh=+OxV9jpd1TtokK2ClrmDZ4xG7edsOzqtmfACPGGohWg=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q736CIMqVWJwK0Drt9wYxw09BpiWCr+Vc4H+ddN/96bSyaT7eJb+1YMHStJg/X11v
	 k3qNRr/g8uo/3Tu52TYsfOXsbsyl4aIJA1b2S0NYWOLW5vWp9GmGrhPpVoZC+/2ldG
	 m+gfe2rYd8B98PdZyrgWPztO+h5257HKEUY/jv7lcpTDTtV/zVFSdZ8Zc+TTB7Yi4e
	 ztZEj2bNopuW/2KbDZrV0xYYk7S6ZWzMD0GPBL/B1z8VdMBy1XyVFjWBByBQMfPlQG
	 7EsYf6w/6T+mdOZISBVoaEEv5j/ufOp6TPXNvKQsKp5gP/BVMq2IsyBoc6RfAuA1WV
	 tT2Czgj1RavdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25BB640536;
	Sun, 27 Dec 2026 23:05:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8529743
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:05:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6AAFB400AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J88dsAdCIxwu for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 32D2440060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=j1YInqv/
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 32D2440060
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:05:55 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38d387cb0a3so1306494eec.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798412754; x=1799017554;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KXxFBN07nPupEe3Y0fhOmHBvqoZRYlGURPAE1cj/S38=;
 b=j1YInqv/UzLpugsUiOZmVNSeW5dvdSrAUtLHEpy1nVRoFBe97E7xA5OybFvwCPSu6S
 iEJwTY7cY7ZrQ0eOaZFwehAqRJjOFvwR7+v8RVqJ/+bo+It8oRpMq9I905SfTXMh6PC6
 aKUr/AiXnsTtJ1tftqDCKnGbT22GLFfei9Vp8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798412754; x=1799017554;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KXxFBN07nPupEe3Y0fhOmHBvqoZRYlGURPAE1cj/S38=;
 b=rX6zKc0j6ajeSN7SYMBcRO5l52Z8W1U5f5loZkw0RUZMNkMXNMl1Mkn7Ck+QrW9q1V
 unsEwSMmOtyu8EXDV33wTw0B+cneQOfCxAGtGNHsadeLowz3xoNyQuKXnZOBC7/8aG+Q
 aHcB/Fq0wzdLlgb0QSn+cljXMBb9eWYyFquP/BnSxGvtoVlK0DqNG01O7edL7/9xdu1K
 eCvcGLTXb/Y0EPMX16ugsmFYnOBtnNXTdlJzojVbaRX315l/f8bEcZSay+ONrTK/Thaw
 MpHQnVV3WpjHErMhzMkzQ4q8N+ctTmPcVf337Z+CG15pOYT4izZbfmJZkrtpFdBTU2uw
 6Jbw==
X-Gm-Message-State: AB4q+uGGRaK7nD/u1GEjsVhMuUvSDks8uBpaD2SHtZQEDYD/2yBKHTNI
 zBJUoQSZhs8vHrzHEa06wjF1fDTZ3bmaatdIZk6PMAI+rERNbt8vc5oaL7KhLrqbTbrF4xiqs9Z
 fBrNKfinizUhqSmCmcdvPpiuLnJP3NybqSFcLQryGKmmVewGTzx7WfHw=
X-Gm-Gg: AZFdTZe/rdBpHRP2YuXFXL3EObjDflOI0O+WRNfFfCXvfI8TFO6s1LbrmKSFOQ4yNTc
 BtPNCKZ5pvzalpSkGfaBu4l/ny7j/Y/PDCYUz2W6rEZscY3+hjfvIqnYrgxC0je14DOe4WGT0jX
 2XFCfItMLzDkZioujkq5u/JHW3QqPp+7X78j1aoSylYlRV6lKqNDy9DADvBRVDeHL8jpGIKRRpu
 sna8+211WXjKyEDqprWFC9Fud0fgyOBuUPOJ8jW2Kg8SFvxL2VZ5XjRBED2WWxEw1WwjsWH+WzV
 R3/+XdZ0rQU70IxucQfxNHI+PcHRPRHkH9R/wwQXaOyro9X2eB2qJRlC0caVj5SPHUePRNynTnK
 e7bfh0KCYfQRi6TYGPSaUUTXvO2to5XUYeeFTIvzxQVaXRlX9OTtBWfUh8SLIWWshWECHxMVCeG
 lQCmfsP1uqfQ==
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id
 5a478bee46e88-38b27addb65mr29367534eec.15.1798412754419; Sun, 27 Dec 2026
 15:05:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <CAOf5uwmmOGSxr7cQ=+u24k3V0ZHTnQ4yX1gpJNFekUm5E5YDmA@mail.gmail.com>
 <azGRNDbIz9m5z7Yt@windsurf>
In-Reply-To: <azGRNDbIz9m5z7Yt@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Mon, 28 Dec 2026 00:05:43 +0100
X-Gm-Features: Aa3M54qDFMF9KGWR9eImNWEr6xrx3Hwt8xWsfVrN9xy5n0zxpwLANkvPYUSRbeU
Message-ID: <CAOf5uwmL9oKuHL5mVWvGmMU2wGjZQ35NB9JyEr5aBGXWVB11MQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzDQoNCk9uIFN1biwgRGVjIDI3LCAyMDI2IGF0IDExOjMy4oCvUE0gVGhvbWFzIFBl
dGF6em9uaQ0KPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOg0KPg0KPiBIZWxs
bywNCj4NCj4gT24gU3VuLCBEZWMgMjcsIDIwMjYgYXQgMDE6NDk6NTJQTSArMDEwMCwgTWljaGFl
bCBOYXp6YXJlbm8gVHJpbWFyY2hpIHdyb3RlOg0KPg0KPiA+IEkgcmFuIGEgdGltaW5nIGNvbXBh
cmlzb24gd2l0aCB0aGUgdHdvIHNpbWlsYXIgaS5NWDhNTiBjb25maWd1cmF0aW9ucw0KPiA+IHRv
IGV2YWx1YXRlIHRoZSBiZW5lZml0IG9mIHNoYXJpbmcgYW4gc3N0YXRlLWNhY2hlIGJldHdlZW4g
Ym9hcmQNCj4gPiB2YXJpYW50cyBpbiBDSS4NCj4NCj4gVGhhbmtzIGEgbG90LCB2ZXJ5IHVzZWZ1
bCBkYXRhIQ0KPg0KPiA+IFJlc3VsdHMgKHdhbGwtY2xvY2sgdGltZSk6DQo+ID4NCj4gPiDilIzi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilKzilIDilIDilIDilIDilIDilIDilIDilIDilIDilKzilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilJANCj4gPiDilIIgICAgICAgICBDb25maWd1cmF0aW9uIC8gc2NlbmFyaW8gICAgICAg
ICDilIIgIFRpbWUgICDilIINCj4gPiBTYXZpbmcgdnMgbm8gc3N0YXRlICAgICAgICAgICAgIOKU
gg0KPiA+IOKUnOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUpA0KPiA+IOKUgiBiYXNlLCBubyBzc3RhdGUtY2FjaGUgICAgICAg
ICAgICAgICAgICAgIOKUgiA0Mm0gMDdzIOKUgg0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAg
ICDigJQg4pSCDQo+ID4g4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkDQo+ID4g4pSCIHBybywgbm8gc3N0YXRlLWNhY2hl
ICAgICAgICAgICAgICAgICAgICAg4pSCIDQ2bSAyMHMg4pSCDQo+ID4gICAgICAgICAgICAgICAg
ICAgICAgICAgIOKAlCDilIINCj4gPiDilJzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilKQNCj4gPiDilIIgcHJvLCBzc3RhdGUt
Y2FjaGUgY29sZCAocG9wdWxhdGVzIGNhY2hlKSDilIIgNDVtIDM0cyDilIIgfjEuNyUgZmFzdGVy
LA0KPiA+IGVmZmVjdGl2ZWx5IG5vIGNvbGQgb3ZlcmhlYWQg4pSCDQo+DQo+IEl0IGRvZXNuJ3Qg
cmVhbGx5IG1ha2Ugc2Vuc2UgdGhhdCBpdCBpcyBmYXN0ZXIgd2l0aCB0aGUgY2FjaGUgZW5hYmxl
ZA0KPiAoYnV0IHVucG9wdWxhdGVkKSwgc28gcGVyaGFwcyB5b3UgbmVlZCB0byBydW46DQo+DQo+
ICAgICAgZWNobyAzID4gL3Byb2Mvc3lzL3ZtL2Ryb3BfY2FjaGVzDQo+DQo+IGJldHdlZW4gcnVu
cz8NCj4NCg0KSSB3YXMgYXdhcmUgYWJvdXQgaXQsIGJ1dCB0aGUgaWRlYSB3YXMgdG8gc2hvdyB0
aGF0IGJhc2ljYWxseSBpcyBub3QNCnNpZ25pZmljYW50IHRoYXQgcGFydA0KDQo+ID4gVGhlIGJh
c2UgYnVpbGQgc2hhcmluZyB0aGUgcHJvIGNhY2hlIHJlc3RvcmVkIDY4IG9mIDc0IHBhY2thZ2Vz
IGZyb20NCj4gPiBjYWNoZSAoOTEuOSUgaGl0IHJhdGUpLiBUaGUgNiBtaXNzZXMgYXJlIGV4cGVj
dGVkIGJlY2F1c2UgdGhlDQo+ID4gY29uZmlndXJhdGlvbnMgZGlmZmVyOg0KPiA+DQo+ID4gLSBs
aW51eDogZGlmZmVyZW50IERUQiBhbmQgQlIyX0xJTlVYX0tFUk5FTF9JTlNUQUxMX1RBUkdFVA0K
PiA+IC0gdWJvb3Q6IGRpZmZlcmVudCBib2FyZCBkZWZjb25maWcNCj4gPiAtIGFybS10cnVzdGVk
LWZpcm13YXJlOiBkZWJ1ZyBvcHRpb24gZGlmZmVycw0KPiA+IC0gaG9zdC11dGlsLWxpbnV4OiBw
cm8gZW5hYmxlcyB0aGUgRVhUMiByb290ZnMgdG9vbGluZyBhbmQgZnVsbCBob3N0DQo+ID4gdXRp
bC1saW51eCBjb25maWd1cmF0aW9uIHdpdGggaG9zdC16bGliOyBiYXNlIHVzZXMgdGhlIG1pbmlt
YWwgVS1Cb290DQo+ID4gY29uZmlndXJhdGlvbg0KPiA+IC0gaG9zdC1tdGQgYW5kIGhvc3QtbHpv
OiBuZWVkZWQgb25seSBieSB0aGUgYmFzZSBVQklGUyByb290ZnMNCj4NCj4gSSdtIGdsYWQgdG8g
c2VlIHRoYXQgaXQgaXMgcG9zc2libGUgdG8gZXhwbGFpbiB3aGF0IGdldHMgcmUtdXNlZCBmcm9t
DQo+IHRoZSBjYWNoZSBhbmQgd2hhdCBkb2Vzbid0LiBJbmRlZWQsIHdoYXQgd29ycmllcyBtZSBh
IGJpdCB3aXRoDQo+IHNzdGF0ZS1jYWNoZSBpcyBmb3IgdGhlIHRoaW5nIHRvIGJlY29tZSBhIGJp
dCAibWFnaWMiOiBzb21ldGltZXMgaXQNCj4gcmUtdXNlcyBleGlzdGluZyBjYWNoZWQgYXJ0ZWZh
Y3RzLCBzb21ldGltZXMgbm90LCB3aXRob3V0IGJlaW5nIGFibGUNCj4gdG8gY2xlYXJseSBleHBs
YWluIHdoeS4gQnV0IGluIHRoaXMgY2FzZSwgeW91J3ZlIGJlZW4gYWJsZSB0byBleHBsYWluDQo+
IGNsZWFybHkgdGhlIGNhY2hlIG1pc3Nlcy4NCj4NCj4gVGhlcmUgaXMgYWJzb2x1dGVseSBubyBk
b3VidCB0aGF0IGNhY2hpbmcgd291bGQgYnJpbmcgc2lnbmlmaWNhbnQNCj4gYnVpbGQgc3BlZWQt
dXAsIGFuZCB5b3VyIG51bWJlcnMgcHJvdmUgdGhhdC4NCj4NCg0KUmlnaHQgbm93LCBJJ20gY3Jl
YXRpbmcgYSB0ZXN0IHNjZW5hcmlvIHRvIGF2b2lkIHRoZSBpc3N1ZSB3ZSBzYXcgc29tZQ0Kd2Vl
a3MgYWdvLA0KVGhlIGRlc2lnbiB3YXMgYnJva2VuLiBJIHRoaW5rIHRoYXQgSSBuZWVkIHNvbWUg
aGVscC4gSSdtIHRyeWluZyB0bw0Kb3B0aW1pemUgdGhlIG51bWJlcnMNCmJhc2VkIG9uIGNvbXB1
dGUgd2hlcmUgSSBzcGVudCBtb3JlIHRpbWVzIGluIHJlYnVpbGRpbmcuIFRoZSBsYXN0DQpwYXRj
aCBvbiBzZWNvbmQgc2VyaWVzDQp0aGF0IG1vdmUgdG8gcHl0aG9uIGRyb3AgYWJvdXQgMSBtaW51
dGVzIG9mIDUgdGhlIHJlYnVpbGQgdGltZS4NCg0KTWljaGFlbA0KDQo+IFRob21hcw0KPiAtLQ0K
PiBUaG9tYXMgUGV0YXp6b25pLCBjby1vd25lciBhbmQgQ0VPLCBCb290bGluDQo+IEVtYmVkZGVk
IExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWluaW5nDQo+IGh0dHBzOi8vYm9v
dGxpbi5jb20NCg0KDQotLQ0KTWljaGFlbCBOYXp6YXJlbm8gVHJpbWFyY2hpDQpDby1Gb3VuZGVy
ICYgQ2hpZWYgRXhlY3V0aXZlIE9mZmljZXINCk0uICszOSAzNDcgOTEzIDIxNzANCm1pY2hhZWxA
YW1hcnVsYXNvbHV0aW9ucy5jb20NCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18N
Cg0KQW1hcnVsYSBTb2x1dGlvbnMgQlYNCkpvb3AgR2Vlc2lua3dlZyAxMjUsIDExMTQgQUIsIEFt
c3RlcmRhbSwgTkwNClQuICszMSAoMCk4NSAxMTEgOTE3Mg0KaW5mb0BhbWFydWxhc29sdXRpb25z
LmNvbQ0Kd3d3LmFtYXJ1bGFzb2x1dGlvbnMuY29tDQpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBi
dWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2J1aWxkcm9vdAo=
