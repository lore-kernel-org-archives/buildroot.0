Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0C4606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qHhAsg8W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=J1LRbuQF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F64580972;
	Sat, 26 Dec 2026 17:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XQoiCX9U4vJj; Sat, 26 Dec 2026 17:17:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6B637808D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798305479;
	b=DHsuccOzzww5cc2hWK3IPwE3isqmzHUIbq2n3YqobrZUvLWGXkXJiQ5eBgCYwoBghbVi
	 0cPqrnuEo63P4xlqkZKihvliTN2h15sb2qxa5uwl/M5wEYjLyll9D6D68tDbgNyFmzjgh
	 nyhtBO9WVKydQ8nPYrmj6M0muwjiFZPJqwCoSAJlVKWjkFPf6nxDjVw1qgiHSQhDVhU97
	 XJgKfaEAQg+Lk59SeY141QqR/emmPMqXnu0DwFhGT7EjQQ4rVVwde3O2DqpB2oNYgEEau
	 Nv3PjKwyKEctSSlnUq3exjC2ounv5VluX65YwmI/I4mITtVvRIXzYjyXFmvic1i9Wvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798305479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ng1YYp7gNOd7Fn21pP+Y9yBYKOglya9QlZ8qFHH7NMY=;
	b=WsflhGHymV2UCXl+td1WhSqVTAAnDvqQ/5JOr7Jj7xM9OenBIzfC/wIH46JwwxYekygA
	 SMhsTTH6hG/VU/cOA0eza+1OLw5G/UJzVfLDhVsXfPRcgJxaZopcYDDK+joGPWCbZFMqD
	 L+dHjZjkCmL1TXkYOKCtJ+CCVF7vDv+Yv2LwXXgZMxRNmJqsHMUbpjxs6pASxK8TdWnEG
	 f16e+KOst5b8rMXPox6zP1QxUzBnDH+OCByxa58IvIhg9hiN1vU5spXqz1AUZT/hhsJ09
	 ZSipuhSlcBnrsB8ZpqeBM0pNr8Qy39sVIVoZMCrNUXYCULHQVInttEQkHZy7yZt2nuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=J1LRbuQF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798305479;
	bh=Ng1YYp7gNOd7Fn21pP+Y9yBYKOglya9QlZ8qFHH7NMY=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qHhAsg8WCSJcaMyDgZf1QJEcc6RH22r/LZQZv6Vt/n0gepBFwCNsrp8SVpvzFsgtu
	 ssSRKwIOcddmvIBMP4NDrZeJ/LzVkRYGndE3yDme3tPAbNr1EntHxMXLqnL/KpdggK
	 eEEgEbfdJLFCxtYeZC8jmt4YhllJkG2s263Q4e3vKETETQTweqvngo1jFIL+pSPkYl
	 Wa/9V2hdikPa5DSFGcTgb7Sp30xyDwzASx34wXanx4cFS3dHZ23CZekU6Sx/TuQXLJ
	 B/NjsVBorBFwNkFRTVboPO5nKSvHPKDkbgQypsDvOh9u4pznxjAXIUKobvh+vdHNor
	 RIoxXwAolVf4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B637808D8;
	Sat, 26 Dec 2026 17:17:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0451175
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:17:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE3AD808D8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qGAcyjMmX74t for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0F3B7808AF
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=J1LRbuQF
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0F3B7808AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:17:54 +0000 (UTC)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38d387cb0a3so655147eec.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798305473; x=1798910273;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EnfegK+FA3m0gJqGtWf3LtT1sZ4+fFkE1S6fq/5wEgU=;
 b=J1LRbuQFOScMVKITisHH1b938ZboPR45EYVnVi3FPxEmJ6mlZsM63oQGHlwQul52AU
 KRncOdJFPHSJr0XoriZGiyeBnlSSjZvHTyBv1qLMGUFhU2/kPzCECPkKoOuMDwT9mM80
 LP2ivS1yQPYTQtZqIu4mKECXHknPxTJ6o6Ka8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798305473; x=1798910273;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EnfegK+FA3m0gJqGtWf3LtT1sZ4+fFkE1S6fq/5wEgU=;
 b=QYIiiuaHeBRPu9DwPd+K01jn5JMWFwu6b2Cr9xBJDiRBohUrMVnNwTaQb5JE69Dt8k
 kY5TwgStsRmI10BTpmIj+GlmxX8AqjdfQb/nAsCcLm2U7Cl9u9ZGPeto+Uci4i/mVRP4
 XGFd2qKNvhFqs79MHOfxJsWloujwOmFdfsEAQJ/5Ugez/jDO0TIIEBc9ze/PEVcsneaf
 GAMAp85g81aIpdP3lClAgbiIsRQOO9u/fNSZZqmFmLJ/u6fw7R4dIST4EqbBW+Hg0ScA
 Pk/0bmkJ047eaK1z+G7PbD6+qW6tegQP6wkRoZz7ZYjteI08AXOmyN57YIZkxiVid3nn
 hIJg==
X-Gm-Message-State: AB4q+uGGd8AD+8EdtZr6lGX+gm2jto86vRAN8GisttYpJDEIESrwQJhx
 r2yeFS0unRz8Ximg74cHGg96uIuYtvv7WN/cx94HnEkd6xBD9eYvR9DxaTo5kQ3QKj5b4bZYj7/
 AX32EloTZlIR1NKQ+w7MgICljD8Zzt1XWICH5IFOU2Q==
