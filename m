Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F1B606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jjmk4UhM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=F4whOSKZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5040A60762;
	Thu, 31 Dec 2026 12:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hnnzYb5_kDgd; Thu, 31 Dec 2026 12:36:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6941F607D8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720579;
	b=AMojhDOhTKbhhB12cUsYvrmKH952FTjbpVnfzgw8VKh4iUeI66TdZNfphSLfnRJJvSJz
	 xuZMXHinpeSOcytJqs7wppAJBwcX9mj7CZPyiYf5yuuCxTxGiDJgMO1x73bPH108doL2F
	 TZj/M/m1BdKLww92VkfZ10QWwps8dULnFND9YRBfCVw0kqLvXbizwH7iTHNgTk4yLCCYx
	 pc6f2sOfmP6dYeJIxvNs64QB9K+ph6blE68Y3A9Uc5T9eBShxqM5G/zlRi7EUghIjAnkG
	 q1JHYOxvJt8aUAFknqV1aKaKm3Y0jqeDapbBl/y0gGkrUGf3OvWTN+5AVW+exYIG5sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sFnmIM/ikDdaBxuZHaxQV9GlgZdho1PjggI0cVbT8dQ=;
	b=RXGunAai0MPqxWxmaV+xTuevB/jKkRgKyJKMoQYcrP0u7rqpzoGl4RgI03a1DUQr5iBs
	 cz3LJlKDcmcClMTvLtlPHZmM/PSNwEuSpEqdFZpUED+rXKv94odwaRURo5RwepexkNYZo
	 ZvUanxjRNLTaQ0shof+qVXkxLg2PIjhXuiblRJsqqa0g33l0TXgof3k3ZDZC6EM6srhaB
	 FKFkpyif0Pop7ggjhAxdijjjNUVOfLMhhmgVrtUtHBDBK5zxU7ODZC1BRPkmuZYiFBmQx
	 6stGzLpE47iYulW5PjPTzAaOJ7onxNSMT0PgqAYmLWOtpOg/oHZp0d5VPrDQEzzGAVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720579;
	bh=sFnmIM/ikDdaBxuZHaxQV9GlgZdho1PjggI0cVbT8dQ=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjmk4UhMRZO6BwcOF3+fz1gFLMHhOo6uevkRP1ahdMzl6CJ4dN6ij+GdFgoaeuraW
	 UXbTc2MVoi8UH1mPwjOhQ/TM0W5hVYGyaiHPqV5T4hgF519DQWCHjAI86guQycFFYA
	 smHpGCyZ4SugLo5UNl4fnsoVGk4tUyFHQ6iKgDr6qUwrytjAMXSJW2NTpfroSK9+ku
	 iu8XWAJI56TBRGCzx86m8Fsy6jbhjty1sGOuN29hB78G5fc/hgj3qwwq3bReZe2vof
	 S+/Yf2liOABesBBmcZoZHh2WF/TnjNQOjIY3uPc49h+3TIDjx6rKccr7Q0gI2eI12+
	 WSBhGfQFzB5Hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6941F607D8;
	Thu, 31 Dec 2026 12:36:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A40D0E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:36:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8952340629
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:36:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AyylCanOKx3O for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:36:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71D9740626
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=F4whOSKZ
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com
 [IPv6:2607:f8b0:4864:20::1335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71D9740626
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:36:15 +0000 (UTC)
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso8777509eec.0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798720575; x=1799325375;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I3/mZP8rvrc5u4llWuzew8ythQsj3FlrES/yEOmQnrk=;
 b=F4whOSKZAiz8lCwEjH6+yrIxLWIoQARs95klVDLN1Vq3dFn5LPNtwKLqdyWs4M+BQe
 9mmqREu7R9YB6H6+JL5RXL8qX+4BtokzI+b/OPkiZ51O/oPZhAQu+5AuAK4H6juz432R
 piuZ8Tfp1ES0jo8uhv5cSf6mGXkau8C4LlE+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720575; x=1799325375;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I3/mZP8rvrc5u4llWuzew8ythQsj3FlrES/yEOmQnrk=;
 b=HrsWPPL1pqQjyuwWG1c0Ee2LqWwe613Hk0YY/Kf4My2fvMVVGcrmSdRdnO1IDy2FLA
 hBa3zyKWxlMiMk/aLpH9uIatSL2urRIzVC9/+wHtXNvG4YdTCmuMlsbSZfBD7dNxlZmE
 Uj3/8FWh8ScO/p7lRv0bwk8VcUhfBsxv9xmWXYaL9nab9keb6r0qn407nqnpLWkKUa2J
 yBJ6PTBkJvq0PsNwV4+N5BZP+kb70D8RWr1s3x5bfn1g5E67oLQjo4XLv/9JIfGCTI7p
 AeZcuqP6cQUWxuOs7vQpfcE/VtIvxAQTWs+D6JwRj5oZP9NnRliwuvXLGQIOCVUN8/Tl
 7uPw==
X-Gm-Message-State: AB4q+uHtc3QNy4DSpImePS6VoTwRVmKWKDZuKPDAa8DQq7veEd1umzlV
 Q5UFRyOGeSGbJ9ZqZhucwFzUJQ4hD581coXmuBftrAQJkjf41bIE4Png+cJLHt+Gco8J3a2L80e
 W4Cv4muvD6uR2I+0jjpxncTBcEzdKQWTE1r2cUd4m6w==
X-Gm-Gg: AZFdTZeAoIi8Kx0YahNssrpodzyLpbLCLRw2rvGaYTygCFMZ0Wb5+rcxHLPc6uhle4o
 gxkGRlJYI5nLYFDhfyx4TE56D6WMD3wmat6YaFYDmFs+zuGQKOUf3fzE1r8h6DqBZfkl44xaWMA
 vhUad9hIon1CU6kRNVzCQlIPpiOk01At9fBt0/ew6As7wtFunpyh1/eTvnspQK7Ie0berGkPp9h
 qz2Ijgxgj3Q1E/yoV6dUf8pwT7ovgyiZZa7UBOyQsG5lOfIRzoF4dlexn+eda0w5ENTZCDYJFQH
 BhEQiYQqzVkvZUqOGD+ddA1UTyOIkIROHerSlavbmVJOOpLQKYZQA7MHlwq2arOdGV2wlLlIZ1J
 nZY7ySjDSo3Z5QIhq8+UACk0yWqJy26WGBVyIvwZ/NQjytqVR6yRmFjU5ReMIQZclvkOnAuKdhi
 plTqrRRf2pe0zhuQ==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id
 5a478bee46e88-38b1830dd23mr39374480eec.24.1798720575070; Thu, 31 Dec 2026
 04:36:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azY4LrH3eSJNxnVw@windsurf>
 <CAOf5uwn_hgaNS4tEfH1J_TAsd6WZ9d2wdHWEu6rX8yzCToN_2g@mail.gmail.com>
 <azZLgkEirnNzc7g5@windsurf>
In-Reply-To: <azZLgkEirnNzc7g5@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Thu, 31 Dec 2026 13:36:03 +0100
X-Gm-Features: Aa3M54pWlfBoaLFhHnz6iEIDkaFW9TpoSzT_BN5moXwIrRhTka_YDUXpxJOfGto
Message-ID: <CAOf5uwn7YeYcUSC_LPHPrA4WZLc144yz6q346sc=+0wG8cu9LQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzCgpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAxOjMz4oCvUE0gVGhvbWFzIFBldGF6
em9uaQo8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiBUaHUsIERl
YyAzMSwgMjAyNiBhdCAxMjoxOTo1MFBNICswMTAwLCBNaWNoYWVsIE5henphcmVubyBUcmltYXJj
aGkgd3JvdGU6Cj4KPiA+IEknbSBjb2xsZWN0aW5nIHRoZSBjb25jZXJuIGluIGFsbCB0aGUgcGF0
Y2hlcyB0byBhZGRyZXNzIGJ5IHRoZSBlbmQuCj4gPiBJZiB5b3Ugd2FudCBJIGNhbiBzdGFydCBh
bHJlYWR5Cj4gPiBvbiB2NCBhbmQgcHJlcGFyZSBhIG5ldyBzZXJpZXMuIFNvbWUgb2YgeW91ciBz
dWdnZXN0aW9uIHdhcyBhbHJlYWR5Cj4gPiBpbnRlZ3JhdGVkLiBJIHdhcyB3b25kcmluZyB0byBr
ZWVwCj4gPiBteSBudW1iZXIgb2Ygcm91bmQgc2hvcnQuIEV2ZXJ5IHRpbWUgSSBoYXZlIGEgcGF0
Y2ggc2VyaWVzIGEgbmVlZCB0bwo+ID4gcmUtcnVuIGFsbCBmdWxsIHRlc3QgYW5kIHJlZ3Jlc3Np
b24gdGVzdC4KPiA+IEFyZSB5b3Ugb2sgd2l0aCBpdD8gb3IgeW91IHByZWZlciB0byBzZWVuIG1v
cmUgcmV2aXNpb24/Cj4KPiBEZWZpbml0ZWx5IGRvIG5vdCAic3BhbSIgdXMgd2l0aCB0b28gbWFu
eSByZXZpc2lvbnMgdG9vIG9mdGVuLiBXaGF0Cj4geW91IGNhbiBhbHNvIGRvIGlzIHB1c2ggc29t
ZXdoZXJlIGEgR2l0IGJyYW5jaCB3aXRoIHRoZSBsYXRlc3QgdmVyc2lvbgo+IG9mIHlvdXIgd29y
ay4KPgoKaHR0cHM6Ly9naXRodWIuY29tL2FtYXJ1bGEvYnVpbGRyb290LXNzdGF0ZS1jYWNoZQoK
TWljaGFlbAoKPiBUaG9tYXMKPiAtLQo+IFRob21hcyBQZXRhenpvbmksIGNvLW93bmVyIGFuZCBD
RU8sIEJvb3RsaW4KPiBFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nIGFuZCB0
cmFpbmluZwo+IGh0dHBzOi8vYm9vdGxpbi5jb20KCgoKLS0gCk1pY2hhZWwgTmF6emFyZW5vIFRy
aW1hcmNoaQpDby1Gb3VuZGVyICYgQ2hpZWYgRXhlY3V0aXZlIE9mZmljZXIKTS4gKzM5IDM0NyA5
MTMgMjE3MAptaWNoYWVsQGFtYXJ1bGFzb2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KCkFtYXJ1bGEgU29sdXRpb25zIEJWCkpvb3AgR2Vlc2lua3dlZyAxMjUs
IDExMTQgQUIsIEFtc3RlcmRhbSwgTkwKVC4gKzMxICgwKTg1IDExMSA5MTcyCmluZm9AYW1hcnVs
YXNvbHV0aW9ucy5jb20Kd3d3LmFtYXJ1bGFzb2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVp
bGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290Cg==
