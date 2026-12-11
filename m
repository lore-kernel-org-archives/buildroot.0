Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BAD606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pYnh/FNV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLnkEiTh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8390A60B02;
	Fri, 11 Dec 2026 17:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDLIaaY_fpd5; Fri, 11 Dec 2026 17:24:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 934D360AEE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009847;
	b=XkbW9CAKmrhqTfTgc2LEETmewk/+hicKw81adaVLBoaoM7zCASc+Siq5+VRaZjyQeVy1
	 AYAtHBE47/0VbcO7LzGFnVTDciiXjLyICxHFbDlQ8mSv0vK9mTldwldq5dELrK3CLxe5c
	 iSiIJtvbqsa29z/28pb6CmOhUdxqTWFPvSGe1WUkLlMnQSzJJEss8jIrv8IKbYUBDzYUo
	 SwOxuBkME5vAAcyzhmUmkLGcKl2+3LxGhLmowllHoEqSLXKWwpKgwTMmA1uRpEvYaue9/
	 OZfXozq8/hcHEX1ZAF7WzOQ8tWMth3gDnxi9IDC1/2tYcUZ7ti7k5DH9yFN8r8bSZqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Date:References:In-Reply-To:
	 Message-ID:From:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DuW0IQikQvqJnxSf2mYiKDzaCf815UQIyCQvjdUGtLE=;
	b=fUIQ0fEVV7gyoJmn98u92oa6nq58mc6+IrMp0OCF5bX2LYaFxD8U9dxUgqBQq1Hw+waO
	 4UKodAKTkW2k7MLgOVy4MNn/gc5hShsRHeuo98NvZPj9TQrF+BrW2uDy+hAGrVX5Wg+0W
	 xyZWbumxmQNj3GDB0FMsb0PCWHhGeeqPXuug4hPQH4uwivZiQSGlMuRaV95CeL3GmJwSC
	 ridlTQJKmRZG87du3U4CeCoFb0/X+C+6/+zS8YKbmv0wdxKhqViCdObOy4JW4e5mlwUO0
	 bwcT8LKRV/FYNOzFtD+O02Xjs1J8oWlkBqW7DJ6O5lOdahtLZBKlrf6vV2WmiUU054w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLnkEiTh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009847;
	bh=DuW0IQikQvqJnxSf2mYiKDzaCf815UQIyCQvjdUGtLE=;
	h=Date:References:In-Reply-To:From:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pYnh/FNVmJQzCUhf7jwtpkFzx9pXZynpEsDHMc0YEzRcHKrIIc3ROSyAv26AL/nKa
	 0Qq0vqJHdKDYPpOEHoWozh8VYHSIvu/5QEBrZhWwYb8u8VYe6QfE1bWQyX1rS13E9S
	 8Ee9YCfdhAAxUy9VxDKyDsJ6X7RCR8n4RCedKoNgbko8BjwIunLXyUB/3C1G+I4nRn
	 yPAWvd1ApEGx9/pxb8q7zLSa4nj54AALUidLPOoZ2au8n7+CNpHkjlpfwlCXTdh+q5
	 QBcC8vfaXRT8Pws6cfIS/3QUNQdbSajH9/K/BYyHEw2ubu5If6bLQNNiQLua/9zLiq
	 tuzDHpgmc/vKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 934D360AEE;
	Fri, 11 Dec 2026 17:24:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DC44364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:24:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8FFF160AEE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zMA-k8yQnOGd for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7BED6066E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iLnkEiTh
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7BED6066E
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:24:04 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-53ec2cc397aso753816b6e.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009843; x=1797614643; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:in-reply-to:references:date:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=u0SESnu+D89dY6m8pFq01zdIb115TdauCUzw1VjfP7g=;
 b=iLnkEiThyROd5NCPz5KVmJRebZ5xL5AmyenfqV1fRVjb5q1MNlMinn3BgxW07wPgKt
 zWZU82z4EPCgcX8j2WONQSiRQCx2PIesleE6Fbf3RmB+dkIqBT5+LpEOPlSoEe3XemAv
 RxXCX/90N6byKJ927kK2yDCw7sQ9aE0uy7uFaAUq19KCPhfh5n+yVn7s5f1ez7g/zovK
 7Fbq33hKZXhnYIMCkKsRhghOTGeXe2xBDEPumxQaStcbZjEdSBnST5tOSWhjfEUkikUz
 6b66SZpzQb2TpaW0SddrhQGivCfDBXBXz6Vupd8dDRESa3swIYzghYBT2QK0ujZJ/nHU
 +cgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009843; x=1797614643;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:in-reply-to:references:date:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u0SESnu+D89dY6m8pFq01zdIb115TdauCUzw1VjfP7g=;
 b=0yLNJszJWrqlxTy1glf8s5RstKWY7I0LjG7DfskM5ZsOehJK8dZAlIQK+OCrXOkWiA
 mJoIaaCB2IvE62DlbSaT3m78oihYOgiDvl+9k8IWzmfgsTXassn8Qev3h8o9llRrixjM
 1vziLhiarsSaEj1AMjhdphXY3yswBtTlyvCqG7FuwttBWJENjBKVd5mPlS/L06GHlxRt
 N3sk29PoHSlbAyBF2C6LXbwsIPXd3IE/NlOsc0oY1S+AXBGP1pfc5Qa+XdQoVRYzVjDq
 OuDozjASQH6O2Z51/VuiARf4c1zegY4Vu+VrD88G1gipLGQQ3qYOBQG65ecBcTRd6pYx
 anZA==
