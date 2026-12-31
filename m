Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF99A606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PiwB532B;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BkQZNkgj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88EC76071E;
	Thu, 31 Dec 2026 12:45:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YKQC01euuLFS; Thu, 31 Dec 2026 12:45:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A21DD60744
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798721117;
	b=rguOkICIXsWt8vQDSJqNQudoF7KmOkHLhM8+Mbw0xXVMBjJXfIIubBgoqeCJF23eKFS5
	 NFY37wcu5rLu+jY6FbbRypGSjVIhZ+2ZBtsXzDx02axgTG1iZUIZn36Yrj1uCRYVG/bJc
	 zZ1MKePmO1kwREVvgzu4gZiXkF8sfD7pXB6lCsZTw5+4rW0KhcMCIb49rXtuJsBjXD0aK
	 o7PbmkuQOMfiEDLi4A1xGUaY4l3j3wpLcDd3sjCNFGCxXZ5/hVAeU9hmGAC37TB2Icx2E
	 PGNT2p1ySYR2+aIyOY7l6MQnScPBORLhCpVVtQq1/aSsBZzl43kDe+nf5muymhDVLsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798721117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uiH1xus1t3OusTwF9oNQTT9PAmSzSlYGeGdfa4N28fU=;
	b=qMtmTPDIYV32j8e2P0xhdk09Y3yLOvOXwdQgsGllUodOrjnqqshuCm6VZv+5oY9fdORJ
	 ZhezjSK37xRNTWg5uvnhxX/kws2u/rRlTtk3/AV8F+L7Lq3X738aP7GQTptts19Hstjak
	 BaSsJai0t5BSeLU55I6Y5wIf/OZUDGeWt5jiEHF84KZaNKEop+5gO4oYnz/qQ/y1dQI3x
	 2CeP15+aPP+qRWfsTb2J7KRLm21iWeTL9ohvsuw9FKPZfx6UoEquYmm+FbVBshPqiia/a
	 D65HSux7YBnOuPIK+x1R/rMFqQfR/FVIwFQJzqNTH2tp2+aRSe6g4hGsIlOCbQyrlgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798721117;
	bh=uiH1xus1t3OusTwF9oNQTT9PAmSzSlYGeGdfa4N28fU=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PiwB532BXi807Cs2I+XMaAIzgYqWQY5ENAUDgJ/fUmtLxtWsX273906FiTjU/IoP2
	 hHAkjryDqEJ2QXoAdJ0DDmUpcjQ2yz6tF5sP4VZ4j2MGPo/gNkxzl3gPUShG9/WBDX
	 Qdb8kpPurqw0GiasfWSYi4/ePRdv6HaPtKYJcoESYZUc0nHJjx/NAWS8VXyrwbgkW9
	 2REldWsZkRDnQW42QPKUuuCNYIw6uLBpErn4X8rhUELVnyCkQooAR7X0QUqWfLiCck
	 yQlcWiD5ot7O6ZPBDJZle4Y2bWvca7zycGhwUNJE3v6jKHJ2zjHsrvT5FOfeQHuKCD
	 hGbiDXKRQV7Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A21DD60744;
	Thu, 31 Dec 2026 12:45:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 69CD8106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:45:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5BABE40149
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:45:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gu-WkhiyFeNk for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:45:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 070B440074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=BkQZNkgj
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com
 [IPv6:2607:f8b0:4864:20::1329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 070B440074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:45:14 +0000 (UTC)
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38d03109f4cso402434eec.0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798721113; x=1799325913;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Z0DoofgB2BH0yuTi3ZYTqs4nC2WhJEraU6EGpa20yRY=;
 b=BkQZNkgjGPcRdfCZsqUPomGGHxSY6b4kQa0V2/jDZEyJjLkMOU0sX72wfslOYetCaz
 nEVn4+f/26qMNljzrmx8TOyliDn+BZUsm3ibs1yCnwVbhBscA9OcslPRtSdZ1W7GF/QG
 kD0oDg0vPGjiLrqwOq1waJ3LPgwyEHF9/NB5g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798721113; x=1799325913;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z0DoofgB2BH0yuTi3ZYTqs4nC2WhJEraU6EGpa20yRY=;
 b=MGLBBQWzmIBsYxJWwG7OmUQroCg5Esiz1f0ODwU4CAWTpHZZJ6O7NkM3FFa1KUO9jE
 uwr2NH2d2pZv78r5HMR7VzUEr5WRQTtwqGTQy5l6Yk7dG7oUJMZYvz/VbYvocvWzfuDV
 W0cIJ3nVDszMtvsQiBZD55L0ZPZoaAkt50NQqrsQnfki6Z9AjGINkegun3KmahkXduA+
 z7LjcsLr3uM0HdqGMEwYCHNUJKTmda5MOlEvb0+tgFOiDq883uBHjsmshfIvMFn0I9fW
 cXlXFwHpG5hl1DZqRzhT9t6LXyKchoN5PFTFMRqAc4T01veMZupRkGszkj8kOFu+7U/a
 l5rA==
X-Gm-Message-State: AB4q+uGqQCKhk9NiGzT4UpaHJ7DF77y6/d42E1+YfX7R0qO8I5L2Bckp
 t3NruyOOj3Z4OgEE/19AVcGF0Ok2zG+Cn0wfIBUMu86vus+A9n6YkCeEwlcPxRNJH+OABCOfcUi
 sNTk5UtX5Cp9nMVGmC2i7umuYJWRInyNbMyPXRfWCXxF8f8g8v2NyB/Q=
X-Gm-Gg: AZFdTZdmmmjwG6xZDa5K/9oIi1TPF0qPpMNT5z30/S8dZwU5oHKK47GDIEAb1IY50bv
 EG0vstI2aK2zwp0P+mclYc0iuYjRJWYYrpxPBhCi3zuFEmDffn4qfdLG6xCAblf+3zChr3zA+rq
 h1wFqaR3peln47UJG/ZbEJOBirCbbFbjfp6oUwqQpjCR3BSIBGK9Qd5LtLfwunh3xtDSGt6RTYd
 JUyAXFbkBM8sEbkij/I75KAAuU4q4JzICVdCTtooa55O2kr0MOli3YDMtmgfZ7Sv29UpKFR6VqI
 dBIszQT+Hd8p+do0t8Rsrq23dP0v8bNdIvN03tgx/s4CAKIBkMwgGoF0xZtVvkt+/xl51g9vEGv
 znxSIRtkNLLLviVZN1g9IO6zDi4F7ORR/0JNXauPsBLi1hBOmyqhLXMmNY6nAbyAMp3hcd3hiIO
 RUuA0XixU8gdk8xQ==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id
 5a478bee46e88-38b148088d0mr48764450eec.2.1798721113393; Thu, 31 Dec 2026
 04:45:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-30-michael@amarulasolutions.com>
 <azY4kIkYQYQlaMZI@windsurf>
 <CAOf5uw=sjfvNnrK6LP_Q=v9sU2Of3_pzyCat8jTK1FsmSe_B=A@mail.gmail.com>
 <azZLvs5mL-51xCpe@windsurf>
In-Reply-To: <azZLvs5mL-51xCpe@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Thu, 31 Dec 2026 13:45:01 +0100
X-Gm-Features: Aa3M54rHQub7hQe6R3lpqDBQW-Yi41IU6Sp9xZS3_7Tx9E9SUcRfCJ1cNfR6UA4
Message-ID: <CAOf5uwm3PfDHo5iTs7wZoWOqxRqt9iUztephx4_DtP88=j84Rg@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v3 29/29] sstate-cache: restore package
 build-directory outputs from cache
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

SGkgVGhvbWFzCgpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAxOjM04oCvUE0gVGhvbWFzIFBldGF6
em9uaQo8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiBUaHUsIERl
YyAzMSwgMjAyNiBhdCAwMTozMjowMlBNICswMTAwLCBNaWNoYWVsIE5henphcmVubyBUcmltYXJj
aGkgd3JvdGU6Cj4KPiA+ID4gMS4gUGFja2FnZXMsIHBvc3QtYnVpbGQgb3IgcG9zdC1pbWFnZSBz
Y3JpcHRzIHNob3VsZCBpZGVhbGx5IG5vdCBuZWVkCj4gPiA+ICAgIGFjY2VzcyB0byB0aGUgYnVp
bGQgZGlyZWN0b3J5IG9mIG90aGVyIHBhY2thZ2VzLiBTbyBpbiB0aGVvcnksIHdlCj4gPiA+ICAg
IHNob3VsZCBiZSBhYmxlIHRvICdybSAtcmYnIHRoZSBidWlsZCBkaXJlY3Rvcnkgb2YgYSBwYWNr
YWdlIGFmdGVyCj4gPiA+ICAgIGl0cyBpbnN0YWxsYXRpb24sIGFuZCBldmVyeXRoaW5nIHNob3Vs
ZCBnbyBzbW9vdGhseSBhZnRlcgo+ID4gPiAgICB0aGF0LiBXZSdyZSBjbGVhcmx5IG5vdCB0aGVy
ZSBhdCB0aGUgbW9tZW50Lgo+ID4KPiA+IEFncmVlZCwgd2UgaGF2ZSBzb21lIGJvYXJkcyB0aGF0
IGRvIGl0LCBzbyB3ZSBkcm9wIHRoaXMgYW5kIHdlIGZpeCB0aGUgYm9hcmRzPwo+Cj4gSWRlYWxs
eSB5ZXMsIGJ1dCBwcmFjdGljYWxseSBzcGVha2luZywgaG93IG1hbnkgYm9hcmRzIGFyZSBhZmZl
Y3RlZD8KPgoKSSBmb3VuZCB0aGVtIGluIGlteDhldmsgZ3JvdXAsIEknbSBydW5uaW5nIGEgbG90
IG9mIGJvYXJkCmNvbWJpbmF0aW9ucy4gSSBjYW4gc2VuZCBhIHBhdGNoCmZvciBpdAoKTWljaGFl
bAoKPiA+ID4gMi4gSSBiZWxpZXZlIHRoYXQgd2UncmUgbWlzc2luZyBhIHByZXR0eSBpbXBvcnRh
bnQgY2FzZSBoZXJlOiBidWlsZGluZwo+ID4gPiAgICBvZiBvdXQtb2YtdHJlZSBrZXJuZWwgbW9k
dWxlcy4gUmlnaHQgbm93LCBidWlsZGluZyBhbnkgZXh0ZXJuYWwKPiA+ID4gICAga2VybmVsIG1v
ZHVsZSBuZWVkcyBhY2Nlc3MgdG8gJChMSU5VWF9ESVIpLiBBbmQgdGhlcmVmb3JlIEkgYmVsaWV2
ZQo+ID4gPiAgICB0aGF0IHdpdGggeW91ciBjdXJyZW50IGltcGxlbWVudGF0aW9uIG9mIHNzdGF0
ZSwgYnVpbGRpbmcKPiA+ID4gICAgb3V0LW9mLXRyZWUgbW9kdWxlcyBkb2Vzbid0IHdvcmsgYmVj
YXVzZSB3ZSdyZSAob2J2aW91c2x5KSBub3QKPiA+ID4gICAgcmVzdG9yaW5nIHRoZSBjb250ZW50
cyBvZiBlYWNoIHBhY2thZ2UgYnVpbGQKPiA+ID4gICAgZGlyZWN0b3J5LiBDb2luY2lkZW50YWxs
eSwgdGhlcmUgd2FzIGEgZGlzY3Vzc2lvbiBvbiBpbnN0YWxsaW5nIGluCj4gPiA+ICAgIHRoZSBT
REsgd2hhdCdzIG5lZWRlZCB0byBidWlsZCBvdXQtb2YtdHJlZSBtb2R1bGVzIGFuZCB0aGF0IHdv
dWxkCj4gPiA+ICAgIHNvbHZlIHRoaXMgcHJvYmxlbSBhcyB3ZWxsLiBTZWUKPiA+ID4gICAgaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYnVpbGRyb290LzIwMjQxMTA0LWZlYXR1cmUtbGludXgta21v
ZC1idWlsZC1mcm9tLXN0YWdpbmctc2RrLXY0LTEtNjlkZDQ3ZWRjNGFiQGNvbGxpbnMuY29tLwo+
ID4gPiAgICBmb3IgdGhpcyBkaXNjdXNzaW9uLgo+ID4KPiA+IEkgd2lsbCBjcmVhdGUgYSB0ZXN0
IGZvciBpdCBhbmQgY2hlY2sKPgo+IE9LLCBsZXQgbWUga25vdyB0aGUgb3V0Y29tZSA6LSkKPgo+
IFRob21hcwo+IC0tCj4gVGhvbWFzIFBldGF6em9uaSwgY28tb3duZXIgYW5kIENFTywgQm9vdGxp
bgo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWluaW5nCj4g
aHR0cHM6Ly9ib290bGluLmNvbQoKCgotLSAKTWljaGFlbCBOYXp6YXJlbm8gVHJpbWFyY2hpCkNv
LUZvdW5kZXIgJiBDaGllZiBFeGVjdXRpdmUgT2ZmaWNlcgpNLiArMzkgMzQ3IDkxMyAyMTcwCm1p
Y2hhZWxAYW1hcnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwoKQW1hcnVsYSBTb2x1dGlvbnMgQlYKSm9vcCBHZWVzaW5rd2VnIDEyNSwgMTExNCBBQiwg
QW1zdGVyZGFtLCBOTApULiArMzEgKDApODUgMTExIDkxNzIKaW5mb0BhbWFydWxhc29sdXRpb25z
LmNvbQp3d3cuYW1hcnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
