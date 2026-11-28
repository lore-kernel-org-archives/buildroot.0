Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FC2606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 16:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JvxP5kwU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=RJghz//r
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9C8780E10;
	Sat, 28 Nov 2026 16:11:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sAGFS7shkMFR; Sat, 28 Nov 2026 16:11:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A056580E2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795882282;
	b=S7oYQ2vjgF1QpztObj8rhUpWoxuaDzW8tj0PSml4cxfLR++2Xib8qwdqO9jrRMk1ves1
	 qd+OGZvqX0arLGCr1DQm2dH+OoPepLzED49nSUO9jE9XmRFCxQA+nJa4M8UpHampgEdMm
	 9mRyqxFu4x2M7acGTtFqpdJ/wWWaWu2JiyM+4mMi4fKQzEEqc9+YCdSzHNZNO7EcQIgm0
	 bIuiL6PcSDm0mK5scJ9B2mLQEd+LF+8uIn2B/WG4BLVzeiwsinGmtEXedDYSxiaehUBTl
	 VLWj1720PZtyuV50DtN3rM9Oq3aQJmzF+HwW3Dcr4KI7AWUkHMFMGOvHoj1pXUym15w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795882282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=J0yg6D1kz+SjURcl406Vz9NGYpTtjWVHNj6993vu9VI=;
	b=Mfs6jRqzcx++2VOZhSMKBl21xZVoJviNkItw7oMf7Bmw9dX0WAasa23llqPt4TF2I+zl
	 vpoMZJeLhYmfS6k6yxO9hQEKPytREKSCaczsMAMpLgTOigOQnIOwnInDKnAN54wuwyLHY
	 nPc3KNzYlcwZc+20KrFdqpKKbE+oJj7xHYWcr7sbnTMxSBporpdXiVak1Haarct/IuPAO
	 frCNX5X+/zZTX/xs2JJ+PJxxoiiMZK14DoumVVZwpPH822wgb+zLSI6JVyUOltIiydJvH
	 80ATRZsRqP22d4uWfR28YbMgg84QlEBHTWGCYT5gNpJzTRXBuIVL7J287zhqMiQ27UA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795882282;
	bh=J0yg6D1kz+SjURcl406Vz9NGYpTtjWVHNj6993vu9VI=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JvxP5kwUdk5qkcnD8Vn2k55QO6V6ibDiT32kP868qe4+tAqBHRpnBf2nrAGcBeero
	 4bWbkeoNO8zoZoTp8QYwb79ZmHT0pK4eVHb3+9BHMv+Ac6yTCB9z84WJm2aDH0Np6r
	 St7fniJQwIPcL9OooO4YPWVLK7ThKcgU3Sj/EJOgZhq9WIxi9MQhceYzH60QYTu+Ce
	 NBD/kbB0DmCTmtl5e0oVc09W+XhNR3HBiGeZH+LEa/XcYKO9Xz2ayCdiE/z3KkeTTY
	 Y3RSKZL77WNpkSso8NU53oITRjt7b+pwPlOXB5BNeaVWSY9PhReZVn3cTUpSdeM55G
	 827oxjCYngy5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A056580E2B;
	Sat, 28 Nov 2026 16:11:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F8DE472
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 16:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9156C60623
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 16:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Amh4N4bTH2S7 for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 16:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39FD26061E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RJghz//r
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39FD26061E
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 16:11:18 +0000 (UTC)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6b8a52db5f9so10995929a12.3
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 08:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1795882277; x=1796487077; darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N9Rt5iPmtw1dv6Jihs1H3YLV1wSr5GA71vZd1a40IFw=;
 b=RJghz//rgYHtjI9EwKQDBKuGg0czERmIdur93dcdElpJYkiXSSpW8Haye/VrvW+22N
 Ob/dxASw5CpUkwUVy7OERhmxCpkSzp6ilRk0VLO+8xWFW0DMdjSuD1mtjEknRu2b0991
 Rrg7imNRUnHr5ccumoabCy/xbtrRuyPYIzO1wi/3wsDwxeMQhve7QJ1xItad02JaSrsU
 inmRooJpUnmmct+vGLFMuBAFHVKoRMylKvFc932MkjSoacschKRWpkESG6hEnkoD/ZHR
 UtJgIU5szoYD7dqrw7q6OrAQD9Sfl2kLjpSBrkzovxl1Zl5uFx2zkbvEi8Q+UP7BWdFl
 UONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795882277; x=1796487077;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N9Rt5iPmtw1dv6Jihs1H3YLV1wSr5GA71vZd1a40IFw=;
 b=tULDXB6GwBVeVO11LawSLDmVcc66aAeHDcpBK363KogayOlBVI9OL9N8pODSxghnFb
 kPJDteqP+f5VPAhZikGDqOp0Lt0k5ftcD+bpyOx8/wGhZFNYxLfhxCyO4kZvuM09f6t+
 P8xkBRVpOMroiRr6+VwvfWYtJVKESwid2dBK+aFCqEq+2lOxf9Zu4hI3KATkUZy6oOF3
 REhaJsjHnp8N+cNnBoX6KQw3/wKJ0cTzqvg00mPCQHuCdVrC6RBsLB8sk5g/FpkVOcaI
 2q+WQhj4lxbVj0O9iUJtLucryIT6qjZMxrLumeR9X6tubKBJylPkh9r350hAesapRwmw
 Bc/Q==
