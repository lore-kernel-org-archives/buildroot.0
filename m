Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FD1606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 17:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kJuOqx0k;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Spe+9Ryv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F23C3606FD;
	Wed, 30 Dec 2026 17:07:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bugr6B1ebuFP; Wed, 30 Dec 2026 17:07:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CE0BC606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798650441;
	b=kpv7kX/OLOFDLSdyxPQPXtRwgajdPRLYloV50ZgNcY6pmC7rbKH7OM4KH7TsY8a1Ni83
	 jD7WRu2FFeOZ2WC8LR+/qzKq312fotNGu7GKfSdemQgITfZNk4+GCctUMmMFhiDkxM0SR
	 MC8YPP5XPGzLYNqZDGpx/wfFJGUEJF/mf/RImE2lmE03Y13isJ/qavNrl+eZzSeuJYu6f
	 1laB/7oVeR0iToPDMqQGZkJWe306oxaUy2BVckVgUgBFnzz3yNrMbGDKq3eoGNysXUTdp
	 L+pZnlLvQLYx7Ft799Wv0N2Z5P50HK/Y7IPhbBy43/P24HhAFjx1aT8605Ok2ZAtotw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798650441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rQhmr31V+EXm8/jCC7i4lJp3K46qfqh+emPgohnzM3w=;
	b=q8wo0RnN14+JsNzMpM3i2f6mEA4qb+QxJwZlhRdzviRZ9sZUcqI6XcG+ocylN62qDbOW
	 xZowUfGvR+XdZoDmUKs/9MfFdQnWMlfQ8rOj5KGSMeOazVlA4bX9httDfauwmK4UBqlON
	 zNwyBrEDklYmTEbqFHsL52HSUhhTS2cAcx6QE56uMTH2XaMAvfunmx+tkRXy1B2+/jb51
	 DygW72RTggp4p+k0xAfXRlnu1N8rlTbB2j7OLsU7U6UapIAULgbWFHU7S7aEjTy42sD5f
	 eL1DIb5V+5bJC8oRQ+6i3PQvN5R9mS1o3pGJSXuUNmYTZeMherzvgsNxL7OjBQcFZuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798650441;
	bh=rQhmr31V+EXm8/jCC7i4lJp3K46qfqh+emPgohnzM3w=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=kJuOqx0kNnQkOMRICD2fWxJcWdaVJtNOW2hA3onFgrn8CVQu/a1HSPV7Kg15Vs2pj
	 +jCBlAO2btNOadtpB3PTQQQLzejOuBirBSrhzQwrRsooZ51hheMghdg89IRKhTZtQp
	 Gj8FzhkdA3RIndAd8u7tJXJgBfWaci3WuuH9UaNs1XjJX09MetwkR/1K67S5KAYgJg
	 TYeMTzW4TImQgIjQ30AU5Xf1avsDsHIFxJg6YN2cE+fbveRMipWAYvhdwq1ckqLy1b
	 diR529i0qPuiLpddZLMsuAolobbTgi5GDfr82S6XFPKo2O6e7S65T2njD3i4L0wR3q
	 ekxzG98rcx4mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE0BC606BD;
	Wed, 30 Dec 2026 17:07:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15DF82F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:07:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EFCC34008C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:07:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hst5vDQKxgqd for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 17:07:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B1C0140079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Spe+9Ryv
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B1C0140079
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:07:16 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ix8sxpCXzLOpzix8sxKf3B; Wed, 30 Dec 2026 18:07:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798650434; bh=tXX1ND1iNjBX3ejFqIPPKTBvAiybkWgDQtR3cGu9wpo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Spe+9RyvMTq2BHh9CbnnYdKRc8Qlv+ugBnaQV5crPERt0NL2Z6k6HxaFXWbK+j+2l
 vn33ok0wKmYpGi83uEVIvTT10s93rK6fglgcNQbAjj2UWCpCn4+OC3oTfk0T+y8eUt
 Y3IkAL3F2JhdM3K+YAehF5qaqINhghYoAKLWwycJ+dZMzhWfY+1HQP2+5Y7fFgLHpl
 kSLlj4wijtHo161FdIWzWpa9JGoHJqi9wZcFFjIB5ZIwCBVCSNRgdqKd2DF3TSDg7J
 xa/cXhmdnEz2GMPSpb2SB27ig8rJD/wC6E/ZELpQs2rg5sqxPh3iLvuMPP9mOUMeo0
 wwxtEvuVQinBw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