X-Gm-Message-State: APuU4Z9anGYslRXjQgLRDi/kbyfDHbs/OFEHXFxj2FGDgnQLvNwp5+Ht
 t0w6alT505r3okUuhQ5QWR14Xw9kBnsVDT0+gUC9csfpSqEMfOr00TMvKfdzLwH5Kx0=
X-Gm-Gg: AZFdTZftyHZ3MAgkmpjUxxLJ3RUU5SIUmq/09r+smAurN7cYhOKrgCvvuKKNoIVHARp
 7vaoYNPcJYLxbEO9lVjw1/IslhtEiyRHC0VMfWGpfXXFmY4bdwAlVkz8WZd8IC+JvoIOsHubPo1
 v798jbf43j0lXXMIXbfmgEm5wUxZ7pd4fkYqX1TIH3j+o9dObyDBwECa1Iiy0vXSvBUcD8R/edW
 3RkFNaAr+9mp0GnqH6G6R+Dz65xhdgbhQckw4dWwy9X/8GGa45oSIzTtu+UuH9Degs1FCMN3c70
 Grb4ISMIpbeTLmPQwIkLm+uP2IqNc5JOikQFiFewvQvZ+68brpUt7EADb9WMWPPYUtq1TBIArig
 EPXhO5cWGgcruVHIC1CAHxTaLt/rXIZ4jGeo0A5Rs1SVCSG+CGlsfs90cODegCKWJBB8mj4FFYb
 YGyaxg3qaxOvtDwNBxfm9qY+KDEKEMkozBzhsxLb6s/HzkhLt/KbBL8mqCWrLfr0qgrK7CdP8Au
 +UZohkvPBWYTkO7RuQASNVrhCOnsBOHjVu3kTjXeBoQaxTWaNkQ37kwtKWfvKyDQmjPHgm7Csl7
 L6CdBWTThDjYIJNq5nWbqTL6BCOfi1lUZaZj6YBQAzXV0zu+cNjEj6d864SgENXfOpnRoEtsnAk
 eJCCRLCJNaKT9HMekcgEPOJIZj9Pn3gQGx7cVkHuAOJY0d9dG7GzQfCcZFXjhPh8y3vPLR318nF
 Q+iIGvMDY+Bdqx6B03RZGc2N2XctctMA9LYT2cs5yHOVqj+pUvgT4QvGyCy9QknxmWcYE7xVFkL
 Jx/
X-Received: by 2002:a05:6808:1785:b0:57f:86d1:6b3e with SMTP id
 5614622812f47-57fc62de583mr4054141b6e.26.1797009843087; 
 Fri, 11 Dec 2026 09:24:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fce115acbsm1327802b6e.14.2026.12.11.09.24.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:24:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:27:41 -0700
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
 <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
