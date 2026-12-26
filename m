Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF921606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rupX6GDK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QDphUu4/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B97480870;
	Sat, 26 Dec 2026 16:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dyf7Bs4hrdxx; Sat, 26 Dec 2026 16:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A7C7280ADE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798302734;
	b=gxWyes1odEwKTBFPFbrh26FyFlnt/TRoTc1jopbhGaq5YYWMgX94fDHnC+0OEo2RyJj7
	 8TPvoD8T+sIBfgguqrGjjT0OEyFwgSYo0l7ArZRnb8dJ+t+eoXolmN7wCtKPj5r6bpt6P
	 RPjl4IQTY6Qftu8/KVeJfkDVSmZ3Y+aFgIdT0GZH3ND6vMCgTNJ5DuSiBAosAzHsu1lRw
	 QPS/rH+DGdWKeL70I/eKVGj4XPCtzj1ClpcbGwp79ejWGS//RcOeUX2UtEmnOmH4D13ri
	 teHeB4qEVD4izDmyKiW8rjtq9tclAT7r6z62CCs8k/n70XeytzDKCyGTWGIsOdqhmtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798302734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zyngLO9EGR119qzOX/E11L+yx0G5Wcb6qliyzoJmUg0=;
	b=dDVcvr1coNr6gl+oAjyG4Fv3c2qYkk2NODfw70fVOXfVPCJ8wK4B5Veei5ti7ggeJjxl
	 bCfhc/8uBkVx9cOlCPp0ZgQE0eIsLKvXldAlH4QsYbvHN02ejGgWB4DOjmQywC9XyGac1
	 dE+DlyzP2+tHoTuSa67gcC60/5Z6emaW7sOTt7GSannXblYXEdP1a1s0zOh+L1HSmBKcc
	 fBwFNToae4iYS8oOv+7Nf5ujZp0V6l43D52RwcYEyyewlCS7WycvJvOW5Ta2LV/pzGoRX
	 molAPY1i01lYf+rgDnoqNAMxpN2KpPwSI/M/wbLis7nqX3q1R2zi02SJHe9PhG4yVUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798302734;
	bh=zyngLO9EGR119qzOX/E11L+yx0G5Wcb6qliyzoJmUg0=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rupX6GDKx0ESABCjSuWWZHGZuPUD65kEhwGAmN1UnTkP2jOXla9sSMOyKqajSZrFA
	 wkn0HUcKp+4SeG3iH93kWu1BWTegaHPhmdPe+BWFc8jtKUENoShc2fzDqPVo0avcxl
	 5fHo7cRh9ddzNlEmrFs+VzqSgROL6zjZ4o7J3MBpWv7iDAZpz8HI7AH9l04cZQUARk
	 cqIZNpn2z/8a53qDARYGmTdypBGwNDa5pCpq222txqnRmuAakFAGmsd6RDP0ML0Eau
	 f9BthJPrDUfTYR81KjOo2wQb4Yhq7XZoDLVL/07g7XXAROo6+5dBmWXnm1sTxS9NFA
	 hxhPN8FfwItwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7C7280ADE;
	Sat, 26 Dec 2026 16:32:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B7CA22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:32:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1CCBA60601
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:32:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EpQO6KfbCsnz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:32:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B2A30605F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=QDphUu4/
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B2A30605F3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:32:11 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-681ea3db2b7so3282094d50.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798302730; x=1798907530;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=l34xvQL+tkhOVlHzr+VRlHyvkpMGs+SLccPMgJPwD8E=;
 b=QDphUu4/6VieihwajMJAt53hqD86boCxzqrOePyVuxXpOVNyyVsq3HCIdFmFA2BJ6x
 4auyvVU56QoLhbHZtxLUAdxJdZnl/EqnP7Ep6DNuZ8SrgN5uy5lpESZKpEgNvyFgg17/
 /Kgw+aREaFNSgjkvlFgAEKso5/SlL9QBp4Lcg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798302730; x=1798907530;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l34xvQL+tkhOVlHzr+VRlHyvkpMGs+SLccPMgJPwD8E=;
 b=QuadpI9MdMU7OgwMvmzfu3nidqhdAkQ+jHgb+njx0QZHaSTmaSQ4gclDm0znGYUuz9
 Z0kZxfj6N026nfkfe7FJRmhUb0eu5Oit4w580QLRnAz65pYRBSZCUCn400Xm8Dq3OaOJ
 W8gnpg12o4tt/6fk4w5BLntZthjvATvIwjTOzvnWnrs7CJ4w6uiWXRZ+tfjT+BrNLlFU
 TMWqmwgA+A8zrUF20ay/iLrfnXHkwBF/mKqgMse+K5+ylajmgEcFus//oDUvRLwL1M1R
 MkRF4CqUzOIsveceOWNQec4IEzkRyhYtSmZq7Ua/qPvSdyRVhnZ4VdXvmrLUY9T67swB
 /WAA==