X-Gm-Gg: AZFdTZcYWRbASZdXP5kcJwnA8pFCIYLJ+JvZHY1tkU4LYnPFu3NyWwTxZyNKhwg7MUZ
 IP5ITwHxGd28qS6/5ZgGtu2xVNr4FonAZ6jYcuZA8G1WLiPhIAkc2y00lLlQBW+feAPZaLh35NR
 IUxTY4cizkWW8ARcz5WVasK5e7zRklPsHH1XXRUeHKif2vFnzqI3gSvx9Hy2Qn66hE6oErD/uB4
 yQCAG5YIohjsvJ8+flNZtB8Sg4CMbeeTVwpE6pSGToA/+5aHI2V+3sTmJw4/ojEh05znqh0Kuym
 W0dI0WPV6i5HeZl/OFD5+lQ18gaHG2Fyoyw827mwu4Kr7gcZyEziI0DuDeX/VfBiftU1BDNqdBA
 y9963D5TY9rVslIc86DjAW4u56ym4gwwwelHLNG5S6iUQbVcnKW2bsoP8xfAszv1DbQiNim5FO/
 VrFTgt58Fu5U0plQ==
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id
 5a478bee46e88-38ad4a6ed1dmr19016155eec.6.1798305473302; Sat, 26 Dec 2026
 09:17:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <20261225173408.3993363-5-michael@amarulasolutions.com>
 <179830004890.3125045.10960347100216496406@benettiengineering.com>
In-Reply-To: <179830004890.3125045.10960347100216496406@benettiengineering.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Sat, 26 Dec 2026 18:17:42 +0100
X-Gm-Features: Aa3M54pwoTLlWfHd8pm0-E6Fd0WP72QAxDKQ-B5IVFa3Rd8Nbt9QG34XBc0JPtI
Message-ID: <CAOf5uw=e=7L04nogsqh4RZeRVkmbRoyhtJ2Xw_iXL=KjEUcj8Q@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com
Subject: Re: [Buildroot] [PATCH 04/22] sstate-cache: add artifact relocation
 helper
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

SGkgR2l1bGlvCgpPbiBTYXQsIERlYyAyNiwgMjAyNiBhdCA0OjQ34oCvUE0gR2l1bGlvIEJlbmV0
dGkKPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+IHdyb3RlOgo+Cj4gSGkg
TWljaGFlbCwKPgo+ID4gKyAgICBtYWdpYz0kKExDX0FMTD1DIGhlYWQgLWM0IC0tICIkMSIgMj4v
ZGV2L251bGwgfHwgdHJ1ZSkKPgo+IEkgZ290IDMxMzIgd2FybmluZ3MgYWJvdXQgaWdub3JlZCBu
dWxsIGJ5dGVzIGR1cmluZyBhIHdhcm0gemxpYiBidWlsZAo+IHdpdGggcGVyLXBhY2thZ2UgZGly
ZWN0b3JpZXMuIFRoZSB0b29sY2hhaW4gcmVzdG9yZSBzY2FucyBiaW5hcnkKPiBmaWxlcyB0b28u
IEJhc2ggZHJvcHMgTlVMcyBpbiBjb21tYW5kIHN1YnN0aXR1dGlvbnMuCj4KPiBJJ2QgdXNlIHRo
ZSBCYXNoIGJ1aWx0aW4gaGVyZS4gQSBOVUwgYmVmb3JlIHRoZSBmb3VydGggYnl0ZSBlbmRzCj4g
dGhlIHJlYWQgZWFybHkgYW5kIHRoZSBtYWdpYyBjb21wYXJpc29uIGZhaWxzIGFzIGludGVuZGVk
Lgo+Cj4gICAgIExDX0FMTD1DIElGUz0gcmVhZCAtciAtZCAnJyAtbiA0IG1hZ2ljIDwgIiQxIiB8
fCByZXR1cm4gMQo+Cj4gSSB0cmllZCB0aGlzIHdpdGggL2Jpbi9iYXNoLCBhIGZvdXItYnl0ZSBF
TEYgaGVhZGVyLCBhIHNob3J0IGhlYWRlciwKPiBhIE5VTC1wcmVmaXhlZCBmaWxlIGFuZCBwbGFp
biB0ZXh0LiBUaGUgcmVzdWx0cyBhZ3JlZWQgd2l0aCB0aGUKPiBvcmlnaW5hbCBhbmQgdGhlIHdh
cm5pbmcgZGlzYXBwZWFyZWQgaW4gdGhhdCBmaXh0dXJlLgo+CgpGb2xkZWQgaW4gdGhlIHNlcmll
cwoKTWljaGFlbAoKPiBUaGFua3MsCj4gR2l1bGlvCgoKCi0tIApNaWNoYWVsIE5henphcmVubyBU
cmltYXJjaGkKQ28tRm91bmRlciAmIENoaWVmIEV4ZWN1dGl2ZSBPZmZpY2VyCk0uICszOSAzNDcg
OTEzIDIxNzAKbWljaGFlbEBhbWFydWxhc29sdXRpb25zLmNvbQpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCgpBbWFydWxhIFNvbHV0aW9ucyBCVgpKb29wIEdlZXNpbmt3ZWcgMTI1
LCAxMTE0IEFCLCBBbXN0ZXJkYW0sIE5MClQuICszMSAoMCk4NSAxMTEgOTE3MgppbmZvQGFtYXJ1
bGFzb2x1dGlvbnMuY29tCnd3dy5hbWFydWxhc29sdXRpb25zLmNvbQpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1
aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2J1aWxkcm9vdAo=
