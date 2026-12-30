Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B1F606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hktlNsqD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KhI387JL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25D99807BE;
	Wed, 30 Dec 2026 09:14:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZj569x3Pmnh; Wed, 30 Dec 2026 09:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 26B5580859
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798622079;
	b=ck1UNZxgv9XDUhkycgnAFRfD34ZSS3D8zJqect6NErRRVLBtf9341exeN7lKZS14uDpw
	 cKn0Z+Dee8cRyvi0pLNTMpS9EvYySs/fJ3MgWEpgVUrEr38BZzQWdQm/qwGaEc5CeVOwj
	 FklVa8pBtPpBFRIe9u0p82cHGSbmMxCZt/J+gCQUiCu2bkLCdgdl+FJ6He21WbkAYixj/
	 t/sGPIWMP+UqmeH73yE3NZ2RKAlkLho2HJeXqwMPRmp3/fg5gRPThS9WpDbdS/99UinRA
	 sdRa60bnGCUWKIJtMDuAT7jK7zcgmnIm50JMPLRtZOCrOH8OmY1g/ExGCwylFkkVa+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798622079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AP4VbIOy2Rp9TO5oBumihOoX5EL0FHnbBeb72jx8TJI=;
	b=EjevEZOLjGiyhXNQmMomovkY2liEMjsOscz9iOa/nWa9ED20IAlcM29aKWFm2uVkJiXH
	 qxs6t/8gFSObEGgCEawrcEvWbMTUeTrc3MqQIyvBpXlQHpNBDLUvjeLIT2wUxKOf2oPJL
	 7PcsaZNWjtfYBKNAxy6kKYQjzW02+7mypmEt3bzk+Y6YEVaBi5aKoCmPFvUpzBOKOZOEh
	 uFRqLuRZZgZLuJO4uxz8ZRN/7wnifeUG7SvqZrguEIv9j1aKeZrMlnNC430wh21IQrma9
	 zu5a9+zk1Ofo3XnfXjz/zLmp96ujJORyolRycjUGmzegbKBEWzlEqoQtOM7a3BRMSug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798622079;
	bh=AP4VbIOy2Rp9TO5oBumihOoX5EL0FHnbBeb72jx8TJI=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hktlNsqDomURYwJe2YElcw0riUUQZMMyvDoLHpFVFAZQTU+G09UFyWKktd8p4CJZ3
	 phL9AahvxzGtAmvmtDt/wSU3rOLbmBJ9R7RkL0I+1hBkY02gDidqDpCB6ZNdbmt0B3
	 VuZaRf1zSxdVHcuaUrzefhMwwZhMos4aKApy0HUeqTi9lIi16K7pJMHsJ/3oRIyBD8
	 /ab7JlvyP1gqei6g3KtFbSJna4VAbCm95hlbEY9y9R4ANnzVjOQm64u8b44RCC+TUW
	 T/EA2+j5R+5dWf5U76in9SozEt19hEaG9FNfzojqdsJ6E7g628yVBEUdbFH6HOC06g
	 qphWs7z4nyy0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26B5580859;
	Wed, 30 Dec 2026 09:14:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1718BD32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:14:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 086BF40135
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6IynB1mRoK3k for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:14:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9C63C4009C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=KhI387JL
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9C63C4009C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:14:33 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso12667960eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798622072; x=1799226872;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ixsxjv0Z0YEni6xeFQdNKUKagHzHAa9kDid+/V2REs4=;
 b=KhI387JLfp0M7MlFMGDNSeeu2uWSirWIriq3RBQMY3GEUa0wZ5ZCYRV3xLL/8ITCBM
 vwZd+9vR5h6+QJS29JHBeY7iSEL+VJgxX16/HSqs1uF3B971HlkzCL0AUEDlsgb16BEs
 wSJCiocrLy/m7B3yyaXMb1ywWYYsKSkjIMDTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798622072; x=1799226872;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ixsxjv0Z0YEni6xeFQdNKUKagHzHAa9kDid+/V2REs4=;
 b=JfhChGLP3QBtFdCs/D8rkf+cCm6q0X/fOtvWCQEATM8hNEa1ckiOj4dQiuAyHpTrdN
 OU2ce5X/ko6uiII3c/vkfppfs3zgvYo2TxRcco23+U1A39A19D/Ad5NHL97nMzN7Wm98
 ZxMJIxDMxXTI4iC+XWc61t8jSWcc0V8NzoJxvvUQs05zHEms2+d3n6uzwo9euoYPRiJb
 NfBepIRaj3PnMX6WIsajpvcNozsWKQgvEU+9iZkSygDUevyXrjoW9bpBpRIyd2lf24ne
 VcyquSfISc7pC3o12JRhRoAlP/clZjqEjpEnv6mwd0RXsiaM9e5a9Lgq/EWA57Uheuo2
 61QA==