X-Gm-Message-State: AB4q+uF5Ds74YGtuRleSIuzc9Im5xawhqwqqZoyRjoI13Qs2TPRErYJC
 fFFskO3M7sgNQ5XnEBBGnSnf7LkYnwXTIbxFgnbEa3jDRCmldb5TbUEnIwL+ElY5mtHHUbv6u7G
 6V5smTc5q6f7yKWdZ+uBMGwznKZKG99DRDwfFrqJoYmnatGyYWorfVIbHig==
X-Gm-Gg: AZFdTZd0R6YSCm7RZvwhUt2atHtzYXidMKmQ0UM9zoS/QaBCI6uWU2yPSE/ohl+jzsX
 65fHnCVKyTTk8/slRicfkMxwKR/fWejeiesDTeVhn/+HGIl/S3OQH8LEDrEnG5fYe8tv5s8jNNO
 LU17lkT7ERDsu7f6TDQnGYKRKqaPLHd3iaxwliasNpVtfVboc+yoXrOhA0T2kohG/zic1KGmtEG
 aRV36x7tlcKvoPCIIiWf+rqCSAoWqxEmZs2nAN9NRSvLVtuho6LdlwzYg9ze1BxvehG981djmmU
 iWH3M4HSt3V6IFaghtEcBwvZ9YcJV232jUg9vS5pMaWnA0msgnXGnNoOMczFmleEnojtMXYiDs6
 bvaUSEDZjkeB8LKhoqHPP3BkfCEE/09LgXvdRuXcHqtfYK7ZvJvlPVMYtkP/VCUbhrIP/JCvmRo
 OvJrPTOr5BhtNZJw==
X-Received: by 2002:a05:690e:14c6:b0:682:292:7dea with SMTP id
 956f58d0204a3-6820eb2cd64mr3553270d50.53.1798302730303; Sat, 26 Dec 2026
 08:32:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20251228152221.26838-1-dario.binacchi@amarulasolutions.com>
 <179807065242.901642.14246827211333400780@benettiengineering.com>
