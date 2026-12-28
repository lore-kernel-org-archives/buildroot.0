Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1029606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AJxdsgFc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OM9jl5VP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C992A4054E;
	Mon, 28 Dec 2026 17:14:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wNQAaCOgUjG3; Mon, 28 Dec 2026 17:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D3EB5405B1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798478049;
	b=lJjA1AmazA4+quIwKgmT1Dshkw5ZiD0ZGD3ZmjqELvIWsTJJtVnKTeWOzcU8oTS5P+it
	 A7XGj4oBn091P1AnXbylyE3OZaQeaSPsPMWZ9eG+wtBf01cvrqGs2Ulqd2hUaU+jhnJQg
	 3x2Biw8+SXt3HL/CcT1GBJO76TP1S2Jw48d0IvOOh1CAqf1uSXI0vZdxCIptuI3Q2r6aL
	 T+ixWcOhTg/yfvneoTCNfinEC88q1/eHCxNjuWSRtFNkyY7z/NJZmvLSAUa2T8LXCQPGa
	 +ljfpDIO+F2id/mteIbIF6ABtcG5ESp/8CSuQUq06WT9XHio+AVITJpNOjWe4Bx/DEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/MDBmDZg1yMPQ40t4uN08NwQsvZi0vgxVxK7S8Uw6sw=;
	b=lnyyE7+SaYYtXrfT3M2iR/l1RDfUYdLqlAVi+6E/ZnKoYGDhtGj4A1BasbtkVbWkwkcQ
	 HmEpCRj0lGy9l5EMmqGLuZNMhG9zToykmmUVnxwL8CUXcsUoeeIZo+QJ2hysRAdlHV9Sh
	 zJ4FNCokV+usboB252Bj7LTSXP5Uy9tNwFJTjXY+Vvmqm+I+U+bBZeH1/ktq+bfa+m+ZB
	 dUrjWm/ZyStwaW4v9swX4W5NN+u2wG4p3XYvsmJPe/8KJre+UE8EXFdFk9SR1XhsZX/Mm
	 hnpemRHv7Z/1p0ZshKJidO7QJexQ51x9Eb1qaADmtXPYcEpiE2VwDl7Z3iM9NexB3Fw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798478048;
	bh=/MDBmDZg1yMPQ40t4uN08NwQsvZi0vgxVxK7S8Uw6sw=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AJxdsgFcnVVi2Q8my4S6xCeP5IBJIQD0o0xAgr7BT4KoDREvgW01y0v8kw3idGyLT
	 K7Ehg81sAQfk3BRAxro8T7bHRz7EA25IAA3DTz60yyxbRD8yMd2BOqdMU3Bmsu9df9
	 G5lIS+TG22asMyeRvkgNfZh/vMSSkFKR7edRBJ6PVU38zAPnI1WYy3amY2+sw44U2D
	 +yqvu+8uP5eeENPBPEuxerS2ZJmm0VfAcRWzcTwP+v5z6jVtNMyhQm7ub/UN3RdPFR
	 debVoWHrA0DZ7L5RPw6b/s9+fmBCAC9aM8NtDRtgR30uF4cDCa0fYfuQDj1IkwJZUX
	 FC9bfGQbMO8jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3EB5405B1;
	Mon, 28 Dec 2026 17:14:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B81EE3D9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:14:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E09D80780
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sp-dp_CHO8Qx for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 17:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FBE280698
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=OM9jl5VP
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5FBE280698
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:14:05 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-6821040f40bso3946165d50.3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798478044; x=1799082844;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2fc6UB4II0B65IhsxiOomRqv+VoETlb1vXN4KgEeRFo=;
 b=OM9jl5VPNyTLq8T6Sk9AiyWCC7rphty9L2LVyyNKtT66F55nN0KLNZUA0jpelPFL7R
 9FOJDXlW6ZtB0nCdAHAYyM+kP+1cUNdnRK7Musbu4MoI93mHPKHpzAWPQAoTUAI8YPmv
 WCxxTX2hRARvplS1wojyGexSvNhIUQKNcla+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798478044; x=1799082844;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2fc6UB4II0B65IhsxiOomRqv+VoETlb1vXN4KgEeRFo=;
 b=JJgk/ftIbFpW4+u2v2nzCRYJB6QEUTc1qJaoOUGew7lG8hRSPJv/NBgj5RepbD4JL7
 f2kflAyClcs8iRUkz5ZU9RvPo8W+JGcsfeW5281VEuJ6nx3CKvX9Bw+c0NAx3uMGg8mI
 GQQyBk/9Bh65LN7Si+I8ddHnyQ13m+DZ2cgeYtuRGP/YIukdLVHxmcXKjNH+nJAP4cUn
 4Sk73qPJWIHCDLl9ooze719tp3ZQy0dJXTCZGZvyodDZlf1nzZH+f1YDdQFxxvfxpSFk
 OKSIWyIy2mdy8uFxzU6N6gi6UQYuma82w+x1cghNDcY48NZAhrv4crGNHhIhaZOuDUiu
 MQNA==