X-Gm-Message-State: APuU4Z/hHyI7UYet457ptDs9XaEgSA7VoCUkyMJovM59oQid8EosTVfY
 cBYD/7hFeGfbqgmEkgQqnXxmofuajhvbiQgXYIjWTgwPZzWFNILUB7tPOvjkHZWglUdXkpaYOs1
 4khE+OFyo6+2tzrjkX9gV+OmUFr58qiyqIA==
X-Gm-Gg: AZFdTZfAYT7qTyMFl9TkH7DIhsWYShoehWB4Q9I8JP1Tm8wMMSzEVI+c2XKgvjU3KDq
 PZSfp4bjQEk/YS/h/YUPDZM+JwW2N1CBgjqYWs4g/JPLMg0bxLHY04mM8ec3H5vWDkfHpUZPLqI
 hy7Zxg5zVoTv5cZ/UtwQzWT/oInkgu0MXJSqmKfLd+6vRnbT45rUitBxEUTpXGGyYU21syCH0rx
 BSASDf5C5wnxcMz8fXJamty7oGohIUaV8uhy1lxXuFCfHQ2gb7T/yXr3UGJRM5GYBEtxcXhjAIM
 Oopku+PVflDAUshap3WDOkOuzo09b5IhH9xLNvx9tYvufXUONxOVT7MNWqZhPQzMWPCA3s9KjjV
 cTezJDfQstT3VVvh1GbwCIb7Kf9hE4tR9r1M9ZA==
X-Received: by 2002:aa7:d355:0:b0:6b6:7231:7ebc with SMTP id
 4fb4d7f45d1cf-6ba37d606e0mr16556520a12.14.1795882276583; Sat, 28 Nov 2026
 08:11:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125114750.611805-1-yegorslists@googlemail.com>
 <awn6dlhtAbfX8QZu@waldemar-brodkorb.de>
In-Reply-To: <awn6dlhtAbfX8QZu@waldemar-brodkorb.de>
From: Yegor Yefremov <yegorslists@googlemail.com>
Date: Sat, 28 Nov 2026 17:11:50 +0100
X-Gm-Features: Aa3M54oMTN7xh69wmn4cq6ZbUEikwInYv7oLkMMRsDbLv9-zJKl52O1GLwLb5Oc
Message-ID: <CAGm1_kthim9bcsi3vWjBd8ME9H1pJMSSc4Prx1LYAZ72qFzAew@mail.gmail.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH] package/chawan: fix build with uClibc-ng
 without fenv.h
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgV2FsZGVtYXIsCgpPbiBGcmksIE5vdiAyNywgMjAyNiBhdCAxMDo0N+KAr1BNIFdhbGRlbWFy
IEJyb2Rrb3JiIDx3YnhAb3BlbmFkay5vcmc+IHdyb3RlOgo+Cj4gSGkgWWVnb3IsCj4gWWVnb3Ig
WWVmcmVtb3Ygd3JvdGUsCj4KPiA+IFRoZSBidW5kbGVkIFF1aWNrSlMgaW5jbHVkZXMgPGZlbnYu
aD4sIHdoaWNoIHVDbGliYy1uZyBvbmx5IHByb3ZpZGVzCj4gPiB3aXRoIFVDTElCQ19IQVNfRkVO
Vi4gQnVpbGRyb290IGVuYWJsZXMgaXQgZm9yIGhhcmQtZmxvYXQgdGFyZ2V0cyBvbmx5LAo+ID4g
c28gdGhlIGJ1aWxkIGZhaWxzIHdpdGggc29mdC1mbG9hdCB1Q2xpYmMtbmcgdG9vbGNoYWluczoK
PiA+Cj4gPiAgIGxpYi9xdWlja2pzL3F1aWNranMuYzozMzoxMDogZmF0YWwgZXJyb3I6IGZlbnYu
aDogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQo+ID4KPiA+IE5vdGhpbmcgaW4gcXVpY2tqcy5j
IHVzZXMgZmVudi5oLCBzbyBhZGQgYSBwYXRjaCBkcm9wcGluZyB0aGUgaW5jbHVkZS4KPiA+Cj4g
PiBUaGlzIGlzc3VlIGhhcyBiZWVuIHByZXNlbnQgc2luY2UgY29tbWl0IDllYzM0ZGMzNjNkNyAo
InBhY2thZ2UvY2hhd2FuOgo+ID4gbmV3IHBhY2thZ2UiKSwgYXMgY2hhd2FuIDAuNC40IGFscmVh
ZHkgaW5jbHVkZWQgZmVudi5oIGluIGl0cyBidW5kbGVkCj4gPiBRdWlja0pTLiBJdCB0aGVyZWZv
cmUgYWZmZWN0cyAyMDI2LjExLXJjMSBhbmQgbGF0ZXI7IG5vIG1haW50ZW5hbmNlCj4gPiBicmFu
Y2ggaXMgYWZmZWN0ZWQuCj4gPgo+ID4gRml4ZXM6Cj4gPiBodHRwczovL2F1dG9idWlsZC5idWls
ZHJvb3Qub3JnL3Jlc3VsdHMvMmQwODIzODQ5YzY5MGM2NDcxMjQ5YzA2NmYyMGI5ZGM4NDYwZjI1
Ygo+Cj4gVGhleSBmaXhlZCBpdDoKPiBodHRwczovL2dpdC5zci5odC9+YnB0YXRvL2NoYXdhbi9j
b21taXQvZGRkMzhjNzgyODVmZGY4N2Y0ZGZjZTY5M2M1ZjhkMDk1MjA3MTM5NAoKR3JlYXQuIFRo
YW5rcy4KClllZ29yCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6
Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
