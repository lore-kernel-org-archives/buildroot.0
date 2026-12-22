Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A281C606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f1WMjgor;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWAuYv3p
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F63F60AC8;
	Tue, 22 Dec 2026 18:56:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l445-lItuN1m; Tue, 22 Dec 2026 18:56:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F0BA260ACD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965807;
	b=rgwcLbwKo+cgLxIq0jrv27eHJktuEJfFvw+LHJY3m/dfAGHTwi3uRvJAge9Xmp6cLXsR
	 0cs5byJuUqfvxXoh/pSgLZk5XhumsoRzTUXccEYPfM9gpvTgxyf/6x6PlFb12HK4awsbt
	 QhNwF51U7V8uqu7vYp8deZgtO8JWHBsvSx9j9+gb7IGqj/+jnuSDdhLqZGik+4+gR5FdO
	 +fzN5BdaeHnlEeRMslN2ssay136j6eYYOVP+5VyHiSoNbcjIA/tE5y73RHfnHEsReRy/+
	 nBrrSy6JEo/PDrAAY9HBdbxmiUaTSQza6E9SwBkIjyrPP+6uPwX4P0nY7WXZfNiAzPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=K/TkifAhnIXnhs9fvdljLEs5aL0H02OK1BJqFEPHHBY=;
	b=RYuCLgDWb5V+axIFBw3Gh5zYa9d/Y2REFr7TvgoEaxYci0h1ozEvyPcH36X6qeKpHbFE
	 LbrphKwaqmS5/PL0neGGsyuR8uUenbavKiusgC2QSK40xuiD7Bxv2s6QGiucuTLD0TGHV
	 F/jM98YwEP7102pHtaj3X3TRtS3jxZ0UBXPWY95xtdmCZLX75TkddY8/Q08f/3uvpJRQS
	 Z7fFytCxwC+1fP8Si0AazlzzjmRlCoJYSE0X01hgPEAo1EMuXS/Xp4h98F91RRQQG1YDS
	 nbsi3PUAGicOhWAE+gHUyb9V7Cl7iPRXL+MKBNVITnkJzmFNDdcpZl/DLekskoA6New==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965807;
	bh=K/TkifAhnIXnhs9fvdljLEs5aL0H02OK1BJqFEPHHBY=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f1WMjgoro4yqZHThgN5wIz/1edjz+TOyQAtwae0g/1qGLeXIEnZcDvfaVyhO5cGP4
	 bos8CerCBz+W/jaiSUK7nrdO8KDE2+eeqTabMVQlX3b1UMhO6cZftrE4poaGaulk+r
	 I40+67+THyXAEwJhbwOB5MtNsAd+4677FGJPKyB1GKN9OVyXgeTNKgKAC7144ed/1M
	 eeKinCht3Elwv+c9AZnWCZEItv3viZBUS22/7pSCvMJfIn0TfzG0BC8g2u9EUrOwOn
	 S+keZciac1+xC3/wrReY4+Kf9NCaZDW9cL8Qw62CNvhJuAeFOWFDNyr/j9qpeS96vp
	 DTGisJeCGAZPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0BA260ACD;
	Tue, 22 Dec 2026 18:56:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F0A83B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 109FA40674
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZZMzOMrUeTI for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2427E40655
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JWAuYv3p
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2427E40655
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:56:44 +0000 (UTC)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6d30bdc64cdso1114142a12.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797965803; x=1798570603; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yFjfHD3/1vu1MPIZ50yXbIZ4FCrnpng0icZDi6+D3Do=;
 b=JWAuYv3pSQW+vp2HcT/za2Dagfip0uAUi7mgnS5Z84yJOBBF0i5Wbn1AZaT77kOc/q
 YNXcoXMIKCajWJ4wO3D+Jvv2uzo82YuGz9aRU04iZCbccwNGqwAVOCV73O/nngsbhfdW
 3Kr6xeM03KfaZ0KhNw7BxOIWuRzpfEXbzSYb8KaTMJ6ehwhsGI2hHpSTdqtgcsP+WmV4
 gJ7q/8L6lH5icc8mrmR+wwycEVHsRoKM6VQzDfjvrxXMV7nS49EQkyTmaNuF3cyb2i/Z
 5QE3CoGwqMSRCROJWgaCGKfxw0hs6qLocomW6p9gTrirZMDiYlpcaKF5i4dlhIWilDKz
 taaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797965803; x=1798570603;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yFjfHD3/1vu1MPIZ50yXbIZ4FCrnpng0icZDi6+D3Do=;
 b=Ts9fEigWDzrGylYkYtxLuC0A0zVbaE+kDlak3GbSlOcfrenhuz7KCZ3Y3I9SjZLS/e
 tv54eETvxUHVsRRcvcvTVKk43fytrVAdHOLr7H70XOTlYfijZG89XZm9eAwBIFS6sSU1
 CWKmFbF/ga7FW+f4w+RnipHLXIb5yYvgh9vHnbZrVgbcmITNAima2+r5+n4025n0Gm45
 +c5daOa2SG4y2/8RCOwIUbUTPjJ8GWDA5w0ZaYyn6nALNeXyo8fh1hZAW4aKm9byGuz3
 c5e9Z6l1TMf/UXCKGTkAzsimtSbWBiGCq6xUUbTdJSPuYxUreQv3OnkHkj5yxh72ySY1
 y8uw==