X-Gm-Message-State: AB4q+uEajpL6LD1JzDGinele0byIa6Te0rSLdKIIvyYbP6p2xldKCP4I
 8vXg2wH9Mq9r6Qaclw4K3h1YbuHj5PaxjSDhmZn/bh6AFBF+bZxB9GSHPBUjZCvlCkQK1dWCKYu
 ZiHgMYdlfyQY7kXcYHMpPJO9I90zmdaxU5NQV0I5ecA==
X-Gm-Gg: AZFdTZeHF1VD42upvu2k1EXKk1v+nYChDEXUf/nnprMsRfsbm4noYVbbZgSTrbAjPpe
 3rophZusXAKiFeVT1B6f1TwZ13M+l6hzF2OZ823cJSPc39RFJDIT5AfY4AzyMkz5rf52XsRpxov
 O1qsTdoKbyGR4OGRTydIEEF8a6a66jOdDvWPI/LZA78zhXgMbELOh/jzSr2kTTgHKpPuVNYxJVn
 NqSUv8qXF1FsC2SpkuDSrCNx+ZpKCtiy/AEfM0U5ILQkxWLZ5OKw/hqJ/fdeZ4+VlFGEVYnOX1q
 p3+IjgDMCBMb99Zixx/rV9dTkXjzcWLVwNoL5ElX2NB41mmY1SdfPekNN4L2H8MHNuGM0yxzQb7
 e3MBqJ/DyrqrYZI2R5DPY/bXxVq6vp3eJ5f4iaAtz019G08El1g8372YpN19p45+RfTBe2KRXoo
 BNPrdSyGwjfYM=
X-Received: by 2002:a05:690e:4803:b0:675:33c4:52d1 with SMTP id
 956f58d0204a3-6820e9c5186mr3245184d50.6.1798478044065; Mon, 28 Dec 2026
 09:14:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228123251.3849344-1-dario.binacchi@amarulasolutions.com>
 <azKEc9l8ThQXC3dF@windsurf>
