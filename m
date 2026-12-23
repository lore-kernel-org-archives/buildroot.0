Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488DC606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KxUPX4O0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QqqdXjeU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8990740B31;
	Wed, 23 Dec 2026 10:12:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q10xbCs33_rH; Wed, 23 Dec 2026 10:12:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7CDF640B10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020739;
	b=glmxwnwvVFG0m70J5QES9Le+Y6w7gopXUsCL12UkDwh5XOgKdFbyYFJdISvbRDwGBcrs
	 7C5G4HgGQiJtxfCTs8Dj4tg5Qz5+7s7Cb0Ck4Eyh4L4S4hjzVlcLaDg1X2tfpfKbF3eYm
	 SBJmYl+vIzOw8hyncQoDuECXQ8uvUMC+PR19jqyLdVHY7JRu9GC3UwuV5clVKjFR3lyNP
	 lo1ll+tnCkIoH94mxZIMEIwwDpzjx8w7oZkWJI2NINuP/tjvgSYBfIlSD8YfLV7O28m7j
	 vLT5xKtbqcdId29aH2MF9jvczqSEou6mQvR28M47vvF7Ln/t5CPE+0SISsao/lXfQuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020739;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=r7iUOmv24sKNvLS9T5Svt62JLv48y3CBPClQ26iH6CU=;
	b=pnSnUaOpE82P2e0ZZzOKfIn191YZ/YuQiYTAj0a38gnJJQKllbUTstTAbw0TE1nbr8v+
	 0cq5AOo/vyZUYSGfJ4e/Veiws6m+2IP752wlPWsrpaNxPRDYF1JK9XLqNzaLAWfJvoGaV
	 eB32WyLl1IW4RwOU/RdI9E+bH+NoqjhIK3G020xRtP7iV+YxhB+fcBE41aSMcHgMdCwLg
	 /TWS6V2JXZWmCL8DEt7P9bmnrb444oC4/sOr4W658oxloTHxfl0zXzTA1Q9R1skfyUnZz
	 xslVoQsWimCkH44RKqpkIx9AooPAdD4euZTGYJ2Kh42OvHi4IVQrCxITY0fHkACtfOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798020739;
	bh=r7iUOmv24sKNvLS9T5Svt62JLv48y3CBPClQ26iH6CU=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KxUPX4O09Xq6BM4NknjqLL/3S7ZgN7K6+m+WQs+UeIiXBzBamHM9ONFefHLP4Ciaz
	 ksT+TVJTAf2KQz1hYVI3+AnidA5kJnKUY4bR4JTIpM7Qerf+IvmPu+uusn0S8vaEJp
	 p+2U8SofGH+RBaxenQaONqsQq5jRKJm5tssPdyiQqIs9lXB5hdm1AUuVmQGCggoWdY
	 TAjGKJYuNBOypLqvRRyGpK+UHuunvDKfXo/VPtJ2MpfXk5StdHoOVughO2vTkpNQ5J
	 2aLxQLxgMs4iibk9SOvyK1TYr5jqRQKS2DCVbdj/J3azsnG86Qeje5+7JuWeFfZ8G3
	 NlxhdE6JLdoOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CDF640B10;
	Wed, 23 Dec 2026 10:12:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 134DB75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ED752608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bucgwz9EWzj8 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:12:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E287060AAA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12f; helo=mail-yx1-xb12f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=QqqdXjeU