X-Gm-Message-State: AB4q+uFIfB0MFzJAaiOOUyZqf1F6FhiDeZ7FEkMZy1VkBwhUh4nldPey
 Dm0koDzVMUGe++J9UYVN8gXYZKqF5Ura2W9vOYu3eZ7Gr4DhkKeNHHiW1RyJWcrZrYWntQ0iVM3
 JUJft4Ym9rbIWUy7UI4nDIc8cn30sI8sdDPDh2CJSg+i4Cta/RkU693c=
X-Gm-Gg: AZFdTZdrjsv9/kwuPzCU2A4N8ExSEyYy7Bk+iDQGcCgZTODTHR2xfG7OnOjX07WtWtb
 1EeABvK+2A7QRaEYkGjlwxEq2YdX/U6OzWjYDq8LSkMtbPBCdx9rEBRadFUfegpqgrA/L4eDpXm
 DlhTI4i/9GhNOmF0iup8EGE6/Q604gFaKl327iwIwe2XkUyamMT/3QKsRsFGC8AbYqIXcY7gnas
 FWbfT4P9+uC73TD90Zq7nRcvlGVOA9P/r16LrH+uc3IEUPW7Iyxq/1p4+T8XR3CJq0yut2sbcor
 nJV9w2SlXP4JYO/YPBvw4n9Imlm83eTBIAZWsCbEeb7K6nProb05/+eZVfBqiKau+PeD58SkQO3
 wQyH3RpWmsyR+cWJr7iWMaHJoLF9Xlti21uO4lOwaCSWhN+XmvUGe8z06w3ZoP7zUTyqpUfaXmL
 9AMr49k32h0UU7
X-Received: by 2002:a05:7300:cb83:b0:38d:80ca:8958 with SMTP id
 5a478bee46e88-38d80ca8ebdmr1172438eec.31.1798622072112; Wed, 30 Dec 2026
 01:14:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <CAOf5uwmmOGSxr7cQ=+u24k3V0ZHTnQ4yX1gpJNFekUm5E5YDmA@mail.gmail.com>
 <azGRNDbIz9m5z7Yt@windsurf>
 <CAOf5uwmL9oKuHL5mVWvGmMU2wGjZQ35NB9JyEr5aBGXWVB11MQ@mail.gmail.com>
