Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199C2606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qTm5uOLk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUoC6vdr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3E6360A3F;
	Tue, 22 Dec 2026 23:04:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FWtiq3t35Cqg; Tue, 22 Dec 2026 23:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 015C360A46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980640;
	b=YEnmHISSW2zf4ZvKXV1nwxDFqqsGLWWdwXNHOJpG4PC9Q7Ebz73y5HE4we2ca0PvQozT
	 xx+DiqRZy7jc4P8PyN7qjNgWjrpYWI65VjIfKQ81SzH//vicT00AATx1Fx47F92E/4DjE
	 qzneB1ga1JFjfx6LnvPn4RULKF+lzt25n7WJHiIwsms19qna9idqTs7SLLMxf4V9pr8WO
	 b0YwphijQM47g2UYY1UR09isFIJRxgvSUeJPgRpssI85yA9iBOZ04h9tL5kbEhSeHxDBY
	 X+vV30bgJM6UlTZoa5qm0wAh1IYhpx5hSc6aU/R6NaE1MtRr71Eypca5MgJmGCOGRkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=RDxnI6VPeGJUHyQXD7ZpHVIwHlNQ635wTBA00ocjsGE=;
	b=NJkhsQBdccYRYLjc5ocwTMCUEBYeKC/hB7Asamw1AmFABJuHHb5N2enNy4xTQUaVvEpl
	 1fmg0Jcxo4adn8rHwbhjfuRqI6TO6P0V/ibRZP9MNDbeF+YX0y5rFd2yL15/BoftDYT/x
	 Lfc5FhQpEk04l55A6ygEfQhEprV6rimtgT6U9QSB5cWiWv3D7h15Yqqv8xo58ptZgyftU
	 oF186ZR2vmhop1NaXidrd1Dd1dnPvimIN02h1piGCGka8SM1x0Ba7cLMgWA+6ICOnyrWa
	 y9mqKn/vnfRP3NlYIvoDARzYydOOJxA6IPKOMGsIas70y68yKHIrYuXHX8PyLCMYdlg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980640;
	bh=RDxnI6VPeGJUHyQXD7ZpHVIwHlNQ635wTBA00ocjsGE=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qTm5uOLkwt/OsTljYYI/aAE0rrNvcSQfA4EE55uQcuRh5SnlOeVBDlbxFl/EJDgrO
	 OjaoxJ2rB0vRc/kz67fTjYGn63PbNK1qaGIfT22e33Ilvrk63jErd0kYhjDK/s9+qF
	 qMmlZu5LANgc7SVmT76nQCC6hSiuQJih19Xf01YXwRU+aRhs56hrSyPDi0d+yP3L0a
	 gsGO+JQ3wddopo2o1jXmHq9A8dHn1uDPUON5YVuuOUFuisYrs304i24RfJ6gBc9k9q
	 bwNDlyMppa3e4XhmBpUqdzevG808YZxzcLs4TfC8kLDx9BuYL3YIutZAeCCWTfF9st
	 uKL+h4wHvsiHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 015C360A46;
	Tue, 22 Dec 2026 23:04:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 822B6352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:03:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 69D2980E0F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmcR9SJEI4Ur for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F61A80DE7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e2e; helo=mail-vs1-xe2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JUoC6vdr