In-Reply-To: <179807065242.901642.14246827211333400780@benettiengineering.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 26 Dec 2026 17:31:59 +0100
X-Gm-Features: Aa3M54qo79k4-W-C4janXvRgTC1Q7kWkmxaDK4Jbbo4emwCCJryYndKJzu77IhY
Message-ID: <CABGWkvrLz_e9ErmQt=qHtbFFFmnO2iQ7nfgH9+wLVm1nQ11Trw@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/1] package/uboot-tools: add support for
 mkfwumdata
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKT24gVGh1LCBEZWMgMjQsIDIwMjYgYXQgMTowNOKAr0FNIEdpdWxpbyBCZW5l
dHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IEhp
IERhcmlvLAo+Cj4gPiArSE9TVF9VQk9PVF9UT09MU19ERVBFTkRFTkNJRVMgPSAkKEJSMl9NQUtF
X0hPU1RfREVQRU5ERU5DWSkgaG9zdC1nbnV0bHMgaG9zdC11dGlsLWxpbnV4Cj4KPiBUaGUgaG9z
dCBidWlsZCBwYXNzZWQgYW5kIEkgZ2VuZXJhdGVkIGEgMTIwLWJ5dGUgdjIgbWV0YWRhdGEgZmls
ZSBmb3IKPiBvbmUgaW1hZ2UgYW5kIHR3byBiYW5rcy4gWW91ciBuZXdlciB2MyBtYWtlcyBob3N0
IG1rZnd1bWRhdGEgb3B0aW9uYWwKPiBhbmQgYXZvaWRzIHB1bGxpbmcgaG9zdC11dGlsLWxpbnV4
IGludG8gZXZlcnkgaG9zdC11Ym9vdC10b29scyBidWlsZAo+IChodHRwczovL3BhdGNod29yay5i
dWlsZHJvb3Qub3JnL3BhdGNoLzUwNTMvKS4gQ291bGQgeW91IGRyb3AgdGhlIGhvc3QKPiBodW5r
cyBoZXJlIGFuZCBzZW5kIGp1c3QgdGhlIHRhcmdldCBzdXBwb3J0IG9uIHRvcCBvZiB0aGF0IHNl
cmllcz8KPgo+ID4gK2NvbmZpZyBCUjJfUEFDS0FHRV9VQk9PVF9UT09MU19NS0ZXVU1EQVRBCj4g
PiArICAgICBib29sICJta2Z3dW1kYXRhIgo+ID4gKyAgICAgc2VsZWN0IEJSMl9QQUNLQUdFX1VU
SUxfTElOVVgKPiA+ICsgICAgIHNlbGVjdCBCUjJfUEFDS0FHRV9VVElMX0xJTlVYX0xJQlVVSUQK
Pgo+IFdpdGggdGhlIHRhcmdldCBvcHRpb24gZW5hYmxlZCBvbiBBUk12Nywgb2xkZGVmY29uZmln
IHNlbGVjdGVkIGxpYnV1aWQKPiBhbmQgdGhlIGJ1aWxkIGluc3RhbGxlZCBhbiBBUk0gZXhlY3V0
YWJsZSBpbiAvdXNyL2Jpbi9ta2Z3dW1kYXRhLiBUaGF0Cj4gbWF0Y2hlcyB0aGUgLWx1dWlkIGxp
bmsgaW4gdG9vbHMvZnd1bWRhdGFfc3JjL2Z3dW1kYXRhLm1rIGluIFUtQm9vdAo+IDIwMjYuMDcu
IFBsZWFzZSBhbHNvIGZpeCAnaW1lcGxlbWVudGF0aW9uJyBpbiB0aGUgY29tbWl0IG1lc3NhZ2Uu
Cj4KPiBCZXN0IHJlZ2FyZHMKPiBHaXVsaW8KClRoYW5rIHlvdSBmb3IgdGFraW5nIHRoZSB0aW1l
IHRvIHJldmlldyB0aGlzIHBhdGNoLgoKVW5mb3J0dW5hdGVseSwgaXQgaGFzIGJlZW4gcmVwbGFj
ZWQgYnkgdGhlc2UgdHdvIHBhdGNoZXMsIHdoaWNoIEkgc2VudApvbiBEZWNlbWJlciAyM3JkOgoK
aHR0cHM6Ly9wYXRjaHdvcmsuYnVpbGRyb290Lm9yZy9wcm9qZWN0L2J1aWxkcm9vdC9wYXRjaC8y
MDI2MTIyMzE0NTE1Mi4zMDE3Ni0yLWRhcmlvLmJpbmFjY2hpQGFtYXJ1bGFzb2x1dGlvbnMuY29t
LwpodHRwczovL3BhdGNod29yay5idWlsZHJvb3Qub3JnL3Byb2plY3QvYnVpbGRyb290L3BhdGNo
LzIwMjYxMjIzMTQ1MTUyLjMwMTc2LTMtZGFyaW8uYmluYWNjaGlAYW1hcnVsYXNvbHV0aW9ucy5j
b20vCgpJIGZvcmdvdCB0byBtYXJrIHRoZSBvbGQgb25lIGFzIFN1cGVyc2VkZWQgaW4gUGF0Y2h3
b3JrLCBhbmQgSSdtIHNvcnJ5CnlvdSBzcGVudCB0aW1lIG9uIGl0IGJlY2F1c2Ugb2YgdGhhdC4K
SSdsbCB1cGRhdGUgaXRzIHN0YXRlIHJpZ2h0IGF3YXkuCgpJZiB5b3UgaGF2ZSB0aW1lIHRvIGxv
b2sgYXQgdGhlIG5ldyBwYXRjaGVzLCB5b3VyIGZlZWRiYWNrIHdvdWxkIGJlCnZlcnkgd2VsY29t
ZS4KClRoYW5rcyBhbmQgcmVnYXJkcywKRGFyaW8KCi0tIApEYXJpbyBCaW5hY2NoaQpTZW5pb3Ig
RW1iZWRkZWQgU29mdHdhcmUgRW5naW5lZXIKTS4gKzM5IDMyOCAwNjI1MjQ2CmRhcmlvLmJpbmFj
Y2hpQGFtYXJ1bGFzb2x1dGlvbnMuY29tCuKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKA
leKAleKAleKAleKAlQpBbWFydWxhIFNvbHV0aW9ucyBTUkwKIFZpYSBGZWxpY2UgQ2F2YWxsb3R0
aSAyNUQsIDQxMDEyIENhcnBpLCBNTywgSVQKaW5mb0BhbWFydWxhc29sdXRpb25zLmNvbQp3d3cu
YW1hcnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