X-Gm-Message-State: AB4q+uEHZedXwgMb4qSk6fximHFtuRZOUtOBuuCrujyPQHQFhQLqw7oS
 sL6AwJ+KWmXoRoriY1SBa+Ga79Bx06cz+l43Lb0NLwOQ+IEogd5Ch1gq/QtWrp36ZyquaRXouJm
 vkYbG9WEPzB1QG5sGMq9vA029sL+hOwQ=
X-Gm-Gg: AZFdTZdB7gEymE80ek+p8yuFISrUAIlRwVtHJ5tLfDdUBIRzaNVo32cliD7bI8Az1C9
 WXCVswd2b+fl/uMkWkn1ia/xC/DX7IIJLfeVy/XSjmVOyhjPQGKxq4bAv6hZrAM1g5VGLmTLR8K
 FbQxkcTNq+gKkllolj4gTqIMCsjDOXYGDw+KrzmUrHYLu6WB3jbxBf7jhAb6mW6UfXr04cMxCS+
 HspbXp7srCGIvvh0MNRRVuqSZQxg3q55kWNAHlXCj1Y6/clFzpebV5wbvf01mYk7wAm1e1D6FN6
 seWTQjDm/XKZ4xAuiA7y82ETrdsjIGOzzcaSImKGl3EgKGJkTAyRGKwwaq6kHsBTYgpOvQfHnbA
 Waq8J5j/p1mrCqMxb068Bt2rhbg+Y2dGLpRzUJatlACICX5fisYDwnamqDfyQO4130Ldx69rYrZ
 8dpNVtETRNQ9gnCw==
X-Received: by 2002:a05:6402:1955:b0:6d3:f4b6:ad6b with SMTP id
 4fb4d7f45d1cf-6d3f4b6b0f7mr580092a12.31.1797965802442; Tue, 22 Dec 2026
 10:56:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
 <179796083024.785364.8010967747370298705@benettiengineering.com>
 <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
 <1c637968-4509-4a29-b070-7c31fdc522ea@benettiengineering.com>
In-Reply-To: <1c637968-4509-4a29-b070-7c31fdc522ea@benettiengineering.com>
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Date: Tue, 22 Dec 2026 20:56:30 +0200
X-Gm-Features: Aa3M54pMyBPBECgXQ8Jx2tA6hb9WlLou0aHIrGTHFC3ENFU7tPtudkoONaVq0nQ
Message-ID: <CAMEJZcEm4XXLVx3eHG61CALZmWqkUR5xNQB+DBbnaWXQW3qiiw@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgODo0NOKAr1BNIEdpdWxpbyBCZW5ldHRpCjxnaXVsaW8u
YmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKCj4gPiBJIGhhdmUgdG8gbG9v
ayBpbnRvIHRoaXMgbW9yZSBjYXJlZnVsbHkgbGF0ZXIuIE5FMTBfQlVJTERfVU5JVF9URVNUPU9O
Cj4gPiBidWlsZHMgYWN0dWFsCj4gPiB1bml0IHRlc3QgYXBwbGljYXRpb25zIHdoaWNoIGFyZSBu
b3QgYWRkZWQgYXV0b21hdGljYWxseSB0byBzdGFnaW5nIGFuZAo+ID4gdGFyZ2V0Lgo+Cj4gRG8g
d2UgbmVlZCB0aG9zZSB0ZXN0IGFwcGxpY2F0aW9ucz8gVGhpcyB3YXMgbm90IGNsZWFyIHRvIG1l
LgoKVGhvc2UgdW5pdCB0ZXN0cyBhcmUgb25seSBuZWVkZWQgd2hlbiBtYWtpbmcgbW9kaWZpY2F0
aW9ucyBpbnRvIGFjdHVhbApuZW9uIGNvZGUuIEkgY29waWVkCnRoZW0gaW50byB0ZXp1a2FfZncg
b3ZlcmxheSBkaXJlY3RvcnkgbWFudWFsbHkgdG8gYmUgYWJsZSB0byBydW4gdGhlbQp3aXRoIHJl
YWwgaGFyZHdhcmUuCgpCUiwKCkphbm5lIEhlaWtraW5lbgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9v
dEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2J1aWxkcm9vdAo=