In-Reply-To: <179813524464.2708924.15496640122527653136.br-v2-5@benettiengineering.com>
References: <179813524464.2708924.15496640122527653136.br-v2-5@benettiengineering.com>
Date: Wed, 30 Dec 2026 18:07:14 +0100
Message-ID: <179865043371.298643.4030931120090436778@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG/S/hdN/SC049vs/+XS3perBWYhjknYw6WH0zMC38c6sNvp6eit6BYVVmmkjEPgj5S1j5WRZ7sz6AHcj8NGZrZllZH3eg3gSBXUkx5rR+4FPpG8dqeA
 EDK8fQgcj6Sb4sevluoctDFJzRanYSX8BJAmCvCql8kPueMKfRtUDINgJGlxCZivN/ns6rD4oZuVUDKTqMngKi6L4i8G0DKyEeGVGQqfR3rhnYLQ4TJP9ikQ
 eLL3AoY1ajwDohIJ8/FTANeMApxSYN8b1+9Jx3AtBDMDeezFjXLSxNsKkWrw8zXR0zQF9xuSlXinn5HB08hlEDR4N9cusEhz/o+n6zE1lSVvvvHSrRXH6qCC
 bYqyJFR69/wt7DNBgh7g2FvOcLRLXda0zJ0yoQBkhsEip8i1G5qL0AJaar1HbD1kG3oG6Wj5CbKRyNlamkPF+KFoUYelkgZjeTgAtRJMSEuOGoKnFOM=
Subject: Re: [Buildroot] [PATCH v2] package/tinyproxy: work around late
 _GNU_SOURCE with older uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Waldemar Brodkorb <wbx@uclibc-ng.org>,
 Titouan Christophe <titouan.christophe@mind.be>,
 Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxsLAoKSSd2ZSBtYXJrZWQgdGhpcyBvbmUgYXMgcmVqZWN0ZWQuIFRoZSBidWcgaXMgaW4g
dUNsaWJjLW5nIDEuMC41OSwgbm90CmluIHRpbnlwcm94eSwgYW5kIGFzIFRob21hcyBQZXRhenpv
bmkgcG9pbnRlZCBvdXQsIDYzZTYzMGY0MDA3YiBmaXhlcwppdCB0aGVyZS4gVGhhdCdzIGluIDEu
MC42MCwgYW5kIG1hc3RlciBhbHJlYWR5IGhhcyAxLjAuNjEuCgoyMDI1LjAyLnggYW5kIDIwMjYu
MTEueCBzdGlsbCBoYXZlIDEuMC41OSB3aXRob3V0IHRoYXQgZml4LiBZZWdvcidzCnBhdGNoIGJh
Y2twb3J0cyBpdCBhbmQgc3RpbGwgYXBwbGllcyB0byBib3RoOgoKaHR0cHM6Ly9wYXRjaHdvcmsu
YnVpbGRyb290Lm9yZy9wYXRjaC8zNDM2LwoKT24gMjAyNi4xMS54IHdpdGggdGhlIEJvb3RsaW4g
QUFyY2g2NCB1Q2xpYmMgdG9vbGNoYWluICgxLjAuNTkpLAp0aW55cHJveHkgZmFpbHMgdG8gYnVp
bGQsIGFuZCBidWlsZHMgb25jZSB1bmlzdGQuaCBoYXMgWWVnb3IncyBjaGFuZ2UuCgpUaG9tYXMg
UGVyYWxlLCBSYXBoYcOrbCwgVGl0b3VhbiwgY291bGQgeW91IHRha2UgdGhhdCBwYXRjaCBmb3Ig
dGhlc2UKYnJhbmNoZXMsIGlmIHlvdSBoYXZlbid0IGFscmVhZHk/IEkgZG9uJ3Qgc2VlIGl0IHRo
ZXJlIHlldC4KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
