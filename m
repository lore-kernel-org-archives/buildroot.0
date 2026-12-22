Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA86606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 09:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NheXuDkm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE4798085A;
	Tue, 22 Dec 2026 09:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKWAqD1EAsHm; Tue, 22 Dec 2026 09:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4B0F80863
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797931609;
	b=sQSLFhy72LsBNgkTTDSFN+etrSdPAsOSWj5B3tcRiAtvD4t6v5KIDfRYfq03tK2LyUP2
	 9jb2OAHLyqedKhLnVpbJG6QsS+XwroTXGvHkBEn7sQXxpfHZSJDfB4OYEZaZSMZ8ayiv1
	 PcV9ei48Vh8Qr3Zu5hPEqsiIBy1KmzvusTtLdWKyQtMN9IxhEVfvZEZwfIwyloxScbRNX
	 YzoHepRZBrSSVQC1c39DrhGD6SKeIhqo2l3u7d0OGT3HcZxD0or+jmUmGBd8ghESz39n9
	 BPA9vUvi2zkwKYuIHmZ73YHqtPbz2BPFonEQEQZQc5X7ZKgnLsEIKJtyMgdS5FNzLGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797931609;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Date:X-Gm-Features:Message-ID:To:
	 Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jqNpTJE97x+8MwfNNaa6qZ9ljH8VOrPS/Pf2LrX5pR4=;
	b=pujBfniTskFeWGtmigiYdIxwMZVdxaVWifgluODbeSGagLv5ywMP+IdyuZVM8e/3yvqs
	 4JwNabyORvesbnJIdzA3FfBGl586/GB11nsOkx6Q8oI92u/9kF3sOsy8rcXIwtwiXslpF
	 j6MFINQmIm0T4D0rWN4TS+gj2Hi1bUzs7lV3DpvXfRrR+SHKO+eLFAvT2mjevyneYolyR
	 G+Obiw4JEpt9pSJDL0oUg1qPs4bxGpOOlEJus5r5EG1aJlcuElW/tzgxOtknbd5liV2AZ
	 dPJiLCpZabHT1YTT+q0Vzwo7mSaSDrIDx+h8PKqwOhJt4WhIedP+Mf19oGbpEJTx+gQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797931608;
	bh=jqNpTJE97x+8MwfNNaa6qZ9ljH8VOrPS/Pf2LrX5pR4=;
	h=References:In-Reply-To:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NheXuDkmiWhCsaNYsbSkbk2BKNOI13rwEioMmgBN796Rb8lN851nSCN4fpS3Yu5Ql
	 gi7pjIGz9FZaY4YVTSn1KcnJ61JVpP0ivCYEabLYPJNPXGGmzCTHmOuHB1T9N8t3MZ
	 1jSCWhfGw01FACVSwxrqJlFZi/AirLJFt38ljXXOaZL7O0oqk+sG1Pl07t4HiNrROW
	 LEb//oHrCNCApDCtei2dH8PHfAADFbGfpiNsYKK0SR3zFhcZGT1CI20l2sLld7XS+/
	 u7NaPoF/oSvy63iOt1bOqhlp09YbIWW55k9UVe4sSJHlmc0CDe0yv0lBdbNiSbk6EG
	 iElWUJdj4xrDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4B0F80863;
	Tue, 22 Dec 2026 09:26:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 497FABF4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:26:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3AD9C80863
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:26:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0xBRzp586txQ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 09:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF9B78085A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EF9B78085A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:26:45 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c55e785b41fso100202366b.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 01:26:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797931604; x=1798536404;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EBUXGktN3okjQa/jyZy1LK/50CdDM7xBoTtCJTBUFI8=;
 b=CAIVW0Ab5T8fdU5fk0sIG/Fg75L+6cHHS23s7LKD78opK2IOO0UiVidWp4+80vGlzB
 DRfF0uphClJZcBgREGuFosCh9cR+HqwWoZD/wdHG/i2VzELJ9bEEE7sSBUFZ3NzCi9zo
 BbQRJ8P5sGw7WuUmzhwwqpxFJBht8zxnNJctRXBDJGxZL/QZV4wXNWsVmZ5Qiek+ZswV
 yRs2c/dFZx+ZWBTpsC1oHue98pkHR99U8GUa+SMyhC7j7hrwN05E6ZGXI9oONIXV8x0i
 vVmCqYhaGxdDoex/58qSmSxZa4OO0YjhQ5LDLBHQSspz3n7ojPG4oBnKiy/fjqrkFg1E
 ihLw==