In-Reply-To: <azKEc9l8ThQXC3dF@windsurf>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 28 Dec 2026 18:13:53 +0100
X-Gm-Features: Aa3M54opAHuokLs_bfNCwtWSqqSJpZ3bFoiuqreClki5sJAQPFDUUchf2UJVqNw
Message-ID: <CABGWkvpEhtrQV9G0-M-2H8O26FKw-Ab5r19HxHXAS_7iQMsChQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
Subject: Re: [Buildroot] [PATCH 1/1] package/drogon: needs dynamic library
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzLAoKT24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNDo0N+KAr1BNIFRob21hcyBQZXRh
enpvbmkKPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gT24gTW9uLCBE
ZWMgMjgsIDIwMjYgYXQgMDE6MzI6NTFQTSArMDEwMCwgRGFyaW8gQmluYWNjaGkgd3JvdGU6Cj4g
PiBEcm9nb24gZmFpbHMgdG8gYnVpbGQgd2l0aCBCUjJfU1RBVElDX0xJQlM9eS4KPiA+Cj4gPiAx
KSBJdCBsb2FkcyB0aGUgZHluYW1pYyB2aWV3cyB3aXRoIGRsb3BlbigpIFsxXQo+ID4KPiA+ICAg
bGliL3NyYy9TaGFyZWRMaWJNYW5hZ2VyLmNjOjE4OjEwOiBmYXRhbCBlcnJvcjogZGxmY24uaDog
Tm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQo+Cj4gVGhpcyBJIHNlZSB0aGUgcmVsYXRpb25zaGlw
IHdpdGggQlIyX1NUQVRJQ19MSUJTPXkuCj4KPiA+IDIpIEl0IGxpbmtzIGFnYWluc3QgdGhlIHNo
YXJlZCBqc29uY3BwIENNYWtlIHRhcmdldCBbMl0KPiA+Cj4gPiAgIGxkOiBjYW5ub3QgZmluZCAt
bGpzb25jcHBfbGliOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5Cj4KPiBCdXQgdGhpcyBvbmUg
SSBkb24ndC4gQ291bGQgeW91IGV4cGxhaW4/CgpUaGUganNvbmNwcCBDTWFrZSBjb25maWcgZmls
ZSBnZW5lcmF0ZWQgYnkgaXRzIG1lc29uIGJ1aWxkIGRlZmluZXMKdGhlIGltcG9ydGVkIHRhcmdl
dCBqc29uY3BwX2xpYiBvbmx5IGZvciBhIHNoYXJlZCBidWlsZCwgYW5kCmpzb25jcHBfc3RhdGlj
IG9ubHkgZm9yIGEgc3RhdGljIG9uZS4gRHJvZ29uIHBpY2tzIHRoZSB0YXJnZXQgdGhpcwp3YXku
CgogIGZpbmRfcGFja2FnZShqc29uY3BwIFFVSUVUIENPTkZJRykKICBpZiAoanNvbmNwcF9GT1VO
RCkKICAgIGlmIChVU0VfU1RBVElDX0xJQlNfT05MWSkKICAgICAgdGFyZ2V0X2xpbmtfbGlicmFy
aWVzKCR7UFJPSkVDVF9OQU1FfSBQVUJMSUMganNvbmNwcF9zdGF0aWMpCiAgICBlbHNlKCkKICAg
ICAgdGFyZ2V0X2xpbmtfbGlicmFyaWVzKCR7UFJPSkVDVF9OQU1FfSBQVUJMSUMganNvbmNwcF9s
aWIpCiAgICBlbmRpZigpCgpVU0VfU1RBVElDX0xJQlNfT05MWSBpcyBPRkYgYnkgZGVmYXVsdCBh
bmQgdGhlIHBhY2thZ2UgZG9lcyBub3Qgc2V0Cml0LCBzbyB3aXRoIEJSMl9TVEFUSUNfTElCUz15
IGRyb2dvbiBhc2tzIGZvciBqc29uY3BwX2xpYiwgd2hpY2ggaXMKbm90IGRlZmluZWQuIENNYWtl
IHRoZW4gdGFrZXMgaXQgYXMgYSBwbGFpbiBsaWJyYXJ5IG5hbWUgYW5kIHBhc3NlcwotbGpzb25j
cHBfbGliIHRvIHRoZSBsaW5rZXIuIFRoZSBmYWlsdXJlIHNob3dzIHVwIG9ubHkgd2l0aApCUjJf
UEFDS0FHRV9EUk9HT05fQ1RMPXkgYmVjYXVzZSBfZHJvZ29uX2N0bCBpcyB0aGUgZmlyc3QgZXhl
Y3V0YWJsZQp0byBiZSBsaW5rZWQuCgpUaGlzIG9uZSBhbG9uZSBjb3VsZCBiZSBmaXhlZCBieSBw
YXNzaW5nIC1EVVNFX1NUQVRJQ19MSUJTX09OTFk9T04sCmJ1dCBkcm9nb24gY2Fubm90IGJlIGJ1
aWx0IHN0YXRpY2FsbHkgYW55d2F5IGJlY2F1c2Ugb2YgZGxvcGVuKCksIHNvCkkgcHJlZmVycmVk
IGEgc2luZ2xlIGRlcGVuZGVuY3kgY292ZXJpbmcgYm90aCBmYWlsdXJlcy4KCkkgY2FuIHNlbmQg
YSB2MiB3aXRoIHRoaXMgZXhwbGFuYXRpb24gaW4gdGhlIGNvbW1pdCBtZXNzYWdlLCBpZiB5b3UK
cHJlZmVyLgoKVGhhbmtzIGFuZCByZWdhcmRzLApEYXJpbwoKPgo+IFRoYW5rcyBhIGxvdCEKPgo+
IFRob21hcwo+IC0tCj4gVGhvbWFzIFBldGF6em9uaSwgY28tb3duZXIgYW5kIENFTywgQm9vdGxp
bgo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWluaW5nCj4g
aHR0cHM6Ly9ib290bGluLmNvbQoKCgotLSAKRGFyaW8gQmluYWNjaGkKU2VuaW9yIEVtYmVkZGVk
IFNvZnR3YXJlIEVuZ2luZWVyCk0uICszOSAzMjggMDYyNTI0NgpkYXJpby5iaW5hY2NoaUBhbWFy
dWxhc29sdXRpb25zLmNvbQrigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXigJXi
gJXigJUKQW1hcnVsYSBTb2x1dGlvbnMgU1JMCiBWaWEgRmVsaWNlIENhdmFsbG90dGkgMjVELCA0
MTAxMiBDYXJwaSwgTU8sIElUCmluZm9AYW1hcnVsYXNvbHV0aW9ucy5jb20Kd3d3LmFtYXJ1bGFz
b2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6
Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