Received: from mail-vs1-xe2e.google.com (mail-vs1-xe2e.google.com
 [IPv6:2607:f8b0:4864:20::e2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F61A80DE7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:03:57 +0000 (UTC)
Received: by mail-vs1-xe2e.google.com with SMTP id
 ada2fe7eead31-7dbbe2c9569so442210137.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 15:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797980636; x=1798585436; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aSCvbXABn51WhxMvnUp5uTHFydvWh5LIrByvmtePkCU=;
 b=JUoC6vdrT1UkbCwZrbiUNzdcbaBFdZ0Yc0bjTGP5fpPgnMC5Hbh0oxq0RhNW8Ory2p
 QQWIajTPLrOD0fTorEfsKH04842utPPck9RF3CJcONYo53tmJOucFuuGeDxB5J/EFA2l
 7RIQj7TAegiP8MksGHvyGcVzy0XM0bpphuoWlsusLY+0Q8RfxZ4TTPfTY/PRfPrCzlfU
 /uW6fmP3DVHWmS4+HuXNkwG+k9862PlzsqrRh4Q8EvpgvbhoHUUpX3DMkBzN+eTRmBes
 JafGa192Mo4S2DToK06RLcowMLY9XMaH8kayg8JOKiSPn7KWFqwGcFyIMU+7Sv+IHCKN
 Nh5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797980636; x=1798585436;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aSCvbXABn51WhxMvnUp5uTHFydvWh5LIrByvmtePkCU=;
 b=JvifVT1hFgIjGOH1gDVlu/vVrfG2RYV9ch4YspuUYssGIj6xYBoP9D3bLNe5rJmW2k
 PCdPCmi8N92mTnSRlu73iu+uWZQiaAP4e9TyFysVjoF0s/S3lGW1g3OcYOnOIfjT+8zG
 nd5omGa7UKGRUFR9gX3EMn2pYB/2sk/FyFhT1/lW/C97BETvRICetkrrvyjG7QfmZ/gP
 B+jn/N61YMh1/A8AYCR5P7NHcYRO0du6XQfkjohPx6vI/ipz6Po9Y46Wn4nl4Uw6CJoV
 uDxYWe3gbndgjKjEOxFE3qhibuMCFBK1htVSLEqj2BMvIgwlSRcxXhIV0+I3bfI6ZEeJ
 hk4A==
X-Gm-Message-State: AB4q+uFTzTsCfW96vXIA1bASqNpe8Osw/GCRJqKz6V+GvXN6XgetRCF0
 B+/tXBFihxY9+1bPTPuPkxp5MRL63ltpjVA+/e3h6lzqHuWye9oEcXMVt5uonV18oCcWJfJFJQG
 CZXZk5fVXEuCMWIKCGNsvhc7UHAHJsuSMtZOF/Gg=
X-Gm-Gg: AZFdTZcb0fsfFQ2ueqF1qQYtsACLxM310P9eFN63tddy5/08ObKYfmYjZB5qB8JkJxH
 qUm9wtTrRmKDcWzsneQhzp6uyDqx8syNEcFsYg/E+FKI8iE1YdVXqTpGg43bUxsLhEfQXhJ+eWh
 Pmp7BjBBphOreJvdwmQI3/FSzIuZeI0O0BzTuT7ujmZE0P5I1k3CW5vQ+XYACt8SWFmRypgScCD
 tNJi5zq2UGkMnRbv23+HsPP7DNMMGovtJEQ17+ZpNqHImkwJ8n6PN8U3QbW5V2GgkIX3x+L3j8t
 RpJYcQxOjkHV79UuSbtVyBU0+6UgCYRyMTfBVakNof2IFcs9l/nf3maLVzOLlBTtiDW/iICkdaL
 jUxUjxiEKIYIpm6PWuCGCdZL7cutVUWPv/ZjqPrR2OplyPzlrwHa9gfX/jFObL1VpyWJrugQlrT
 A+VH2enoUSou5COLBc3o0d49zA/05/tTTYQXPc2GRypHFiJZP35BQn0JNLhN3P74kJCI1KYu/O5
 0kbHxVz0+ikR9YvcQY2yjYouwOdJWnVZiUuaBvzHVwiEFJ8Efj5
X-Received: by 2002:a05:6102:3f41:b0:7c3:8150:83e7 with SMTP id
 ada2fe7eead31-7ddc00495f2mr1061474137.9.1797980635726; Tue, 22 Dec 2026
 15:03:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260217215539.4116167-1-james.hilliard1@gmail.com>
 <20261222225333.1490570-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222225333.1490570-1-giulio.benetti@benettiengineering.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 16:03:44 -0700
X-Gm-Features: Aa3M54qAS24DsJxeOVScqCMTcFLbINBcErVMiArJNeQU5vwYcHIX7o79cjVC3eY
Message-ID: <CADvTj4rv-ovcSWMb6PfUCXNyZiFw6cY2rMoC=XOD2gAQ3CyRTQ@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH 1/1] package/python-nkeys: new package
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgMzo1M+KAr1BNIEdpdWxpbyBCZW5ldHRpCjxnaXVsaW8u
YmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IEhpIEphbWVzLAo+Cj4g
T24gMTcvMDIvMjAyNiwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6Cj4gPiBTaWduZWQtb2ZmLWJ5OiBK
YW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KPgo+IEJ1aWxkIHRlc3Rl
ZCBvbiB0b3Agb2YgY3VycmVudCBtYXN0ZXIgKDAzMzQ5NmUzYjYpIHdpdGgKPiBib290bGluLXg4
Ni02NC1nbGliYzogaXQgYnVpbGRzLCB0aGUgdGFyYmFsbCBoYXNoZXMgbWF0Y2gsIGFuZCBua2V5
cwo+IGlzIGluc3RhbGxlZCBpbiBzaXRlLXBhY2thZ2VzLiBzZXR1cHRvb2xzIGlzIHRoZSByaWdo
dCBzZXR1cCB0eXBlCj4gKHB5cHJvamVjdC50b21sIHVzZXMgc2V0dXB0b29scy5idWlsZF9tZXRh
KSwgYW5kIFB5UEkgbGlzdHMgcHluYWNsIGFzCj4gaXRzIG9ubHkgZGVwZW5kZW5jeSwgd2hpY2gg
aXMgc2VsZWN0ZWQuIE9ubHkgc21hbGwgdGhpbmdzOgo+Cj4gIC0gdGhlIGNvbW1pdCBsb2cgaXMg
ZW1wdHk6IGEgbGluZSBzYXlpbmcgd2hhdCBua2V5cyBpcyBhbmQgd2hvIHVzZXMKPiAgICBpdCAo
aXMgdGhlcmUgYSB1c2VyIGNvbWluZywgZS5nLiBuYXRzLXB5Pykgd291bGQgaGVscAoKSXQncyBk
ZXNjcmliZWQgaW4gdGhlIHBhY2thZ2UgaGVscCB0ZXh0IGFscmVhZHkgc28gbm90IHN1cmUgaXQg
bWFrZXMKc2Vuc2UgdG8gZHVwbGljYXRlIHRoYXQgaW5mby4gQnVpbGRyb290IGFscmVhZHkgaGFz
IG5hdHMtcHkgcGFja2FnZWQuCgo+ICAtIGEgREVWRUxPUEVSUyBlbnRyeSB3b3VsZCBiZSBuaWNl
CgpDb3ZlcmVkIGJ5IG15IGV4aXN0aW5nIHdpbGRjYXJkIGVudHJ5IGFscmVhZHk6Cmh0dHBzOi8v
Z2l0aHViLmNvbS9idWlsZHJvb3QvYnVpbGRyb290L2Jsb2IvNzk4YWRjNmVkODJkMTg3YWM1ZTE3
NDY2MDA4YTZmZWZhNjc1OGM1NS9ERVZFTE9QRVJTI0wxNTkyCgo+Cj4gV2l0aCB0aG9zZToKPgo+
IFJldmlld2VkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2lu
ZWVyaW5nLmNvbT4KPgo+IEJlc3QgcmVnYXJkcwo+IEdpdWxpbwpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxk
cm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2J1aWxkcm9vdAo=
