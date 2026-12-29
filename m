Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FFF606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jtFdd+GP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkjBVJAI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C698F40306;
	Tue, 29 Dec 2026 13:14:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CpU7XFvkvnOl; Tue, 29 Dec 2026 13:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C9601402B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798550067;
	b=r0Phx91wkQNjBgEFTtapnP4FTZLVDsnwD+BRMzNRGzURlYE3aICiIhGpZbiYsNpJPrzH
	 lUIQxtFnhsQR4dR4sSPpBuRqc+YbyXwWhiD2pevlw33nSbCpDMFQ8GRy+9Gvzu3S+ewAS
	 U1ZlKjevw+DoNhY7LUWumKvlG3X4wlv+pdjBFbUISW3OLfNr4iU4JLjP3W6ZK9F7OzWS/
	 UBKcV86n5Pq5MrJLO/iAW7L1X1UNtSqI6Mv8Xe74ssNR5iixnrSxIbBhQisXT33T9kHLz
	 wDyXCUFysOEW7KH+LbURncT8h2RkgbAJOY6Wc7B1JG8cWhSq6eZo5jBxUlA6L2YGhJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798550067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FFztGn/k1L6sXxhPd1D2l/FJWqxg1r1tLqyD9O7Dndo=;
	b=mO5GGG9iB1TrXq2l8QCRMKKrXboM6eWgt5737shum/BK/Dg2uUBlckaqEIyWQ4p5TO8B
	 vfRu7Dv9pk5sAYRmLQZFAivia7T0rsEInKZ7yLKPXCldzQL/YzMwMucJbRiE2HLtte1vL
	 d/k5uGHovqz9hKk/phBXPdmcXt1smhCuTaJtaLi3HMMsa2HJEfuC6CUTSlapxxcf/89Q3
	 ixxRqSbg80wR3yAMA3X/L3zaNzvhP8LhPsmFpUQhJWsnlcFmnCMISgrqhBiFudIn/3N5R
	 xBhdKWMt3cqpnFAAn+5cOnXRDm1+/zdJBFU0/7vGaVuGhp4yH5Vg7d0idtFESPlkUHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkjBVJAI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798550067;
	bh=FFztGn/k1L6sXxhPd1D2l/FJWqxg1r1tLqyD9O7Dndo=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jtFdd+GP1hlQIYs8WDQGCO/9a9ZuNhBUTVvi1B3NNpKKcSp5UhpRMaNjaNG0eZ42E
	 bKRkdVvSjzCwuIQwfl4HH3DjUYfNCNBwx8ZZdTYN3wPkdwEpqGOfs6D/X8VXpj0Qpy
	 yOG9xSoPBpFruqQKfIjhOpHHaWmIcByjm6GgVK53XVUCvQwVU9gJw+Gmm38YlB5AXa
	 TESJUiMGFZBQxwPTNAYmRAK2tupUIv/bOjJF1Cr9m1YgxR9mpehr+iJesqTfu6oIp+
	 JublT/TeM/cyaCEXG2aIX01CvyNdRyUd3DTa04sERnlTTf/837p0zGgqTNcKRktm29
	 kp/Fy2CX8lxdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9601402B1;
	Tue, 29 Dec 2026 13:14:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D9B6C43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:14:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BFE83402B1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:14:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dmVqrOMaRdWo for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CFF3640128
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=william.sherrer1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pkjBVJAI
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFF3640128
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:14:24 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so32910735ad.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 05:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798550064; x=1799154864; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6L4Sw5vFjkBEPQK/c5DgrC3aqgmckJtNBSDl2IqIneI=;
 b=pkjBVJAIGLw9UkVqqgQdvg7ump54x7F/mTOVn7V8ILC/7yBhdLPqly8IkwfQ64iXor
 lyu3XzJfT0FwJ5GNXNfWcFczcBCKbHtzuOqgCzMdNOB0GDdXyszJ/oCjp6wXsexMuP5G
 c1F+wHGZksjG/aKs7tptP33x7CZWOiJvmlXAKr4YNlVuHBlihUXRdrSr+9oNl38xc+tR
 zY+jbTvBr2DktCNQwgnezzQK3db+YU5cSA4dXqoGJO5f6zvKSA653hE3vw9pE3qakJtH
 fvGhRbkynb6FwI1WGLgT+jWAStNif9U4w3wKvlTJb/qUjLRbRhvyuFxz1Q13W7TVpQAX
 Jdfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798550064; x=1799154864;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6L4Sw5vFjkBEPQK/c5DgrC3aqgmckJtNBSDl2IqIneI=;
 b=HMwfzoZFKQne54L4hpX6GzEZ1a4tZo2nSIYddGxwLrwthngQI0WftDvX2ez2Ptczo6
 QSMNVfgEwsHFKcfZDEnBniGmmJbSGLzAQvk7hj3vsigt3rsAOgadWnYWem5aZdAhinjF
 YkoqusX4ducDdEIr60vfaA+gA6k5EFupkrrqUgOLsPkb/gjF6PRF8tAPejTp9QRg/5RP
 nKekaZcgyRbPDhW0uq77nIMqfT6DIS3ijnyearGzyBpdYKgwsChlJiF6OghXkXG/1TJt
 ILVCvbzJqH0CNkifJAOTvZuF6wZpOm7VUzeLLDkLJdMT6xhVDwHtBC++TWAKSLGury5L
 ncQA==
