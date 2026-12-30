Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7722C606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jV6XWw+s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNHaXKW2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4AA1B605CE;
	Wed, 30 Dec 2026 12:39:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T2Swf-68HhsS; Wed, 30 Dec 2026 12:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6833D606B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634348;
	b=kf7O0jNnC6VpNsnxyhiYFla5ao5ioYsri+xPeD1yKgR//KXmZHP3B4lKbCn7BdeN0Ffy
	 TdSI/Vmk6PnQPnkaKeGA+DuFKguweySV3vCJzhqgbvsZAXssgaRjAvpyav7fHYa/tdifn
	 GPSvRfIvtJx+YPWTU1OAZy1TEr0lrTtKdwBqij7VozO73TsunC4UaYWMIy5Yv1Xjhi4lq
	 PHKFvYZ7970baM7ooqkWucjwoIqDJzIEWwVCfVQYfr1EdEdez476tMMvHnwXUJyYkla8Z
	 yu4I8DqvE5ykSHaAhnYo1csWD4VkfQ6Kh56eCmREDwq8jjApz8zD3BEH8mCyYGMw4xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=neFNL7/uXhSi9TgN/Rc+yz9uZ9KxzVnEzKr0Gc121Pk=;
	b=ci2qEttiPMoyHkGDGC1Xm3RqqrDfpjS1BXGPv3shfkuYTiKa/akpmuiv0uDnaWsEA4FB
	 DnsfLxG0zpcmypZrxZsBQZiUgJXgJtbxb9hRKqRbJGZBE1LA1iTpYclfNZHWsPcKhni36
	 w8gPqF/depmBS00nTFsQlgbUNl3mimhXLTtQPF/J/ST7JQBxSOYtzB9U2EOcWGDqE3m7O
	 U3/OlRkQiEfci/mEmeeeV0IKViwF6DdY5/1wypN8iNzA1CsrWO+YjzmfR6RZHosAz1hDp
	 ZhhTQQJQ1YwWpitUV6ZeteLsYrK28+jatSPdqtsBK95eW0aewVCRFKX3sdzDgkJh5UA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNHaXKW2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634348;
	bh=neFNL7/uXhSi9TgN/Rc+yz9uZ9KxzVnEzKr0Gc121Pk=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jV6XWw+s3f7VYWxJmznY53VhZYjcWeWxNkAgJHrOFTbbkhHZ/MKJNElzDj4SA3+a2
	 9cpwMULJ4bKAa/VN2pxNTcdkLoAX/xHBDIa3I+BAuKuyza/thdNjNOgbyC7URu7PBc
	 ZzUzx00lWPPY3rgcZZ2Zh5bxCYGWvNoapCT1YRdOFS8qmNSVJNuJbDiZqQDgRbjkZv
	 aE/RfsrKEHqgQQXWQzFWdzI1pupkGbG/qUXnHeja0W++fkQ4TqCrRymM04lGrRLvo6
	 m2jmKHRrvW/gwNEvGMycFGJYdvf2jwwkZ6pYwSYAgtARMNCTRXol1H6YNviFQiY1Y+
	 86SX4k2YBxYNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6833D606B9;
	Wed, 30 Dec 2026 12:39:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DBD991C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:39:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42101606BF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:39:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QlE-QNBUAV9e for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:39:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 02004606B9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pNHaXKW2
Received: from mail-lj1-x236.google.com (mail-lj1-x236.google.com
 [IPv6:2a00:1450:4864:20::236])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02004606B9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:39:04 +0000 (UTC)
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-3bed8664bbcso59537141fa.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798634342; x=1799239142; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=enGPGj9TwKviWgt0eTThW086RtV21iHXeWjzu49LEhA=;
 b=pNHaXKW2n9/eiawfH+rEGbA43YAfnaUUjMO7iKR0C1ZMjEx5B+PVEIGslmLsI+UBTt
 DEheak2PN8wYx40xJpHbclFxByqUpmP5wta7oAv4guYE3A32KEqgisFWshwixlHy1ioz
 NQfsBRfsb0UuWY5/sdZ5lFrYSnngozzRs5lGIID3LKFdBk6UEVXIy13UziaQLmAPGvRY
 wmBvw8oPP5RKc4KmXGCTJP9NuIGy4vguuEgTzxVhG6NpZuDFSn+k2GZbG0BRNiqf4i71
 4rr9ahALa6fpyME6ky3oQxNh8gfGYaoJsC9SAEYADyzNOgSMuIjSNAbrSgSwK8BfMtT5
 8wug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634342; x=1799239142;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=enGPGj9TwKviWgt0eTThW086RtV21iHXeWjzu49LEhA=;
 b=ViRrVJG3RWKCI9f/S8oqItRZvTEIlXVxT6LJpanr6nJrbSzg/ChSbZZMBjWijWBW4X
 MJ4069Vxo1BC7OG88DiQmj9xonA8eYPYv73UGzfIkHrb3vsnLd4RuEybvEF6X+Hx8dHX
 7D5zn1JalkxNRBPsT/iFacC/p2VKeojrNHJBIoPhxXlnjVf8NILqNl9IBmLSnrhDpBAu
 OVWr1++XoZHFn/y497H/FUbL3OaRmmLzEjTdsx44FOJCI3bh8AIPbRU6VugeZ+UtvhWe
 SfImu7HwIgFt73WFB/rmgAxQ2ZtxKjsTzxF/mWpDbpKWTxRNC7inVVdxGJKv7GB/Wy0Q
 Dnjw==
