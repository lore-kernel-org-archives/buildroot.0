Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3590606A336
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pAkxhdxo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Oe11npwC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 755BC80F3F;
	Mon,  7 Dec 2026 07:52:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OiUuHv_Ja_-q; Mon,  7 Dec 2026 07:52:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 47B5180F0C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796629964;
	b=o5+u52L2U58wVCzmoQOjFmx2VM/E78HcNZe5xvIMzLsbQP608ONjMtyOHZVVGA9xVv6j
	 LxRzUgNnR7ICl2opv2qS83NHTPI4rsaf0MMm61Q6V62nUS1YTcszoSMqV473JRi5gT0Ne
	 MQFm6ZxxSC+At9f189BFBwDiGp24cLIPjczU8HJdt+u6cOfKflbt4a/xoVVUJAYUGQMq8
	 ILcfbuzySJV102QJSblUsKsLXLnwadf/xuZU3I5t4l9v6VDXG4OqWi9ilo6sAcerzpvjr
	 0k6lvz+airXYHgmLav+/VFOHrYPYNAtL51FBjB1g2J0jewIv08IMuro6YL+btyaW1/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aGJ05CUWsE42riD1uEh5dlbAT6CsYZhKoBZtqDO0nig=;
	b=sDXMQtV2ux32dAEQedhgk+Of+B8jjAd3ZRaYcf7LuwwrQr2mriOa28a7o0fosJzNThYA
	 bHB1rfC1oZtyzFU0Vz5GzFqyrqINhOmfks1zoGkrH+3HC02v/jbc1pqPuTVxl2vn73RGA
	 uoVglu4Hu2JxmjN2WpeijXLvrOJtWP777csjBkP/f4k+toVXorNq1wXKdkfSpp2X1dGa5
	 JGKZXcULOmTND4sV49pHDiOxg8f40pHfZ39bj5OtTcd7C6yakunsS/nWpoea8AXqlJfLR
	 ta5AbkngD+fmBJ/gdo3vLgS1f5ZZ9pnYhgnKQBLNj+UKH8ibQ3FjVD0wCcQ0LuetNTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796629964;
	bh=aGJ05CUWsE42riD1uEh5dlbAT6CsYZhKoBZtqDO0nig=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pAkxhdxoEpYpq9FmwyEXjeyvmv6jCeds9hJ3XwSgsNcvldJdEevBvt0bf/TNpU3PZ
	 eQg544W14JsmXlHweBeG4ZZ0o/xjfhENzWMXfnTyOB1N9/izGqMh8R8CkcD4EeCPfK
	 VYQa8DeAF1EluDyY1UM0n0zrnGvnRhZnCsF389VqGke+SpmCrLhgpGWfsgRFQMi2Lc
	 WJqsXaPho1+Nu5idsF3gK/IOWqwria5bDb0ganV8TrBrAgsmc3R8Z1I5ecU7U88xfy
	 R0v2H4lBSfa6CzjowCwmNqcNEzsnuJfvL6c3/gv5mQLmUrs+PBretqTo6GiWLYJ+xW
	 8PRx4aah9scJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47B5180F0C;
	Mon,  7 Dec 2026 07:52:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27E7236A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:52:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2510F40082
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:52:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmItf3d8fYSe for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 07:52:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AEF8A40070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12f; helo=mail-yx1-xb12f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=Oe11npwC
Received: from mail-yx1-xb12f.google.com (mail-yx1-xb12f.google.com
 [IPv6:2607:f8b0:4864:20::b12f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AEF8A40070
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 07:52:41 +0000 (UTC)
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da3d03263so2672778d50.1
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 23:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796629960; x=1797234760;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DmO9wtn9Of7/9Ds31RetK4ZNqYq3xF8jkEFJaWtYUVs=;
 b=Oe11npwCVwOhTAWS14jpVZloBgk9hGAnbjjGkd3+SVgj2wtpcey3kv9i1zA6oKP0g+
 wJDn3qt3QhIyjeccPbq6aINe/G/EKUEXduW6mFd2C3KLxhjDpa5OVpbeWmdOT/PWghEK
 796I2n8pOdjI61FfuU+6PF43df9PqEVEKWV7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796629960; x=1797234760;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DmO9wtn9Of7/9Ds31RetK4ZNqYq3xF8jkEFJaWtYUVs=;
 b=x1pzdjhygsRKaafLdX94K1CWXSCATaVcml9gEDQ3grJv/rKczTP2R8x3TB9fF+5QlD
 4C0iA70lm3cVNmRvEbJbIrw2MIZxWdQspbDMrr5RW09nxt+lBCFMsclrxbmkD4hZSvlu
 Z8W5O+4l7M/Pa8dDdEq3u33X+R0uJoUCMl/WsxzG/7tMgxUwHx9tHnKcsa8XFjUyznau
 w1EwpqbJUuqQF3VR+T8PwW25prftPWLfwnHOYzXusdCnccGnznF8ADWhpdpsYykOmQta
 6ILs8DrIOLxItpvz6rvMPnFLb7zJnpjsqZojL8d6WZlCInWf1WWZEiMsGIWdwcnvrrjX
 nj7A==
X-Gm-Message-State: AB4q+uHFmrY54B03TiE8NlrmdupaTbZxSG6BZepgaQO519ZnQ8HxlGCI
 uV9+wqgk4OyP28xhR5QFThaSu+9G4oOUa9KWuqCnAf7BdszLPoQePINH9L/jdcyp0EW8ZbUSCBv
 5geJ7T9fWok/kFv9S+x70SKq9I/32HWxvadKJZx4jfC4ETkJRzftx8KM=
X-Gm-Gg: AZFdTZeLRT/06378KmU03O2+krd/NGj8YFXW3USMUVZoIJXpiDdtIf0wDUjck1QbxbA
 K+dOrZ5SzkS/UbY1Pch0BuoSa/w2jUNC5MrtC2bLIB54qn2ZZtusv8W5rfimOo2qjeK7N78kkLD
 pZmnOUX1DQ7/iqEYbWtlJwM06hIAVqdhCDiD/cq7nSvEKM9HUD+XZmauT2I3oobmsbMEwnBWypC
 lQ8KMDIcm8ldTkudXOofeCnXaw81AoBe0UlYxTs2VGVC8eugiVVke5LFXzHPJ49HceaDO3l278q
 8GdD1jnByJFBThCzYGTsGPpQ/uAivsFPHpTwwa2sdmyB2kY3GZvOj6nRi55aWifiBPMKfsDJyij
 V20J8GLW/xpINlyvc6nBY9dDnx/JjvT36oLO8oK1mEtAsOIEivkusuBxCjOyaj10CLQ==
X-Received: by 2002:a05:690e:1687:b0:675:33c4:52d1 with SMTP id
 956f58d0204a3-67f6a3bcd96mr3838498d50.6.1796629959962; Sun, 06 Dec 2026
 23:52:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029095459.4163256-1-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261029095459.4163256-1-dario.binacchi@amarulasolutions.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 08:52:29 +0100
X-Gm-Features: Aa3M54pKLQE0xu8dicLu19KLsDXTHmO6sv1JpdL8F166n3ZA8noop2Pva3GKUx4
Message-ID: <CABGWkvrh_Nk=4W+bH7XmeDX1G9awGZCvxqvK=y++7UmJ8QVuzw@mail.gmail.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, Julien Olivain <ju.o@free.fr>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH v2] package/drogon: fix build with LibreSSL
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxsLAoKR2VudGxlIHBpbmcgb24gdGhpcyBwYXRjaC4KClRoZSBhdXRvYnVpbGRlcnMgYXJl
IHN0aWxsIHJlcG9ydGluZyB0aGUgZmFpbHVyZSB0aGlzIHBhdGNoIGZpeGVzOyB0aGUKbGF0ZXN0
IG9uZSBvY2N1cnJlZCBvbiAyMDI2LTEyLTA2OgoKaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290
Lm9yZy9yZXN1bHRzL2JhZmUzN2NhNjhhOGVmNzI1YzdjMGQ5NTNmNmZkZWQzNWI5NGM3M2IKClRo
ZSBwYXRjaCBzdGlsbCBhcHBsaWVzIGNsZWFubHkgb24gdGhlIGN1cnJlbnQgbWFzdGVyLgoKVGhh
bmtzIGFuZCByZWdhcmRzLApEYXJpbwoKT24gVGh1LCBPY3QgMjksIDIwMjYgYXQgMTA6NTXigK9B
TSBEYXJpbyBCaW5hY2NoaQo8ZGFyaW8uYmluYWNjaGlAYW1hcnVsYXNvbHV0aW9ucy5jb20+IHdy
b3RlOgo+Cj4gVGhlIHRyYW50b3IgbGlicmFyeSBidW5kbGVkIGluIGRyb2dvbiAxLjkuMTQgZmFp
bHMgdG8gYnVpbGQgYWdhaW5zdAo+IExpYnJlU1NMLCBiZWNhdXNlIGl0IHVzZXMgU1NMX0NUWF9z
ZXRfY2VydF9jYigpLCB3aGljaCBMaWJyZVNTTCBkb2VzCj4gbm90IHByb3ZpZGUuCj4KPiBCYWNr
cG9ydCB0aGUgdXBzdHJlYW0gY29tbWl0LCB3aGljaCBkaXNhYmxlcyB0aGF0IGNhbGwgd2hlbiBi
dWlsZGluZwo+IGFnYWluc3QgTGlicmVTU0wuIFRoZSBwYXRjaCBkZXNjcmlwdGlvbiBleHBsYWlu
cyB0aGUgZGV0YWlscy4KPgo+IEZpeGVzOgo+ICAtIGh0dHBzOi8vYXV0b2J1aWxkLmJ1aWxkcm9v
dC5vcmcvcmVzdWx0cy9mMWM3YTMzNmYzZmFiYjJkMmEyNzkzOTMwNTczYjY5YmM0N2MzZWU3Cj4g
IC0gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzLzc5NWM5YWIxMjVhMDI5
ZjBkOTBhMjY3MTQ3Y2I2ZDZkODA4ODc2ODgKPgo+IFNpZ25lZC1vZmYtYnk6IERhcmlvIEJpbmFj
Y2hpIDxkYXJpby5iaW5hY2NoaUBhbWFydWxhc29sdXRpb25zLmNvbT4KPiAtLS0KPiBDaGFuZ2Vz
IHYxIC0+IHYyOgo+ICAtIFBvaW50IHRoZSBVcHN0cmVhbTogdGFnIHRvIHRoZSBtZXJnZWQgY29t
bWl0IGluc3RlYWQgb2YgdGhlIHB1bGwKPiAgICByZXF1ZXN0Lgo+ICAtIFJlbmFtZSB0aGUgcGF0
Y2ggdG8gMDAwMiwgc2luY2UgMDAwMSBpcyBub3cgdGFrZW4gYnkgdGhlIENWRSBmaXguCj4gIC0g
VXBkYXRlIHRoZSBjb21taXQgbWVzc2FnZS4KPgo+ICAuLi4wMDAyLXRyYW50b3ItZml4LWJ1aWxk
LXdpdGgtTGlicmVTU0wucGF0Y2ggfCA3MyArKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBj
aGFuZ2VkLCA3MyBpbnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL2Ry
b2dvbi8wMDAyLXRyYW50b3ItZml4LWJ1aWxkLXdpdGgtTGlicmVTU0wucGF0Y2gKPgo+IGRpZmYg
LS1naXQgYS9wYWNrYWdlL2Ryb2dvbi8wMDAyLXRyYW50b3ItZml4LWJ1aWxkLXdpdGgtTGlicmVT
U0wucGF0Y2ggYi9wYWNrYWdlL2Ryb2dvbi8wMDAyLXRyYW50b3ItZml4LWJ1aWxkLXdpdGgtTGli
cmVTU0wucGF0Y2gKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMC4u
MTgxMzE2MWZhOWZjCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL3BhY2thZ2UvZHJvZ29uLzAwMDIt
dHJhbnRvci1maXgtYnVpbGQtd2l0aC1MaWJyZVNTTC5wYXRjaAo+IEBAIC0wLDAgKzEsNzMgQEAK
PiArRnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQo+ICtGcm9tOiBEYXJpbyBCaW5hY2NoaSA8ZGFyaW8uYmluYWNjaGlA
YW1hcnVsYXNvbHV0aW9ucy5jb20+Cj4gK0RhdGU6IFR1ZSwgMjcgT2N0IDIwMjYgMTE6Mzk6MjYg
KzAxMDAKPiArU3ViamVjdDogW1BBVENIXSBGaXggYnVpbGQgd2l0aCBMaWJyZVNTTAo+ICsKPiAr
VGhlIEJ1aWxkcm9vdCBhdXRvYnVpbGRlcnMgcmVwb3J0ZWQgdGhhdCB0cmFudG9yLCBidWlsdCBh
cyBwYXJ0IG9mCj4gK2Ryb2dvbiwgZmFpbHMgdG8gY29tcGlsZSBhZ2FpbnN0IExpYnJlU1NMIFsx
XS4gVGhpcyBwYXRjaCBmaXhlcyB0aGUKPiArdHdvIGVycm9ycyBiZWxvdy4KPiArCj4gKzEpIFNT
TF9DVFhfc2V0X2NlcnRfY2IoKSBpcyBub3QgZGVjbGFyZWQKPiArCj4gK09wZW5TU0xQcm92aWRl
ci5jYzoxNjIzOjk6IGVycm9yOiAnU1NMX0NUWF9zZXRfY2VydF9jYicgd2FzIG5vdCBkZWNsYXJl
ZCBpbiB0aGlzIHNjb3BlCj4gKwo+ICtDb21taXQgN2QzYWFjODAyZmY1ICgiRml4ZXMgYW5kIHVw
ZGF0ZSB0byBUTFMgc3Vic3lzdGVtICgjNDExKSIpIGNhbGxzCj4gK1NTTF9DVFhfc2V0X2NlcnRf
Y2IoKSB0byBjaG9vc2UgdGhlIHNlcnZlciBjZXJ0aWZpY2F0ZSBkdXJpbmcgdGhlIFRMUwo+ICto
YW5kc2hha2UgYnV0IExpYnJlU1NMIGRvZXMgbm90IHByb3ZpZGUgdGhpcyBmdW5jdGlvbi4KPiAr
Cj4gK1RoZSBzYW1lIGNvbW1pdCBhbHNvIHJlZ2lzdGVycyBhIHNlcnZlcm5hbWUgY2FsbGJhY2ss
IHdoaWNoIExpYnJlU1NMCj4gK3N1cHBvcnRzIGFuZCB3aGljaCBjaG9vc2VzIHRoZSBzZXJ2ZXIg
Y2VydGlmaWNhdGUgYXMgd2VsbCwgYnV0IG9ubHkKPiArd2hlbiB0aGUgY2xpZW50IHNlbmRzIFNO
SS4gV2l0aCBMaWJyZVNTTCwgY2xpZW50cyB0aGF0IGRvIG5vdCBzZW5kIFNOSQo+ICt0aGVyZWZv
cmUgZ2V0IG5vIGNlcnRpZmljYXRlLgo+ICsKPiArMikgbGFzdE9wZW5TU0xFcnJvcigpIGlzIGRl
ZmluZWQgYnV0IG5vdCB1c2VkCj4gKwo+ICtPcGVuU1NMUHJvdmlkZXIuY2M6MjYxOjIwOiBlcnJv
cjogJ3N0ZDo6c3RyaW5nIGludGVybmFsOjpsYXN0T3BlblNTTEVycm9yKCknIGRlZmluZWQgYnV0
IG5vdCB1c2VkIFstV2Vycm9yPXVudXNlZC1mdW5jdGlvbl0KPiArCj4gK2xhc3RPcGVuU1NMRXJy
b3IoKSBpcyBvbmx5IGNhbGxlZCBieSBjb2RlIHRoYXQgaXMgbm90IGJ1aWx0IHdpdGgKPiArTGli
cmVTU0wuIFdpdGggTGlicmVTU0wgdGhlIGZ1bmN0aW9uIGlzIHVudXNlZCwgYW5kIC1XZXJyb3Ig
dHVybnMgdGhlCj4gK3Jlc3VsdGluZyB3YXJuaW5nIGludG8gYW4gZXJyb3IuCj4gKwo+ICtbMV0g
aHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzL2YxYzdhMzM2ZjNmYWJiMmQy
YTI3OTM5MzA1NzNiNjliYzQ3YzNlZTcKPiArCj4gK1Vwc3RyZWFtOiBodHRwczovL2dpdGh1Yi5j
b20vYW4tdGFvL3RyYW50b3IvY29tbWl0L2E3N2NjMzY1MWQ1OTUwZjJmOGFlY2VhYjgwZjc0ZjMx
ODcwZjQwMTcKPiArU2lnbmVkLW9mZi1ieTogRGFyaW8gQmluYWNjaGkgPGRhcmlvLmJpbmFjY2hp
QGFtYXJ1bGFzb2x1dGlvbnMuY29tPgo+ICstLS0KPiArIHRyYW50b3IvbmV0L2lubmVyL3Rsc3By
b3ZpZGVyL09wZW5TU0xQcm92aWRlci5jYyB8IDcgKysrKysrKwo+ICsgMSBmaWxlIGNoYW5nZWQs
IDcgaW5zZXJ0aW9ucygrKQo+ICsKPiArZGlmZiAtLWdpdCBhL3RyYW50b3IvdHJhbnRvci9uZXQv
aW5uZXIvdGxzcHJvdmlkZXIvT3BlblNTTFByb3ZpZGVyLmNjIGIvdHJhbnRvci90cmFudG9yL25l
dC9pbm5lci90bHNwcm92aWRlci9PcGVuU1NMUHJvdmlkZXIuY2MKPiAraW5kZXggZTg3NmVlOTdm
YWYxLi43YjZmNDJkODhkMzIgMTAwNjQ0Cj4gKy0tLSBhL3RyYW50b3IvdHJhbnRvci9uZXQvaW5u
ZXIvdGxzcHJvdmlkZXIvT3BlblNTTFByb3ZpZGVyLmNjCj4gKysrKyBiL3RyYW50b3IvdHJhbnRv
ci9uZXQvaW5uZXIvdGxzcHJvdmlkZXIvT3BlblNTTFByb3ZpZGVyLmNjCj4gK0BAIC0yNTgsNiAr
MjU4LDcgQEAgc3RhdGljIGJvb2wgaXNEaXJlY3RvcnkoY29uc3Qgc3RkOjpzdHJpbmcgJnBhdGgp
Cj4gKyAjZW5kaWYKPiArIH0KPiArCj4gKysjaWZuZGVmIExJQlJFU1NMX1ZFUlNJT05fTlVNQkVS
Cj4gKyBzdGF0aWMgc3RkOjpzdHJpbmcgbGFzdE9wZW5TU0xFcnJvcigpCj4gKyB7Cj4gKyAgICAg
Y29uc3QgYXV0byBlcnJvciA9IEVSUl9nZXRfZXJyb3IoKTsKPiArQEAgLTI2Nyw2ICsyNjgsNyBA
QCBzdGF0aWMgc3RkOjpzdHJpbmcgbGFzdE9wZW5TU0xFcnJvcigpCj4gKyAgICAgRVJSX2Vycm9y
X3N0cmluZ19uKGVycm9yLCBtZXNzYWdlLmRhdGEoKSwgbWVzc2FnZS5zaXplKCkpOwo+ICsgICAg
IHJldHVybiBtZXNzYWdlLmRhdGEoKTsKPiArIH0KPiArKyNlbmRpZgo+ICsKPiArIHN0YXRpYyB2
b2lkIGZyZWVDZXJ0aWZpY2F0ZU5hbWVzKFNUQUNLX09GKFg1MDlfTkFNRSkgKiBuYW1lcykKPiAr
IHsKPiArQEAgLTE2MjAsOSArMTYyMiwxNCBAQCBTU0xDb250ZXh0UHRyIHRyYW50b3I6Om5ld1NT
TENvbnRleHQoY29uc3QgVExTUG9saWN5ICZwb2xpY3ksIGJvb2wgaXNTZXJ2ZXIpCj4gKyAgICAg
ICAgICAgICBjdHgtPmN0eCgpLAo+ICsgICAgICAgICAgICAgc3RhdGljX2Nhc3Q8aW50ICgqKShT
U0wgKiwgaW50ICosIHZvaWQgKik+KAo+ICsgICAgICAgICAgICAgICAgICZPcGVuU1NMUHJvdmlk
ZXI6OnNlbGVjdFNlcnZlckNlcnRpZmljYXRlKSk7Cj4gKysjaWZuZGVmIExJQlJFU1NMX1ZFUlNJ
T05fTlVNQkVSCj4gKysgICAgICAgIC8vIExpYnJlU1NMIGxhY2tzIFNTTF9DVFhfc2V0X2NlcnRf
Y2IoKS4gVGhlcmUsIHRoZSBjZXJ0aWZpY2F0ZSBpcwo+ICsrICAgICAgICAvLyBzZWxlY3RlZCBi
eSB0aGUgc2VydmVybmFtZSBjYWxsYmFjayBvbmx5LCBzbyBjbGllbnRzIG5vdCBzZW5kaW5nCj4g
KysgICAgICAgIC8vIFNOSSB3b24ndCBnZXQgYSBjZXJ0aWZpY2F0ZS4KPiArICAgICAgICAgU1NM
X0NUWF9zZXRfY2VydF9jYihjdHgtPmN0eCgpLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZPcGVuU1NMUHJvdmlkZXI6OmNvbmZpZ3VyZVNlcnZlckNlcnRpZmljYXRlLAo+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIG51bGxwdHIpOwo+ICsrI2VuZGlmCj4gKyAgICAgICAg
IC8vIEEgcmVzdW1lZCBoYW5kc2hha2UgbWF5IG5vdCBzZWxlY3QgYSBjZXJ0aWZpY2F0ZSBhdCBh
bGwuIERvIG5vdAo+ICsgICAgICAgICAvLyByZXN1bWUgb25lIHdpdGhvdXQgY29uc3VsdGluZyB0
aGUgY3VycmVudCBydW50aW1lIHByb3ZpZGVyLgo+ICsgICAgICAgICBTU0xfQ1RYX3NldF9zZXNz
aW9uX2NhY2hlX21vZGUoY3R4LT5jdHgoKSwgU1NMX1NFU1NfQ0FDSEVfT0ZGKTsKPiAtLQo+IDIu
NDMuMAo+CgoKLS0gCkRhcmlvIEJpbmFjY2hpClNlbmlvciBFbWJlZGRlZCBTb2Z0d2FyZSBFbmdp
bmVlcgpNLiArMzkgMzI4IDA2MjUyNDYKZGFyaW8uYmluYWNjaGlAYW1hcnVsYXNvbHV0aW9ucy5j
b20K4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCVCkFtYXJ1bGEg
U29sdXRpb25zIFNSTAogVmlhIEZlbGljZSBDYXZhbGxvdHRpIDI1RCwgNDEwMTIgQ2FycGksIE1P
LCBJVAppbmZvQGFtYXJ1bGFzb2x1dGlvbnMuY29tCnd3dy5hbWFydWxhc29sdXRpb25zLmNvbQpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3Qg
bWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRy
b290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