X-Gm-Message-State: AB4q+uHWekmL+PHkWKiF7ojd40bPNZY204+XdjHtbS+q9OMq1yi/toVj
 3hDeKSRsz6dqzkUlKTnk+yKh9gBS6/4mis49Fdf1Gew7Ix9wYXLZq8gevppyBMN3BX2nkY4e97M
 3i1jGEL4Apil4sdLpz3nZBb/A6lPuLOy+tr8z
X-Gm-Gg: AZFdTZd9PfxSFBMhXu7j1kBsTO1Y6M/FcVEh2655/5mTk976Z5hDO0N3gtwS1o9vgxD
 ryWIWoCQDKxm3qEYvNW1XJNbtpvnQDoqZK0HcB3urtYCzgmlPRO7CqdCVtSG2qg6GwEZj9CkadD
 dbFCrrM4n5RsS6xug8KsRWv69PH8wAsDzWF295kkLlT6My6sR5Rs/xxBZ4bEboVvhmYt+Po5CJG
 XRrAcgvAxMBH1Di4YodGU9UuLlz9i3nwRTdZOJ/ou/GjY/QA5wjStwnDHatJV5FdBK/Dx9kdF+m
 fHqkD0AOx+YHSu6RfALL9l5CFFDiEm35Lpvr9tCdCsfatB4gJiEL5s3D4oyb67a0MQoPps2DKy2
 awbXqQVoPMiS8h0jHRwMGU3A7keNEVMVBxeLnuwuJKJhfnA9/R5qFhCpkk0Re3icH1pP9gY+jHE
 UipCpoX9rUWAJ9zhSe
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id
 d9443c01a7336-2f772110c91mr175109055ad.7.1798550063795; Tue, 29 Dec 2026
 05:14:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
 <20261228175614.3709502-1-william.sherrer1@gmail.com>
 <azN59xCoPqlzhcRW@windsurf>
In-Reply-To: <azN59xCoPqlzhcRW@windsurf>
From: Will <william.sherrer1@gmail.com>
Date: Tue, 29 Dec 2026 08:14:12 -0500
X-Gm-Features: Aa3M54rY5O5tuenZNK7YFeklsaKg6mOC0JZlNUThqp1qCtXaIXC78Jlgjbrajhs
Message-ID: <CAAbgDwrs=EuZ3VSV45z0GLRGKRAChvcEYKTz_SOQUBShYdamUA@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v2 1/1] package/pkg-cargo: add support for a
 crates.io mirror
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