In-Reply-To: <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
Message-ID: <CADvTj4rXp-oGjfuBjwG_8R7vC5ds5B-MsKSiyiy69SVoc14bRg@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Graeme Smecher <gsmecher@threespeedlogic.com>
Subject: Re: [Buildroot] [PATCH] package/python-orjson: remove package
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
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgNjowN+KAr1BNIE1hcmN1cyBIb2ZmbWFubiA8YnVpbGRy
b290QGJ1YnUxLmV1PiB3cm90ZToKPgo+IEhpIEphbWVzLAo+Cj4gdGhhbmtzIGZvciBzZW5kaW5n
IHRoaXMuIEknbSBjdXJyZW50bHkgdW5zdXJlIGFib3V0IHRoZSBhcHByb2FjaCB3ZQo+IHNob3Vs
ZCB0YWtlLgo+Cj4gT24gMTIvMTAvMjYgMjI6MzEsIEphbWVzIEhpbGxpYXJkIHdyb3RlOgo+ID4g
b3Jqc29uIDMuMTMuMCBpcyBhZmZlY3RlZCBieSB2dWxuZXJhYmlsaXRpZXMgdGhhdCBjYW4gYWxs
b3cgY29kZQo+ID4gZXhlY3V0aW9uIHdoZW4gc2VyaWFsaXppbmcgdW50cnVzdGVkIGRhdGEgb3Ig
YWx0ZXIgdGhlIHJlc3VsdCBvZgo+ID4gcGFyc2luZyB1bnRydXN0ZWQgSlNPTiBbMV0uIFRoZXJl
IGlzIG5vIGZpeGVkIHVwc3RyZWFtIHJlbGVhc2UuCj4gPgo+ID4gTm8gaW4tdHJlZSBwYWNrYWdl
IGRlcGVuZHMgb24gcHl0aG9uLW9yanNvbi4gUmVtb3ZlIGl0IGFuZCBhZGQgYQo+ID4gbGVnYWN5
IG9wdGlvbiB0byBub3RpZnkgdXNlcnMgd2hvIG5lZWQgdG8gbWlncmF0ZSBhd2F5IGZyb20gaXQu
Cj4gPgo+ID4gWzFdIGh0dHBzOi8vYmxvZy50cmFpbG9mYml0cy5jb20vMjAyNi8xMi8xMC91bnBh
dGNoZWQtY3JpdGljYWwtdnVsbmVyYWJpbGl0aWVzLWluLW9yanNvbi8KPiA+Cj4gSSB3aXNoIHRo
ZXknZCBoYXZlIGp1c3QgcmVsZWFzZWQgYSBwYXRjaHNldCBhZ2FpbnN0IG9yanNvbiB0aGF0IGZp
eGVzCj4gYWxsIHRoZSB2dWxuZXJhYmlsaXRpZXMgdGhleSBmb3VuZC4gV291bGQgaGF2ZSBiZWVu
IHdhYWF5IGVhc2llciBmb3IgdGhlCj4gd2hvbGUgZGlzdHJvIHdvcmxkIHRvIGRlYWwgd2l0aCB0
aGlzLiBUaGVpciBtZXRvcmpzb24gZm9yayBpcyBJIGd1ZXNzCj4gdGhlIG9ubHkgdmlhYmxlIHNv
bHV0aW9uIGZvciBweXBpIHVzZXJzLCBidXQgaW4gaXQncyBjdXJyZW50IHN0YXRlIGlzCj4gdG9v
IG1lc3N5IHRvIHF1aWNrbHkgZXh0cmFjdCB0aGUgY29tbWl0cyB0aGF0IGZpeCB0aGUgc2VjdXJp
dHkgaXNzdWVzLgo+Cj4gU28sIHllcyBpZGVhbGx5IHdlIGNvdWxkIGp1c3Qgc2hpcCBhIGZpeGVk
IG9yanNvbiByZWxlYXNlIHVudGlsIHBlb3BsZQo+IGNhbiBtaWdyYXRlIG9mZiBvZiBpdCwgdGhh
dCB3b3VsZCBpbiBnZW5lcmFsIGJlIGEgbG90IGVhc2llciBhbmQKPiB1c2VyLWZyaWVuZGx5IHRo
YW4gcmVtb3ZpbmcgdGhlIHBhY2thZ2UgYW5kIGZvcmNlaW5nIGEgaGFzdHkgbWlncmF0aW9uLgo+
Cj4gRG8geW91IHBsYW4gdG8gc3VibWl0IG1ldGVvcmpzb24gdG8gYnVpbGRyb290PwoKSSBoYWRu
J3QgcGxhbm5lZCBvbiBpdCwgZnJvbSBteSB1bmRlcnN0YW5kaW5nIG9yanNvbiBpcyBnZW5lcmFs
bHkgYW4Kb3B0aW9uYWwganNvbiBiYWNrZW5kIGZvciBvdGhlciBwcm9qZWN0cyBzbyBpbiBtb3N0
IGNhc2VzIGl0IGNhbiBqdXN0CmJlIHJlbW92ZWQgd2l0aCB0aG9zZSBwcm9qZWN0cyBmYWxsaW5n
IGJhY2sgdG8gc3RkbGliIGpzb24uCgpXZSBkb24ndCBoYXZlIGFueSBpbi10cmVlIHVzZXJzIHdo
ZXJlIGl0J3MgYSByZXF1aXJlZCBkZXBlbmRlbmN5LgoKSSdtIHRoaW5raW5nIGl0J3MgcHJvYmFi
bHkganVzdCBiZXN0IHRvIHJlbW92ZSBpdCBvdXRyaWdodC4KCj4KPiBJJ2xsIHRoaW5rIGFib3V0
IHRoaXMgYWdhaW4gdG9tb3Jyb3cuIExldCdzIHNlZSB3aGF0IGhhcyBoYXBwZW5lZCBhcm91bmQK
PiB0aGlzIGJ5IHRoZW4uCj4KPiBNYXJjdXMKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