X-Gm-Message-State: AB4q+uH0tYWtvBd+t3UExyxrEM1l5YOpBwYpHCkw+W2BeE1a+Ile00K3
 B+Vp2nKOFkrP0yd64MXhjWcpBbbZX754+ASmGAi5AxNLIcdFpaniw8PLWKlFTwU2gspz8v+git9
 hjqKSqIVtDEneGweikKaVpPcx6+FKklx1sPbW
X-Gm-Gg: AZFdTZdWnV4v5pdRYHY/rH8r1zE+YIjy/1BTgTq3JYv4QNjcITTcoaKUjNO4rJn6o8x
 n2hTdnjuG6LF5Sn9RaP4YJjnWZE3KRtoZ3cxoRefctMUnCVbRMvYKz5YyeOu+HbhF3G3BlESoJ6
 1f6lnvFlcv0pyD0EP7020M6hArhqChOGDN2HhgFxB5jeUQ+MUhWkph59EgFjrbWgHWcwbtpMvm2
 xYKSOUBC09j05LhsGwijIKO7rjwYaF5azIAaKBZCXbHrsrVnIDcehsme1esFwE22gesOFfLmHRX
 LBGhqnOUuigrfX0gfYS026xjto4RMWN9KI2piWRIcT5TKHTcV7UxHD/+HVEfLLvF0Ti3hFUjCVc
 /2eKgbA2UScykmNK3cY7xiPJK/v9CjapReD1IRq6nQWjkagDd6Rb/E83NvPU=
X-Received: by 2002:a17:907:3f9b:b0:c56:8acd:e851 with SMTP id
 a640c23a62f3a-c59ea5d8ac0mr85839666b.5.1797931603503; Tue, 22 Dec 2026
 01:26:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 10:27:34 +0100