X-Gm-Message-State: AB4q+uEzEMCeU2TUs7f6D2WvXCQN+qYnhX7SqtI9M0difh0CbaiofrIL
 dfZrh6bRcTzmg8rcbK6GYyNEZbUK/p9qYGcvyGY76rRVyJkoLnhz8RW22/VuYBBvOPRfSZXhg8P
 Ea4ZLCXQsQdCIWvsiT0zs633Pa3Q7H5H+JPRw29c=
X-Gm-Gg: AZFdTZfUsT7ZYQKBDuvxaOkMq0+ljkFKUZroI9OwDKogvGUipuC9pC1YZI0E1Bif7ZG
 hiKjVk/+S+DVxOZtzHInjrXsUAsLnpX/kkF5tVUmhUap62anYDxeigir1NhgvhAlEQI1+3hNuNA
 SuBHopUP4xVe6nQK9qiy81Y5WGcKw+Tg24Hn/d+kwOeY/QEo0qU7HVW72rd228G7vmtI81Z9NcG
 iGBUDrle+ZGdvIwT8fvtRsDzjK+xN2Xr7MBG+NV1XqwAPZsOPq9/LtVTfmerN5bv5t150ouChXz
 nQVgi53bB4is2NaRMJB2TCJEswdiMh8XTbEDz4mqr8y8zDriG2pIUKHhtQYaUJNv+M3vJiAtCW/
 1m94jf7oaskQjk8HdYquWYa9ZdTNlhMLJbAjiy7tYiYGh9HnoSfhFYK010eeT+nlZnKl0xh2du3
 cFSM8ULJ+s66A=
X-Received: by 2002:a05:651c:550:b0:3cd:4f11:3a1a with SMTP id
 38308e7fff4ca-3cd4f113befmr10588841fa.1.1798634341732; Wed, 30 Dec 2026
 04:39:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <auIW8EW-9Qo0NFXv@skbuf>
 <auyinlA6m22X6x6P@leo-ThinkPad-P16s-Gen-4-AMD>
 <ay60shw_bS-JVwlk@windsurf>
 <CANMZqkfQCzoGWkgS7xbVnvoyAOOD2Sr+DyFYp56Oc2V8ybAJhA@mail.gmail.com>
 <azTR1HYDegH3dIFd@windsurf>