Received: from mail-yx1-xb12f.google.com (mail-yx1-xb12f.google.com
 [IPv6:2607:f8b0:4864:20::b12f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E287060AAA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:12:16 +0000 (UTC)
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-681dc3c31ddso1703049d50.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798020735; x=1798625535;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K1/dmyjrJuFZUc3TP4jupPV6ekWi0jaAWefhsT/NXaI=;
 b=QqqdXjeUy0ijcRKqPeQKnUwf1Xvlp+GIze7YC2QZMVNPZKNHFQRabNI3CFFd/1T+1f
 cYtG3bkUbHWA7DzCMVK8XXzbFXATpHdwBP9FhYtI86isSy6uRFnfAiMrWjtvl22enp95
 nRDh6nPC9156sm8pjI+d0BaOBH7MzicPlQPb4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020735; x=1798625535;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K1/dmyjrJuFZUc3TP4jupPV6ekWi0jaAWefhsT/NXaI=;
 b=lG4GojYsZOCLWfZeu6+PusB/uXLD9pdcvZFD4yuuyYrS8xyR0GFaiSp0L2enFvu220
 tWCzCYfxEekb57TgFgg22aL4B3SwSJ1qmGvDqHx3lHu+cTJHznBVrlxvBnFZSEtiAPJu
 O8VltBVQ57uE3qdB9TZiktGQZHxJ2k1/knSh7tOCWJl2NaUQTJbmxpyJ9haVlx+Q1743
 Rhsvb+9ZgWuzJCh5zrIhv8Pw1aRnZagsaG27Rln+DTAvxDRW8Rr+5tuojY4I15n53MBn
 eA96YZmwUII4Sqa2xDGf3Xw+tQMF3/PfEjhc2Pxx3mQscrytyizMDtrCB3oJHSSs0HNd
 5B9g==
X-Gm-Message-State: AB4q+uGDI6SSUugW08ZcVHQ/GyYhPsKk+RbQQ55bIKJDaaX50909zL+1
 lM80urmK86LQhnOhDeT3NBm+jEu54ASbPRmdQVsHxC3RTQeSuIiXndvq/tC5K7NM9sbmH6jXVXR
 xgNDGMGEUSMmUK5gXpImrL85xExLoYVKEyIDiacVOcOt6Q9yA/H3hTLK1WQ==
X-Gm-Gg: AZFdTZeu108PNRrMmIuhclUFfEUjO0r2w5V4gn7QbHjzFOXD7l+orOZ3WOUf+M01wtv
 zX9iIgTz7BHyeBsDeuz2BGcMsYiV3GH8TpX04itBvgERgkHwbyjLCK/Xg2Ax3BNW9moGS0dbJ2/
 DUQfjgqlbr6yRQjaVAaxT4wJP5u1/LHpzv2wUWogrfVYF9uyq0ESldnxbuwd18+YRZCJaAg5/lC
 2WX3MFbm855jVX7m4gO5S6ABpwKv5j8SEUlZTVYftrjbAKS/z6dMl+X1pX/wtPct1b2KZwPPcri
 SfSmHNtITrP9gFFvBKOyqsCMDWvNImfZ7XhzH39MV7LXJRO0aClke4cebFkgnt0KHnaeJOkRnMU
 tx6D9Dta46LcUc8X+Cbt+5vtiImUZDYSvFzaKIomaO9dkQUYeri2pnRqcxP71Ox5+QnThtPlI4q
 J6daDCik19hpkpY4+j63j4ZZhgESEELcdlSZJw
X-Received: by 2002:a53:4c0e:0:b0:682:97:dff3 with SMTP id
 956f58d0204a3-6820eb4fc33mr1513856d50.33.1798020735397; 
 Wed, 23 Dec 2026 02:12:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260430174619.868510-1-dario.binacchi@amarulasolutions.com>
 <179796467254.2252777.12102913418693050657@benettiengineering.com>
In-Reply-To: <179796467254.2252777.12102913418693050657@benettiengineering.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 11:12:04 +0100
X-Gm-Features: Aa3M54rXWFXVPTtm8X7oFuhn_9RwhdfsWA-WwhdTZAnZCKKHukMp9GuvVAlSc5Q
Message-ID: <CABGWkvqY6s3eb+yGUwniXNyvUsCvpNW0D45Gm=QciApwJnx6xQ@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/1] package/libfwumdata: new package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKT24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNzozOeKAr1BNIEdpdWxpbyBCZW5l
dHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IEhp
IERhcmlvLAo+Cj4gPiArTElCRldVTURBVEFfREVQRU5ERU5DSUVTID0gemxpYgo+Cj4gSSBtZXJn
ZWQgdGhlIERFVkVMT1BFUlMgZW50cnkgbG9jYWxseSBvbiBtYXN0ZXIgYW5kIGJ1aWx0IGxpYmZ3
dW1kYXRhCj4gMC4xLjAgd2l0aCB0aGUgQm9vdGxpbiBBUk12NyBnbGliYyB0b29sY2hhaW4uIEkg
Y2hlY2tlZCB0aGF0IENNYWtlIGxpbmtzCj4gdGhlIGxpYnJhcnkgYWdhaW5zdCBaTElCOjpaTElC
LCB0aGF0IGxpYmZ3dW1kYXRhLmggaXMgc3RhZ2VkIGFuZCB0aGF0Cj4gbGliZnd1bWRhdGEuc28u
MCBhbmQgeWFmd3VtZGF0YSBhcmUgaW5zdGFsbGVkIGluIHRoZSB0YXJnZXQuCj4KPiBSZXZpZXdl
ZC1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5j
b20+Cj4gVGVzdGVkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVu
Z2luZWVyaW5nLmNvbT4KClRoYW5rIHlvdSBmb3IgdGhlIHJldmlldyBhbmQgZm9yIHRlc3Rpbmcg
dGhlIHBhdGNoLCBJIHJlYWxseSBhcHByZWNpYXRlIGl0LgoKSSB3aWxsIHNlbmQgYSB2MiByZWJh
c2VkIG9uIG1hc3RlciB3aXRoIHlvdXIgdGFncy4KClRoYW5rcyBhbmQgcmVnYXJkcywKRGFyaW8K
Cj4KPiBCZXN0IHJlZ2FyZHMKPiBHaXVsaW8KCgoKLS0gCkRhcmlvIEJpbmFjY2hpClNlbmlvciBF
bWJlZGRlZCBTb2Z0d2FyZSBFbmdpbmVlcgpNLiArMzkgMzI4IDA2MjUyNDYKZGFyaW8uYmluYWNj
aGlAYW1hcnVsYXNvbHV0aW9ucy5jb20K4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCVCkFtYXJ1bGEgU29sdXRpb25zIFNSTAogVmlhIEZlbGljZSBDYXZhbGxvdHRp
IDI1RCwgNDEwMTIgQ2FycGksIE1PLCBJVAppbmZvQGFtYXJ1bGFzb2x1dGlvbnMuY29tCnd3dy5h
bWFydWxhc29sdXRpb25zLmNvbQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3Jn
Cmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