X-Gm-Features: Aa3M54rwWxzTeuQK2OYrWHb17tpBR0jTArN6A1R5L9yZPrT4KxXOk6AkDFnWHmM
Message-ID: <CAGm1_ksf70JcuxUiyG49rz_qgpz9yz9sHH5dWN08VPDgawns4g@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Gilles Talis <gilles.talis@gmail.com>
Subject: Re: [Buildroot] [PATCH 11/16] package/httping: fix build with
 gettext
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgOTo0MOKAr0FNIEdpdWxpbyBCZW5ldHRpCjxnaXVsaW8u
YmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IG1haW4uYyBkZWZpbmVz
IF9HTlVfU09VUkNFIG9ubHkgYWZ0ZXIgaW5jbHVkaW5nIGxpYmludGwuaCwgd2hpY2ggcHVsbHMK
PiBpbiA8ZmVhdHVyZXMuaD4sIHNvIHdpdGggZ2V0dGV4dCBlbmFibGVkIHN0cmNhc2VzdHIoKSBp
cyBub3QgZGVjbGFyZWQ6Cj4KPiAgIG1haW4uYzoyMDYxOjQyOiBlcnJvcjogaW1wbGljaXQgZGVj
bGFyYXRpb24gb2YgZnVuY3Rpb24gJ3N0cmNhc2VzdHInOyBkaWQgeW91IG1lYW4gJ3N0cmNhc2Vj
bXAnPyBbLVdpbXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbl0KPgo+IEJhY2twb3J0IHRoZSB1
cHN0cmVhbSBjb21taXQgdGhhdCBkZWZpbmVzIF9HTlVfU09VUkNFIGZpcnN0Lgo+Cj4gRml4ZXM6
Cj4gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzLzFlNGRkZmJmYzI0ZTll
MTlhYTg5ZTY5OGI3ZDM0NDY2NjU2OWQzYTIKPgo+IEFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZQo+
IFNpZ25lZC1vZmYtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgoKUmV2aWV3ZWQtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bn
b29nbGVtYWlsLmNvbT4KCj4gLS0tCj4gIC4uLm5ncy13aXRoLV9GT1JUSUZZX1NPVVJDRS1hbmQt
Z2V0dGV4dC5wYXRjaCB8IDk5ICsrKysrKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQs
IDk5IGluc2VydGlvbnMoKykKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvaHR0cGluZy8w
MDAxLUZpeC1idWlsZC13YXJuaW5ncy13aXRoLV9GT1JUSUZZX1NPVVJDRS1hbmQtZ2V0dGV4dC5w
YXRjaAo+Cj4gZGlmZiAtLWdpdCBhL3BhY2thZ2UvaHR0cGluZy8wMDAxLUZpeC1idWlsZC13YXJu
aW5ncy13aXRoLV9GT1JUSUZZX1NPVVJDRS1hbmQtZ2V0dGV4dC5wYXRjaCBiL3BhY2thZ2UvaHR0
cGluZy8wMDAxLUZpeC1idWlsZC13YXJuaW5ncy13aXRoLV9GT1JUSUZZX1NPVVJDRS1hbmQtZ2V0
dGV4dC5wYXRjaAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMC4uYWI4
YjcxYmQ2Mwo+IC0tLSAvZGV2L251bGwKPiArKysgYi9wYWNrYWdlL2h0dHBpbmcvMDAwMS1GaXgt
YnVpbGQtd2FybmluZ3Mtd2l0aC1fRk9SVElGWV9TT1VSQ0UtYW5kLWdldHRleHQucGF0Y2gKPiBA
QCAtMCwwICsxLDk5IEBACj4gK0Zyb20gMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKPiArRnJvbTogWWVnb3IgWWVmcmVtb3Yg
PHllZ29yc2xpc3RzQGdvb2dsZW1haWwuY29tPgo+ICtEYXRlOiBTYXQsIDI0IE9jdCAyMDI2IDIw
OjIwOjUxICswMjAwCj4gK1N1YmplY3Q6IFtQQVRDSF0gRml4IGJ1aWxkIHdhcm5pbmdzIHdpdGgg
X0ZPUlRJRllfU09VUkNFIGFuZCBnZXR0ZXh0Cj4gKwo+ICtXaXRoIC1PMiAtRF9GT1JUSUZZX1NP
VVJDRT0yLCBnbGliYyBtYXJrcyBmZ2V0cygpLCBhc3ByaW50ZigpIGFuZAo+ICt2YXNwcmludGYo
KSBhcyB3YXJuX3VudXNlZF9yZXN1bHQsIGFuZCBhICh2b2lkKSBjYXN0IGRvZXMgbm90IHNpbGVu
Y2UKPiAraXQuIENoZWNrIHRoZSByZXR1cm4gdmFsdWVzIGluc3RlYWQ6Cj4gKwo+ICstIG5ld192
ZXJzaW9uX2FsZXJ0KCk6IHRyZWF0IGEgZmFpbGVkIGZnZXRzKCkgYXMgYW4gZW1wdHkgdmVyc2lv
biBzbwo+ICsgIHRoZSBhbGVydCBpcyBzaG93bgo+ICstIHN0YXR1c19saW5lKCk6IG9ubHkgcHJp
bnQgdGhlIGxpbmUgaWYgdmFzcHJpbnRmKCkgc3VjY2VlZGVkCj4gKy0gZm9ybWF0X3ZhbHVlKCk6
IGV4aXQgb24gYXNwcmludGYoKSBmYWlsdXJlLCBpdHMgY2FsbGVycyBjYW4ndCBoYW5kbGUKPiAr
ICBOVUxMCj4gKwo+ICtBbHNvIGRlZmluZSBfR05VX1NPVVJDRSBpbiBtYWluLmMgYmVmb3JlIGlu
Y2x1ZGluZyBjb25maWcuaCBhbmQKPiArbGliaW50bC5oLiBsaWJpbnRsLmggcHVsbHMgaW4gPGZl
YXR1cmVzLmg+LCBzbyB3aXRoIFVTRV9HRVRURVhUPU9OIHRoZQo+ICtsYXRlciBfR05VX1NPVVJD
RSBoYWQgbm8gZWZmZWN0LCBzdHJjYXNlc3RyKCkgd2FzIGltcGxpY2l0bHkgZGVjbGFyZWQKPiAr
YXMgcmV0dXJuaW5nIGludCBhbmQgaXRzIDY0LWJpdCBwb2ludGVyIHJlc3VsdCBnb3QgdHJ1bmNh
dGVkLgo+ICsKPiArRml4ZXM6IGh0dHBzOi8vZ2l0aHViLmNvbS9mb2xrZXJ0dmFuaGV1c2Rlbi9I
VFRQaW5nL2lzc3Vlcy83NAo+ICsKPiArQ28tQXV0aG9yZWQtQnk6IENsYXVkZSBPcHVzIDUuNSA8
bm9yZXBseUBhbnRocm9waWMuY29tPgo+ICsKPiArVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNv
bS9mb2xrZXJ0dmFuaGV1c2Rlbi9IVFRQaW5nL2NvbW1pdC82Zjg4NzNmNTEyZDcwM2QyNThhY2Q5
MjY4Y2NkODQzMjE2OGM2MDBkCj4gK1NpZ25lZC1vZmYtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVs
aW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPgo+ICstLS0KPiArIGhlbHAuYyAgfCAz
ICsrLQo+ICsgbWFpbi5jICB8IDIgKy0KPiArIG5jLmMgICAgfCA4ICsrKysrLS0tCj4gKyB1dGls
cy5jIHwgMyArKy0KPiArIDQgZmlsZXMgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgNiBkZWxl
dGlvbnMoLSkKPiArCj4gK2RpZmYgLS1naXQgYS9oZWxwLmMgYi9oZWxwLmMKPiAraW5kZXggNDJi
NTIzNy4uZWJmYTkwMiAxMDA2NDQKPiArLS0tIGEvaGVscC5jCj4gKysrKyBiL2hlbHAuYwo+ICtA
QCAtMjAsNyArMjAsOCBAQCB2b2lkIG5ld192ZXJzaW9uX2FsZXJ0KHZvaWQpCj4gKyAgICAgICB7
Cj4gKyAgICAgICAgICAgICAgIGNoYXIgYnVmZmVyWzQwOTZdLCAqZHVtbXkgPSAweDAwOwo+ICsK
PiArLSAgICAgICAgICAgICAgZmdldHMoYnVmZmVyLCBzaXplb2YgYnVmZmVyLCBmaCk7Cj4gKysg
ICAgICAgICAgICAgIGlmICghZmdldHMoYnVmZmVyLCBzaXplb2YgYnVmZmVyLCBmaCkpCj4gKysg
ICAgICAgICAgICAgICAgICAgICAgYnVmZmVyWzBdID0gMHgwMDsKPiArCj4gKyAgICAgICAgICAg
ICAgIGZjbG9zZShmaCk7Cj4gKwo+ICtkaWZmIC0tZ2l0IGEvbWFpbi5jIGIvbWFpbi5jCj4gK2lu
ZGV4IDhiMGQwNzkuLmMzN2Y5MTMgMTAwNjQ0Cj4gKy0tLSBhL21haW4uYwo+ICsrKysgYi9tYWlu
LmMKPiArQEAgLTEsMTAgKzEsMTAgQEAKPiArIC8qIFJlbGVhc2VkIHVuZGVyIEFHUEwgdjMgd2l0
aCBleGNlcHRpb24gZm9yIHRoZSBPcGVuU1NMIGxpYnJhcnkuIFNlZSBsaWNlbnNlLnR4dCAqLwo+
ICsKPiArKyNkZWZpbmUgX0dOVV9TT1VSQ0UKPiArICNpbmNsdWRlICJjb25maWcuaCIKPiArICNp
ZiBJTlRMX0ZPVU5ECj4gKyAjaW5jbHVkZSA8bGliaW50bC5oPgo+ICsgI2VuZGlmCj4gKy0jZGVm
aW5lIF9HTlVfU09VUkNFCj4gKyAjaWZuZGVmIF9fVVNFX1hPUEVOCj4gKyAjZGVmaW5lIF9fVVNF
X1hPUEVOCj4gKyAjZW5kaWYKPiArZGlmZiAtLWdpdCBhL25jLmMgYi9uYy5jCj4gK2luZGV4IDgw
Zjg4MTIuLmJlMWU1YTAgMTAwNjQ0Cj4gKy0tLSBhL25jLmMKPiArKysrIGIvbmMuYwo+ICtAQCAt
NDA0LDkgKzQwNCwxMSBAQCB2b2lkIHN0YXR1c19saW5lKGNoYXIgKmZtdCwgLi4uKQo+ICsKPiAr
ICAgICAgICAgdmFfc3RhcnQoYXAsIGZtdCk7Cj4gKwo+ICstICAgICAgdmFzcHJpbnRmKCZsaW5l
LCBmbXQsIGFwKTsKPiArLSAgICAgICAgbXlwcmludCh3X2xpbmUyLCBsaW5lKTsKPiArLSAgICAg
IGZyZWUobGluZSk7Cj4gKysgICAgICBpZiAodmFzcHJpbnRmKCZsaW5lLCBmbXQsIGFwKSAhPSAt
MSkKPiArKyAgICAgIHsKPiArKyAgICAgICAgICAgICAgbXlwcmludCh3X2xpbmUyLCBsaW5lKTsK
PiArKyAgICAgICAgICAgICAgZnJlZShsaW5lKTsKPiArKyAgICAgIH0KPiArCj4gKyAgICAgICAg
IHZhX2VuZChhcCk7Cj4gKwo+ICtkaWZmIC0tZ2l0IGEvdXRpbHMuYyBiL3V0aWxzLmMKPiAraW5k
ZXggMDFjMjNmOC4uM2U1NjM3OSAxMDA2NDQKPiArLS0tIGEvdXRpbHMuYwo+ICsrKysgYi91dGls
cy5jCj4gK0BAIC0xMTEsNyArMTExLDggQEAgY2hhciAqIGZvcm1hdF92YWx1ZShkb3VibGUgdmFs
dWUsIGludCBkaWdpdHNfc2lnLCBpbnQgZGlnaXRzX25zaWcsIGNoYXIgYWJicmV2aWEKPiArICAg
ICAgIGlmIChtdWxbMF0pCj4gKyAgICAgICAgICAgICAgIGRpZ2l0c19zaWctLTsKPiArCj4gKy0g
ICAgICAodm9pZClhc3ByaW50Zigmb3V0LCAiJSouKmYlcyIsIGRpZ2l0c19zaWcsIGRpZ2l0c19u
c2lnLCB2YWx1ZSAvIGRpdiwgbXVsKTsKPiArKyAgICAgIGlmIChhc3ByaW50Zigmb3V0LCAiJSou
KmYlcyIsIGRpZ2l0c19zaWcsIGRpZ2l0c19uc2lnLCB2YWx1ZSAvIGRpdiwgbXVsKSA9PSAtMSkK
PiArKyAgICAgICAgICAgICAgZXJyb3JfZXhpdChnZXR0ZXh0KCJhc3ByaW50ZiBmYWlsZWQiKSk7
Cj4gKwo+ICsgICAgICAgcmV0dXJuIG91dDsKPiArIH0KPiArLS0KPiArMi40Ny4zCj4gKwo+IC0t
Cj4gMi40Ny4zCj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwo+IGJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKPiBidWlsZHJvb3RAYnVpbGRyb290Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdApf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3Qg
bWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRy
b290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