In-Reply-To: <azTR1HYDegH3dIFd@windsurf>
From: =?UTF-8?B?TMOpbyBERU5JRVVM?= <leo.denieul.yoshino@gmail.com>
Date: Wed, 30 Dec 2026 13:38:49 +0100
X-Gm-Features: Aa3M54rgB3fgnOTli047sHFeFe-YpoCn8NiEZ8h2O0wTcYH4xCfanbu9BsbPews
Message-ID: <CANMZqkdFKwrYV7KAO_RB_yfYbgEAkLzX9nxjSg359Hoqc6LO2w@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Vladimir Oltean <olteanv@gmail.com>, 
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Subject: Re: [Buildroot] [PATCH v8 2/2] configs/lx2160a-rdb: new defconfig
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzLAoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LiBJIGhhdmUganVzdCBzZW50IHRoZSB2
OToKCiAgW1BBVENIIHY5XSBjb25maWdzL2x4MjE2MGFyZGI6IG5ldyBkZWZjb25maWcKCldoYXQg
SSBkaWQ6CgogLSB0aGUgZGlyZWN0b3J5IGlzIG5vdyBib2FyZC9mcmVlc2NhbGUvbHgyMTYwYXJk
Yi11cHN0cmVhbS87CiAtIHRoZSBkZWZjb25maWcgaXMgbm93IGNvbmZpZ3MvbHgyMTYwYXJkYl9k
ZWZjb25maWcsIGZvbGxvd2luZyB0aGUKICAgY29udmVudGlvbiB5b3UgZGVzY3JpYmVkIChubyBm
cmVlc2NhbGVfIHByZWZpeCBmb3IgdXBzdHJlYW0KICAgY29tcG9uZW50cyk7CiAtIGNvbmZpZ3Mv
bHgyMTYwYXJkYl9kZWZjb25maWcgdXNlcyB0aGUgQm9vdGxpbiBleHRlcm5hbCB0b29sY2hhaW4K
ICAgKGFhcmNoNjQgZ2xpYmMgc3RhYmxlKS4KCkkgZGlkIG5vdCBjaGFuZ2UgY29uZmlncy9mcmVl
c2NhbGVfbHgyMTYwYXJkYl9kZWZjb25maWc6IGFzIEkKdW5kZXJzdG9vZCB5b3VyIHJlcGx5LCBp
dCBzaG91bGQgc3RheSBhcyBpdCBpcywgc28gaXQgc3RpbGwgdXNlcyB0aGUKaW50ZXJuYWwgdG9v
bGNoYWluLiBJZiB5b3Ugd291bGQgbGlrZSBpdCB0byB1c2UgdGhlIEJvb3RsaW4gZXh0ZXJuYWwK
dG9vbGNoYWluIHRvbywgdGVsbCBtZSBhbmQgSSB3aWxsIHNlbmQgYSBzZXBhcmF0ZSBwYXRjaC4K
ClRlc3RlZCBvbiBhbiBMWDIxNjBBUkRCOiBidWlsZCBhbmQgYm9vdCBmcm9tIFNEIGNhcmQuCgpC
ZXN0IHJlZ2FyZHMsCkxlbwoKTGUgbWVyLiAzMCBkw6ljLiAyMDI2IMOgIDEwOjQzLCBUaG9tYXMg
UGV0YXp6b25pCjx0aG9tYXMucGV0YXp6b25pQGJvb3RsaW4uY29tPiBhIMOpY3JpdCA6Cj4KPiBP
biBXZWQsIERlYyAzMCwgMjAyNiBhdCAwODo1ODo1MkFNICswMTAwLCBMw6lvIERFTklFVUwgd3Jv
dGU6Cj4gPiAgLSByZW5hbWUgdGhlIGRpcmVjdG9yeSB0byBib2FyZC9mcmVlc2NhbGUvbHgyMTYw
YXJkYi11cHN0cmVhbS8sIGFuZCB0aGUKPiA+ICAgIGRlZmNvbmZpZyB0byBtYXRjaDsKPgo+IFll
cyBmb3IgdGhpcy4KPgo+ID4gIC0gbWlncmF0ZSBib3RoIGRlZmNvbmZpZ3MgdG8gdGhlIEJvb3Rs
aW4gZXh0ZXJuYWwgdG9vbGNoYWluLgo+Cj4gQnV0IG5vIGZvciB0aGlzIG9uZS4gRm9yIE5YUCBw
bGF0Zm9ybXMsIHdlIG1vcmUgb3IgbGVzcyBhbHJlYWR5IGhhdmUKPiB0aGUgY29udmVudGlvbiB0
aGF0IGRlZmNvbmZpZ3MgdGhhdCBzdGFydCB3aXRoIGZyZWVzY2FsZV8gdXNlIHRoZQo+IHZlbmRv
ciBCU1AgY29tcG9uZW50cywgd2hpbGUgdGhlIG9uZXMgbm90IHN0YXJ0aW5nIHdpdGggZnJlZXNj
YWxlXyB1c2UKPiB1cHN0cmVhbSBCU1AgY29tcG9uZW50cy4KPgo+IGZyZWVzY2FsZV9pbXg5MWZy
ZG1fZGVmY29uZmlnIHZzIGlteDkxZnJkbV9kZWZjb25maWcgZm9yIGV4YW1wbGUuCj4KPiBQcm9i
YWJseSB3ZSBzaG91bGQgY2hhbmdlIHRoaXMgdG8gaW14OTFmcmRtX2RlZmNvbmZpZyBhbmQKPiBp
bXg5MWZyZG1fdXBzdHJlYW1fZGVmY29uZmlnIChhcyBpdCB3b3VsZCBiZSBtb3JlIG9idmlvdXMs
IG9yIGV2ZW4KPiBpbXg5MWZyZG1fdmVuZG9yX2RlZmNvbmZpZyB2cyBpbXg5MWZyZG1fdXBzdHJl
YW1fZGVmY29uZmlnKSwgYnV0IEkKPiB3b3VsZCBjb25zaWRlciBpdCBhIHNlcGFyYXRlIGNvbnZl
cnNhdGlvbi4KPgo+IFRob21hcwo+IC0tCj4gVGhvbWFzIFBldGF6em9uaSwgY28tb3duZXIgYW5k
IENFTywgQm9vdGxpbgo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5k
IHRyYWluaW5nCj4gaHR0cHM6Ly9ib290bGluLmNvbQpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBi
dWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2J1aWxkcm9vdAo=