SGkgVGhvbWFzLAoKT24gVHVlLCBEZWMgMjksIDIwMjYgYXQgNDoxN+KAr0FNIFRob21hcyBQZXRh
enpvbmkKPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOgoKPiA+ICJjYXJnbyB2
ZW5kb3IiIGlnbm9yZXMgY3JhdGUgc291cmNlIHJlcGxhY2VtZW50IHVubGVzcwo+Cj4gV2hhdCBp
cyAiY3JhdGUgc291cmNlIHJlcGxhY2VtZW50Ij8KClNvdXJjZSByZXBsYWNlbWVudCBpcyB3aGF0
IGNhcmdvIGNhbGxzIHVzaW5nIGFub3RoZXIgc2VydmVyIGluc3RlYWQgb2YKY3JhdGVzLmlvLgpU
aGlzIGlzIHRoZSBkb2MgSSB1c2UgZm9yIHJlZmVyZW5jZXMsCmh0dHBzOi8vZG9jLnJ1c3QtbGFu
Zy5vcmcvY2FyZ28vcmVmZXJlbmNlL3NvdXJjZS1yZXBsYWNlbWVudC5odG1sCgpJIHdpbGwgYWRk
IHRoZSBzb3VyY2UtcmVwbGFjZW1lbnQgbGluayBpbiB0aGUgaGVscCBzZWN0aW9uIG9mCkJSMl9D
QVJHT19NSVJST1IgbGlrZSBob3cKR28gYW5kIEx1YSBkbyBpbiB0aGUgY29uZmlncyBhYm92ZS4K
Cj4gPiBgLS1yZXNwZWN0LXNvdXJjZS1jb25maWdgIGlzIHBhc3NlZCB3aGljaCBtZWFucyBhIG1p
cnJvciBjb25maWd1cmVkIGluIGEKPiA+IGNvbmZpZy50b21sIGhhcyBubyBlZmZlY3QuCj4KPiBB
bmQ/IElzIHRoaXMgdG8gc2F5IHRoYXQgIndlIGNvdWxkIGhhdmUgdXNlZCBjb25maWcudG9tbCwg
YnV0IHdlIGNhbm5vdCI/CgpZZXMsIHRoYXQgaXMgY29ycmVjdC4gY2FyZ28gdmVuZG9yIGJ5IGRl
ZmF1bHQgaWdub3JlcyBzb3VyY2UKcmVwbGFjZW1lbnQgdGhyb3VnaCBgLS1jb25maWdgIGFuZAph
IGNvbmZpZy50b21sIHVubGVzcyB0aGUgYC0tcmVzcGVjdC1zb3VyY2UtY29uZmlnYCBmbGFnIGlz
IHBhc3NlZCBhcwp3ZWxsLiBJJ2xsIHJld29yZCB0aGlzIGluIHYzLgoKPiBUaGUgcGF0Y2ggbG9v
a3MgZ29vZCB0byBtZSwgYnV0IHNvbWUgcGFydHMgb2YgdGhlIGNvbW1pdCBtZXNzYWdlIGFyZQo+
IGNvbmZ1c2luZyAoaGF2ZSB0aGV5IGJlZW4gd3JpdHRlbiBieSBhbiBMTE0/KS4KCkEgcGFydCBv
ZiB0aGUgY29tbWl0IG1lc3NhZ2Ugd2FzIExMTSBhc3Npc3RlZC4gVGhlIGFwcHJvYWNoIGlzIG1p
bmUsCmFuZCBJIGRpZCB0aGUgdGVzdGluZyB3aXRoIG5vIG1pcnJvciwgYSBwdWJsaWMgbWlycm9y
LCBhbmQgYW4gb2ZmbGluZSBtaXJyb3IuCkknbSBzb3JyeSBmb3IgdGhlIGNvbmZ1c2luZyBwYXJ0
cy4gSSB3aWxsIHJld29yZCBpdCBpbiB2My4KClRoYW5rIHlvdSBmb3IgcmV2aWV3aW5nIQpCZXN0
IHJlZ2FyZHMsCldpbGxpYW0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpo
dHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
