Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DE8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qP67W/Dp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ARhTSwS+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F202C6067B;
	Sat, 26 Dec 2026 20:06:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id arHQDM_GLXVG; Sat, 26 Dec 2026 20:06:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 16324606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315616;
	b=ma+uR8hl7d3yDbYqSbwLjNdOJp/E6B4Y65zVZfswe3ncsekty6SiBM6JUByp0e5Fby4w
	 4lHCZmaKK37U5brVjlO+hfy3J4tG2xMP508llkPtI/64Zb1HkeASSeOw2EUr/tt5vZKit
	 +W2MVTQqzk6Eq7PNXSqAZf+8prtwQFGWyQ8VaoY8JqWx6kas5aYqItUguncWKTn6gBqIM
	 E7fZEtx/w/IaFwJowzoXBkb5G6UcVUZ8+FLQl/o9KzoASIQwryYLbP2GAPEOVYJD8Tekq
	 2pmkQ++vDb0dwwHCKpz9tuz0ix9hq+TAW3K5/zKdskrRI25qHALwkwtRSVK04+AglgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/EFa1sfo6CTMil3MflrD4v17sfJpH8qmRhe6Swo0SKs=;
	b=ta9KUJJ8Oi0YpQpO5iaD5j1MpOMRGhUMmlfuplriqYP4UBW+hZxdTdf+zldM9IB8UYrq
	 wSBm1mbTa6wHRRYwtWaR2lypSrmIBk+Ox1OFnFjQTmMHFg/z2xYtwkSwm4FyP+UFUE2By
	 j648uVytjp/UXJgrXnU4rfFbtC19jxPHC1+xxloyDOEFKN0/Rj6C9wmjXrJUjfQaI0oWG
	 r0kMJynA9WmXCwBkfnFEcFf+8I+9rZfpWKulVYm1fHDz3J6e0QogHIFXvYO904wLS6CJN
	 PYzSyEw9LfXR+SdfrFJhpN9R/QAwhmXdtYAJi/AfDV/tCUoI4+tZ3BmZJr1ysZieNkQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315616;
	bh=/EFa1sfo6CTMil3MflrD4v17sfJpH8qmRhe6Swo0SKs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qP67W/DpMi1C3AZiB0mi5LI+MfZ8rn8x48LGgDM/mbxrdj3nEVV0hXuA6EQJUTMag
	 sl/9RnHi27blFIS21G7b4n0wQIQffTMQhHWs8qK2r0TbqnwzpsxFmZeK1N9K1WSxr1
	 ID2ePv7ve7FNZ/pDAfjtw/hQJF05Vh9XDmkNWD9zFSns0kJTENKX8uOU9tLMhmtV6l
	 yyWetzPb64nTrlhnY2/MkJa6I2zBkmTaOGULomx7w6GuDyLR0t2wSsaiuMpLzjQyxu
	 5DO558NIDlNBaZkNsdYrgonPE+aGeRQhuTb2uJaWSFHn19bmlueOdiSrxe1yqNG6nj
	 zFgmZiM5XWrww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16324606BB;
	Sat, 26 Dec 2026 20:06:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9958D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9BBD240082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kyylU5YoZgo4 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7C70940087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ARhTSwS+
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7C70940087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:48 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2NxHzDNbYILhY2Qxi17f; Sat, 26 Dec 2026 21:06:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315606; bh=Q+T17/l9z8lIPaJIRA4Q/aZTgzY/9U/VD2wXaBv3EgE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ARhTSwS+tlShnj/FYOBXIxvTM8usAwPXoi2PD/yJf1WI1tHqXuDA6S0vIxQOJl4wS
 wTsqC1FV6YCyu9soyiKsjJqTnBrL7Y3vc6yzDWJ4/p8wZgF4MooqENmlKtwfBcSdCU
 jXzkmHI55bpNg8MAwfxBzWJD5SpSc5aAHw6cqAWq617yJzESKXsxadIJngKjvU8Z8K
 PbtEWIvJ3kD/CVKgzDnlsL05S9+Z1jO+SK4JQVT2cAVTMQXMzdiMgzAJzo0PwXXvFv
 jWmgVH6FRzjXLYoZIVZI+9S4p6/e4Ci0UABQY12UBBYN3Ct76u1PyhlBmu0VmRa0Fv
 yP8sy+cSgLSwg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, vfazio@gmail.com
In-Reply-To: <20261124085924.2250690-1-angelo.compagnucci@gmail.com>
References: <CAOrEah6tmVYxKe4C0N0GV2YvaOt22uPaRCFB1scc01ezwtBetw@mail.gmail.com>
 <20261124085924.2250690-1-angelo.compagnucci@gmail.com>
Message-ID: <179831560678.1338684.2232664475230964153@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGJDS/6CZTUZ9ZgjIGXdhwrbOtzK24+Nu5XcFMO0l74tXoHkpBvl+/gP4mxuQ3IV73CPT08lm19qiBqGU+9O8yQvdYm6puBd5q7dg/OQlK5nBFZ6zoQ5
 IoL576p5nUDIPQVhcpG2lMB7W0VJFRQfTeBsXaO6Jmg00KV0l88d0Z07+fUZTlbI5ow0WxmUMfK4Q1ghiDOqMT1tgNt7E1vE1ewtibhQVeBN7onFjCG0gzyj
 R73UagqeI0uPhIBMsA2jjNdAnegRipb0kopcH3TD4tajC2V6ctoldpF11RgGwtVv+lQ8MJzn1ceZbIm/nH2CGw==
Subject: Re: [Buildroot] [PATCH v2 1/2] package/gcc: add symver attribute
 support to MicroBlaze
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

SGkgQW5nZWxvIGFuZCBWaW5jZW50LAoKPiArU3ViamVjdDogW1BBVENIXSBtaWNyb2JsYXplOiBk
ZWZpbmUgQVNNX09VVFBVVF9TWU1WRVJfRElSRUNUSVZFCgpUaGUgdGhyZWUgYmFja3BvcnRzIGFw
cGx5IHRvIHRoZSBjb3JyZXNwb25kaW5nIEdDQyBoZWFkZXJzLiBXaXRoIEJvb3RsaW4KbWljcm9i
bGF6ZWVsIEdDQyAxNS4zLCB0aGUgQyBhdHRyaWJ1dGUgZmFpbHMgd2hpbGUgYSBkaXJlY3QgLnN5
bXZlcgpkaXJlY3RpdmUgcHJvZHVjZXMgYXBpQERFTU9fMSBpbiB0aGUgb2JqZWN0LiBUaGF0IGlz
b2xhdGVzIHRoZSBmYWlsdXJlCnRvIHRoZSBjb21waWxlciBzaWRlLiBJIGhhdmVu4oCZdCByZWJ1
aWx0IEdDQyB3aXRoIHRoZSBiYWNrcG9ydC4KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcg
bGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcv
bWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