In-Reply-To: <CAOf5uwmL9oKuHL5mVWvGmMU2wGjZQ35NB9JyEr5aBGXWVB11MQ@mail.gmail.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 10:14:20 +0100
X-Gm-Features: Aa3M54pAJE4XUpJ1FpvLxCaE4sn7ed8PtRgOP5xRoQ4uxRVmMgQJbKYOLVchLYw
Message-ID: <CAOf5uwnP_Q5QS1YRYhy9jMt5Zu2j8oOv+Nt=QfGNoqnsGgsqAQ@mail.gmail.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzIGFuZCBhbGwNCg0KT24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgMTI6MDXigK9BTSBN
aWNoYWVsIE5henphcmVubyBUcmltYXJjaGkNCjxtaWNoYWVsQGFtYXJ1bGFzb2x1dGlvbnMuY29t
PiB3cm90ZToNCj4NCj4gSGkgVGhvbWFzDQo+DQo+IE9uIFN1biwgRGVjIDI3LCAyMDI2IGF0IDEx
OjMy4oCvUE0gVGhvbWFzIFBldGF6em9uaQ0KPiA8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNv
bT4gd3JvdGU6DQo+ID4NCj4gPiBIZWxsbywNCj4gPg0KDQpJIHdpbGwgc2VuZCBWMyB0aGF0Og0K
LSBkcm9wIG92ZXJsYXlmcyBzdXBwb3J0IChpdCdzIG5vdCBhIGJ1aWxkcm9vdCBuZWVkcykNCi0g
cmVtb3ZlIGVzb3RlcmljIHNjcmlwdCB0aGF0IGFuZCBtb3ZlIGluIE1ha2VmaWxlIGl0c2VsZg0K
LSBhZGQgYSBsYXllciB0byBjYWxjdWxhdGUgdGltZWluZ3MgYW5kIGVhc3kgdGVzdHMNCg0KRm9y
IG1lLCBidWlsZGluZyBib2FyZC9jb21iaW5hdGlvbnMgYW5kIHRlc3RpbmcgdGhpbmdzIGlzIGNy
dWNpYWwgbm93Lg0KDQpNaWNoYWVsDQoNCg0KDQo+ID4gT24gU3VuLCBEZWMgMjcsIDIwMjYgYXQg
MDE6NDk6NTJQTSArMDEwMCwgTWljaGFlbCBOYXp6YXJlbm8gVHJpbWFyY2hpIHdyb3RlOg0KPiA+
DQo+ID4gPiBJIHJhbiBhIHRpbWluZyBjb21wYXJpc29uIHdpdGggdGhlIHR3byBzaW1pbGFyIGku
TVg4TU4gY29uZmlndXJhdGlvbnMNCj4gPiA+IHRvIGV2YWx1YXRlIHRoZSBiZW5lZml0IG9mIHNo
YXJpbmcgYW4gc3N0YXRlLWNhY2hlIGJldHdlZW4gYm9hcmQNCj4gPiA+IHZhcmlhbnRzIGluIENJ
Lg0KPiA+DQo+ID4gVGhhbmtzIGEgbG90LCB2ZXJ5IHVzZWZ1bCBkYXRhIQ0KPiA+DQo+ID4gPiBS
ZXN1bHRzICh3YWxsLWNsb2NrIHRpbWUpOg0KPiA+ID4NCj4gPiA+IOKUjOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
rOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUkA0KPiA+
ID4g4pSCICAgICAgICAgQ29uZmlndXJhdGlvbiAvIHNjZW5hcmlvICAgICAgICAg4pSCICBUaW1l
ICAg4pSCDQo+ID4gPiBTYXZpbmcgdnMgbm8gc3N0YXRlICAgICAgICAgICAgIOKUgg0KPiA+ID4g
4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSkDQo+ID4gPiDilIIgYmFzZSwgbm8gc3N0YXRlLWNhY2hlICAgICAgICAgICAg
ICAgICAgICDilIIgNDJtIDA3cyDilIINCj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICDi
gJQg4pSCDQo+ID4gPiDilJzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilLzilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilKQNCj4gPiA+IOKUgiBwcm8sIG5vIHNzdGF0ZS1jYWNo
ZSAgICAgICAgICAgICAgICAgICAgIOKUgiA0Nm0gMjBzIOKUgg0KPiA+ID4gICAgICAgICAgICAg
ICAgICAgICAgICAgIOKAlCDilIINCj4gPiA+IOKUnOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUpA0KPiA+ID4g4pSCIHBybywg
c3N0YXRlLWNhY2hlIGNvbGQgKHBvcHVsYXRlcyBjYWNoZSkg4pSCIDQ1bSAzNHMg4pSCIH4xLjcl
IGZhc3RlciwNCj4gPiA+IGVmZmVjdGl2ZWx5IG5vIGNvbGQgb3ZlcmhlYWQg4pSCDQo+ID4NCj4g
PiBJdCBkb2Vzbid0IHJlYWxseSBtYWtlIHNlbnNlIHRoYXQgaXQgaXMgZmFzdGVyIHdpdGggdGhl
IGNhY2hlIGVuYWJsZWQNCj4gPiAoYnV0IHVucG9wdWxhdGVkKSwgc28gcGVyaGFwcyB5b3UgbmVl
ZCB0byBydW46DQo+ID4NCj4gPiAgICAgIGVjaG8gMyA+IC9wcm9jL3N5cy92bS9kcm9wX2NhY2hl
cw0KPiA+DQo+ID4gYmV0d2VlbiBydW5zPw0KPiA+DQo+DQo+IEkgd2FzIGF3YXJlIGFib3V0IGl0
LCBidXQgdGhlIGlkZWEgd2FzIHRvIHNob3cgdGhhdCBiYXNpY2FsbHkgaXMgbm90DQo+IHNpZ25p
ZmljYW50IHRoYXQgcGFydA0KPg0KPiA+ID4gVGhlIGJhc2UgYnVpbGQgc2hhcmluZyB0aGUgcHJv
IGNhY2hlIHJlc3RvcmVkIDY4IG9mIDc0IHBhY2thZ2VzIGZyb20NCj4gPiA+IGNhY2hlICg5MS45
JSBoaXQgcmF0ZSkuIFRoZSA2IG1pc3NlcyBhcmUgZXhwZWN0ZWQgYmVjYXVzZSB0aGUNCj4gPiA+
IGNvbmZpZ3VyYXRpb25zIGRpZmZlcjoNCj4gPiA+DQo+ID4gPiAtIGxpbnV4OiBkaWZmZXJlbnQg
RFRCIGFuZCBCUjJfTElOVVhfS0VSTkVMX0lOU1RBTExfVEFSR0VUDQo+ID4gPiAtIHVib290OiBk
aWZmZXJlbnQgYm9hcmQgZGVmY29uZmlnDQo+ID4gPiAtIGFybS10cnVzdGVkLWZpcm13YXJlOiBk
ZWJ1ZyBvcHRpb24gZGlmZmVycw0KPiA+ID4gLSBob3N0LXV0aWwtbGludXg6IHBybyBlbmFibGVz
IHRoZSBFWFQyIHJvb3RmcyB0b29saW5nIGFuZCBmdWxsIGhvc3QNCj4gPiA+IHV0aWwtbGludXgg
Y29uZmlndXJhdGlvbiB3aXRoIGhvc3QtemxpYjsgYmFzZSB1c2VzIHRoZSBtaW5pbWFsIFUtQm9v
dA0KPiA+ID4gY29uZmlndXJhdGlvbg0KPiA+ID4gLSBob3N0LW10ZCBhbmQgaG9zdC1sem86IG5l
ZWRlZCBvbmx5IGJ5IHRoZSBiYXNlIFVCSUZTIHJvb3Rmcw0KPiA+DQo+ID4gSSdtIGdsYWQgdG8g
c2VlIHRoYXQgaXQgaXMgcG9zc2libGUgdG8gZXhwbGFpbiB3aGF0IGdldHMgcmUtdXNlZCBmcm9t
DQo+ID4gdGhlIGNhY2hlIGFuZCB3aGF0IGRvZXNuJ3QuIEluZGVlZCwgd2hhdCB3b3JyaWVzIG1l
IGEgYml0IHdpdGgNCj4gPiBzc3RhdGUtY2FjaGUgaXMgZm9yIHRoZSB0aGluZyB0byBiZWNvbWUg
YSBiaXQgIm1hZ2ljIjogc29tZXRpbWVzIGl0DQo+ID4gcmUtdXNlcyBleGlzdGluZyBjYWNoZWQg
YXJ0ZWZhY3RzLCBzb21ldGltZXMgbm90LCB3aXRob3V0IGJlaW5nIGFibGUNCj4gPiB0byBjbGVh
cmx5IGV4cGxhaW4gd2h5LiBCdXQgaW4gdGhpcyBjYXNlLCB5b3UndmUgYmVlbiBhYmxlIHRvIGV4
cGxhaW4NCj4gPiBjbGVhcmx5IHRoZSBjYWNoZSBtaXNzZXMuDQo+ID4NCj4gPiBUaGVyZSBpcyBh
YnNvbHV0ZWx5IG5vIGRvdWJ0IHRoYXQgY2FjaGluZyB3b3VsZCBicmluZyBzaWduaWZpY2FudA0K
PiA+IGJ1aWxkIHNwZWVkLXVwLCBhbmQgeW91ciBudW1iZXJzIHByb3ZlIHRoYXQuDQo+ID4NCj4N
Cj4gUmlnaHQgbm93LCBJJ20gY3JlYXRpbmcgYSB0ZXN0IHNjZW5hcmlvIHRvIGF2b2lkIHRoZSBp
c3N1ZSB3ZSBzYXcgc29tZQ0KPiB3ZWVrcyBhZ28sDQo+IFRoZSBkZXNpZ24gd2FzIGJyb2tlbi4g
SSB0aGluayB0aGF0IEkgbmVlZCBzb21lIGhlbHAuIEknbSB0cnlpbmcgdG8NCj4gb3B0aW1pemUg
dGhlIG51bWJlcnMNCj4gYmFzZWQgb24gY29tcHV0ZSB3aGVyZSBJIHNwZW50IG1vcmUgdGltZXMg
aW4gcmVidWlsZGluZy4gVGhlIGxhc3QNCj4gcGF0Y2ggb24gc2Vjb25kIHNlcmllcw0KPiB0aGF0
IG1vdmUgdG8gcHl0aG9uIGRyb3AgYWJvdXQgMSBtaW51dGVzIG9mIDUgdGhlIHJlYnVpbGQgdGlt
ZS4NCj4NCj4gTWljaGFlbA0KPg0KPiA+IFRob21hcw0KPiA+IC0tDQo+ID4gVGhvbWFzIFBldGF6
em9uaSwgY28tb3duZXIgYW5kIENFTywgQm9vdGxpbg0KPiA+IEVtYmVkZGVkIExpbnV4IGFuZCBL
ZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWluaW5nDQo+ID4gaHR0cHM6Ly9ib290bGluLmNvbQ0K
Pg0KPg0KPiAtLQ0KPiBNaWNoYWVsIE5henphcmVubyBUcmltYXJjaGkNCj4gQ28tRm91bmRlciAm
IENoaWVmIEV4ZWN1dGl2ZSBPZmZpY2VyDQo+IE0uICszOSAzNDcgOTEzIDIxNzANCj4gbWljaGFl
bEBhbWFydWxhc29sdXRpb25zLmNvbQ0KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fDQo+DQo+IEFtYXJ1bGEgU29sdXRpb25zIEJWDQo+IEpvb3AgR2Vlc2lua3dlZyAxMjUsIDEx
MTQgQUIsIEFtc3RlcmRhbSwgTkwNCj4gVC4gKzMxICgwKTg1IDExMSA5MTcyDQo+IGluZm9AYW1h
cnVsYXNvbHV0aW9ucy5jb20NCj4gd3d3LmFtYXJ1bGFzb2x1dGlvbnMuY29tDQoNCg0KDQotLQ0K
TWljaGFlbCBOYXp6YXJlbm8gVHJpbWFyY2hpDQpDby1Gb3VuZGVyICYgQ2hpZWYgRXhlY3V0aXZl
IE9mZmljZXINCk0uICszOSAzNDcgOTEzIDIxNzANCm1pY2hhZWxAYW1hcnVsYXNvbHV0aW9ucy5j
b20NCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCg0KQW1hcnVsYSBTb2x1dGlv
bnMgQlYNCkpvb3AgR2Vlc2lua3dlZyAxMjUsIDExMTQgQUIsIEFtc3RlcmRhbSwgTkwNClQuICsz
MSAoMCk4NSAxMTEgOTE3Mg0KaW5mb0BhbWFydWxhc29sdXRpb25zLmNvbQ0Kd3d3LmFtYXJ1bGFz
b2x1dGlvbnMuY29tDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBz
Oi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
