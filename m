Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EA9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=omTQ/vqK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDus5x54
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A747960AB8;
	Wed, 23 Dec 2026 10:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7QaHHzTRwMiL; Wed, 23 Dec 2026 10:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C9E660AC3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021160;
	b=R3NEEWh8STwZtV5huCSj7TxKl4659s5Y1KkDPO4t+g3CfxIM6U7M0FBFHxvuTopguR+p
	 St+247MXmCqHYxkze26/WNY1XnN07PxytcmDyVNx5veLpgl1Q3c1OA0KWuycAxuMCd5K+
	 KUMMj/635aYI86geLkKRExzluhwQaAYD9YEasM6qRCGfF0CZf3vn1UFWT62DlP9sHBG6X
	 qV5wOGq/neN30fXFUYJttVULhMKn/DSiNA+VoOqaViYzozM9pNt1Ttp6I89ghDeIcTKch
	 GVhDEzhtA6OOSHTbCGUHmAXl5Z+ztkR9NWVlVQz4sfVcpFQBATIjemwzlFxlTVS35yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cxSCEQYT1ZUCRDxJBrcJklKOy+F321ukAdjMXxo3/sI=;
	b=DCEWcuLIcadhYUL86D1bVUXn4rYJYQSh2nP/twogIyg5b9+Qw8cymcu7me+/g57Ob1pL
	 J3Xl87SUrN70ok/pNKUD1eeoP3I9i4anR448Vu0h3W8N44JuswA+csqGzDt33xlXohEQB
	 BUNrf6o9tz9woge2WHOnfKA6H+MH92zqbN38PETVWf16AZPxiZtc5vDR5gqAzv2hbN7BG
	 kKH3bgJk9DVny0q8o1RdXPZ/7JtdnhJG+l+erJfxWVUU2sr5dNYQLG4WRMoJubuS9NN7r
	 B7o8DkRXTTDgQeDtCSAwGSES9rSZXqCb1DQygNaQ6i7VX14jjOxDZdcKvhBuiyfCKAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021160;
	bh=cxSCEQYT1ZUCRDxJBrcJklKOy+F321ukAdjMXxo3/sI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=omTQ/vqKGJT7rdrL8qqwxo0l7RPT4RH1R1oQ3PeWmmZECkLNd8I9JXHuztQM9TFK/
	 us4cS6LeAtU8yWrRqaGgVQGqyjfQUWFfN/6zKByhXbnpIzdKejmdBhiNXgWYkthede
	 PlbwqNpA6tOQk6hAnbWvp9xB9g6iELobx5AcX2Qz7624ByezJmkXR/C1n6R3l/YO2O
	 gcNb+siNlmuW43LfJaI6sZQCFTMTRbEyA8kLAZmzXrOOaeNLrL9qXK8vHuBTL78oAm
	 txNAn0LraOu+e/82VmLW/nhmk/mI7WWwTLfJoQKMOZoOIyJ8d5zsbsDWpPxnLal0BH
	 xVA4slS6a1Dxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C9E660AC3;
	Wed, 23 Dec 2026 10:19:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11AE675
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC1C080E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b8JNV-UyV467 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A865880E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DDus5x54
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A865880E5F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:19:13 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso12605025e9.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798021151; x=1798625951; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8HxSYnNsmnsw/w7seREzW/M3qoWONpw4HxlP/cuSsRI=;
 b=DDus5x54Wx0gLeVZmmGovX7uqF1CeApwJ+RoYViMPMKxqiSgKP4MJOI68R5uk29bmJ
 t82iklx36P9N9KaLvlYeH3UsSLSeYUbjV96++z7PW1HgR6rPVa75I5WwIZ+VaxySLfA7
 ypIk6k+l+Y75v9S5rAwY0jRav6YNoTLYPG9AXAo37ppipR+ylfAWwN5G7warKGa5FlHq
 CnU4q/p0HVVWCyqAlV26Oo3Uj1l5XxYYhFSvMKGuxtpWQYSBMyf4wtaozgpDZ5VFqlFb
 1rzWM5YUOxeW7IEZ90CNdf5VTd3py9c1zNlMHOAjQX5xISBcfuj7ZWEALlNOcg8xXql4
 FGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021151; x=1798625951;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8HxSYnNsmnsw/w7seREzW/M3qoWONpw4HxlP/cuSsRI=;
 b=W7TF8cxAzsbKZjizIXtq35fWXWsrCfhfPXPVOnAkl8a4vvvuTrln1hSY5hCiNnQ+9y
 ySdooj/c5pFNG0SsfHWgOBwW7mYQm1dwutw02FGn5vgrcwvdMfQBcYQ8l3B0w2DnE/l6
 JZIxsktrRknnatjAXMnzZw8Hs44wSnxCFyWHu7g1Awo/HZgcMqDlDlGbuX6gith3F4wv
 c07EmQu7SPid/+YYHX5oPuU+39op7Q8dEo3Nxeucc5WS6CC1dAzrcuAnKK6DnNjQAuqC
 hjSoxLr6chhjODZjgOOHPkTkxM8xnD5K+vmbqLU7tuSG3RkUHaE0Lr84TWAy69bYmHKP
 x4SQ==
X-Gm-Message-State: AB4q+uHxX3jQY5lMht87Gj1HoNwzE5cl4ZrFlfJfqTXaJjZwA+lfze9Q
 BB1KmLmSI/BpJmJWFgvYd2T3ZcmSyZN9aaQbJtyjL6PBWYnEp/mkxsdrQVEsYusi
X-Gm-Gg: AZFdTZdlK2Ikjlf5ToSJ3pEiQKRxWbtT1ayM6i0NyNhFr1YuLDfIMzqNqKLDto0y079
 All3zpjZUdjC659q5NoHNGNafwv2wR0M+UoQXrXwYuJ7vcO9BTe+j0x+eXS77fFlBBpf1eBgu2v
 6JejE+8fv4Pe3kOM3FMN4P5m2uA4vK2/WzlUgiHiBQNXxH1zJB53sY/erdUlowAYw0S7nlp8b41
 ZQqQSjpVSy5fI6+8vyaICfto6T0L+rMr4hyyVfVDLV4Ey9u8+vQwMg3/73MSY+3xyeHWHY0t4uj
 z5P4h1o+C07cxrWZAN6KwRmmH9yJYtA1D+GcjxrJv1gK2XuTedIeDDqa7Z3iSmgUCoGcOR2lHgX
 Npng6hnq+DvQGzzt3kWSn8JpZIwMkPOMt6LhbhTXWOghPBP6Kz8PvzkXZchOnWJCA6NDtgYTRo0
 Fc5isGukL3XAdmOZYFqrhsBT7z6yLYQkSTBrVvmRZRePrj1m9rRxYnjV0thikcL67wrx0O7x5pM
 f2IxcuO0b2CthjxRBlVlfGynMGH20zO3rkUTJAC1JEbUyBBUSheuC/T5xOoEiKyQ/3mSU0pqQyo
 RsYlqNDRHcUbVVHeTnTWbQYwMdpDIfCXnGoSCUKv+IxS5vky7HzsqagYSILyTZerfZMQ/IRJxGk
 iEVTWYnZV2Y16hjC3VDQCJ7yG5S/0e5kUeE8+2dOeRaqLevOcARds3xXX2XAfjCsRpfqq2pne0z
 V7UKwUgnaedSB4t85gUqJ0hm/O0TzL7ThryCrPS/j1eYtKCf/BhcXsttWzANf8GHikstf2ma72F
 TY=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id
 5b1f17b1804b1-4bdcf8ccb48mr91011525e9.21.1798021151113; 
 Wed, 23 Dec 2026 02:19:11 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm359871375e9.12.2026.12.23.02.19.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 02:19:10 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 11:19:07 +0100
Message-ID: <20261223101351.7934-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/3] package/gcc: support musl on PowerPC SPE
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bXVzbCB1c2VzIGl0cyBzb2Z0LWZsb2F0IHZhcmlhbnQgZm9yIFNQRSBhbmQgb25seSBoYXMgYSA2
NC1iaXQgbG9uZwpkb3VibGUgb24gMzItYml0IFBvd2VyUEMuIGdjYyBpcyBjb25maWd1cmVkIHdp
dGggYSAxMjgtYml0IG9uZSBmb3IgU1BFLApzbyB0aGUgbXVzbCBidWlsZCBzdG9wcyB3aXRoOgoK
ICBlcnJvcjogdW5zdXBwb3J0ZWQgbG9uZyBkb3VibGUgdHlwZQoKZ2NjIDguNC4wLCB0aGUgb25s
eSB2ZXJzaW9uIHRoYXQgQnVpbGRyb290IG9mZmVycyBmb3IgU1BFLCBhbHNvIG1pc3Nlcwp0d28g
dGhpbmdzIGZvciBtdXNsIGluIGl0cyBTUEUgYmFja2VuZC4gSXQgdXNlcyB0aGUgb2xkIFBMVCwg
d2hpY2ggbXVzbApkb2VzIG5vdCBzdXBwb3J0LCBhbmQgaXQgYXNrcyBmb3IgdGhlIGxvYWRlciBi
eSBhIHdyb25nIG5hbWUuIFRha2UgdGhlCnBhdGNoZXMgZm9yIGJvdGggZnJvbSBUdXJyaXMgT1Ms
IHdoaWNoIHVzZWQgZ2NjIDggd2l0aCBTUEUgYW5kIG11c2wgb24KdGhlIFR1cnJpcyAxLnguCgpU
aGlzIGNoYW5nZXMgbm90aGluZyBmb3IgdUNsaWJjLW5nLgoKU2lnbmVkLW9mZi1ieTogSm9zZWYg
U2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4KLS0tCiAuLi5hZGQtdGhlLXNm
LXN1ZmZpeC10by10aGUtbXVzbC1sb2FkZXIucGF0Y2ggfCAzNSArKysrKysrKysrKysrKysrKysr
CiAuLi5lcnBjc3BlLXVzZS10aGUtc2VjdXJlLVBMVC13aXRoLW11c2wucGF0Y2ggfCAzNSArKysr
KysrKysrKysrKysrKysrCiBwYWNrYWdlL2djYy9nY2MubWsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgfCAgNSArLS0KIDMgZmlsZXMgY2hhbmdlZCwgNzMgaW5zZXJ0aW9ucygrKSwgMiBkZWxl
dGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL2djYy84LjQuMC8wMDA1LXBvd2Vy
cGNzcGUtYWRkLXRoZS1zZi1zdWZmaXgtdG8tdGhlLW11c2wtbG9hZGVyLnBhdGNoCiBjcmVhdGUg
bW9kZSAxMDA2NDQgcGFja2FnZS9nY2MvOC40LjAvMDAwNi1wb3dlcnBjc3BlLXVzZS10aGUtc2Vj
dXJlLVBMVC13aXRoLW11c2wucGF0Y2gKCmRpZmYgLS1naXQgYS9wYWNrYWdlL2djYy84LjQuMC8w
MDA1LXBvd2VycGNzcGUtYWRkLXRoZS1zZi1zdWZmaXgtdG8tdGhlLW11c2wtbG9hZGVyLnBhdGNo
IGIvcGFja2FnZS9nY2MvOC40LjAvMDAwNS1wb3dlcnBjc3BlLWFkZC10aGUtc2Ytc3VmZml4LXRv
LXRoZS1tdXNsLWxvYWRlci5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAw
MDAwLi42OGU4YzMxOWM2Ci0tLSAvZGV2L251bGwKKysrIGIvcGFja2FnZS9nY2MvOC40LjAvMDAw
NS1wb3dlcnBjc3BlLWFkZC10aGUtc2Ytc3VmZml4LXRvLXRoZS1tdXNsLWxvYWRlci5wYXRjaApA
QCAtMCwwICsxLDM1IEBACitGcm9tOiA9P1VURi04P3E/PUM1PUEwaW1vbj0yMEJvPUM1PTk5ZWs/
PSA8c2ltb24uYm9yZWtAbmljLmN6PgorRGF0ZTogV2VkLCAxMyBKdWwgMjAyMiAxMjozOTowNyAr
MDIwMAorU3ViamVjdDogW1BBVENIXSBwb3dlcnBjc3BlOiBhZGQgdGhlIC1zZiBzdWZmaXggdG8g
dGhlIG11c2wgbG9hZGVyCisKK1NQRSBwYXNzZXMgZmxvYXRpbmcgcG9pbnQgdmFsdWVzIGluIGdl
bmVyYWwgcHVycG9zZSByZWdpc3RlcnMsIGxpa2UgdGhlCitzb2Z0LWZsb2F0IEFCSS4gbXVzbCBi
dWlsZHMgaXRzIHNvZnQtZmxvYXQgdmFyaWFudCBmb3IgaXQgYW5kIGluc3RhbGxzCit0aGUgbG9h
ZGVyIGFzIC9saWIvbGQtbXVzbC1wb3dlcnBjLXNmLnNvLjEuIGdjYyBvbmx5IGFkZHMgdGhlIHN1
ZmZpeAord2l0aCAtbXNvZnQtZmxvYXQsIHNvIHRoZSBwcm9ncmFtcyBhc2sgZm9yIGEgbG9hZGVy
IHRoYXQgZG9lcyBub3QgZXhpc3QuCisKK1Rha2VuIGZyb20gVHVycmlzIE9TOgoraHR0cHM6Ly9n
aXRsYWIubmljLmN6L3R1cnJpcy9vcy9idWlsZC8tL2Jsb2IvMjc1ZDA1YmI3OTk0N2Y5ZmY4ZDk4
NDlhYzBhY2RkZTg1MWRjZDFmZi9wYXRjaGVzL29wZW53cnQvdG8tdXBzdHJlYW0vMDEwMi1nY2Mt
cHBjLWV4cGVjdC1zZi1sZC1zdWZmaXgtZXZlbi13aXRoLXNwZS1lbmFibGVkLnBhdGNoCisKK1Vw
c3RyZWFtOiBOL0EsIHRoZSBwb3dlcnBjc3BlIGJhY2tlbmQgd2FzIHJlbW92ZWQgaW4gZ2NjIDkK
K0NvLWF1dGhvcmVkLWJ5OiBQYWxpIFJvaMOhciA8cGFsaUBrZXJuZWwub3JnPgorU2lnbmVkLW9m
Zi1ieTogxaBpbW9uIEJvxZllayA8c2ltb24uYm9yZWtAbmljLmN6PgorW0pvc2VmOiBvbmx5IGNo
YW5nZSBzeXN2NC5oIGFuZCBhbHdheXMgYWRkIHRoZSBzdWZmaXgsIGJlY2F1c2UgdGhpcworIGJh
Y2tlbmQgaXMgb25seSB1c2VkIGZvciBTUEVdCitTaWduZWQtb2ZmLWJ5OiBKb3NlZiBTY2hsZWhv
ZmVyIDxwZXBlLnNjaGxlaG9mZXJAZ21haWwuY29tPgorLS0tCisgZ2NjL2NvbmZpZy9wb3dlcnBj
c3BlL3N5c3Y0LmggfCAyICstCisgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9nY2MvY29uZmlnL3Bvd2VycGNzcGUvc3lzdjQuaCBi
L2djYy9jb25maWcvcG93ZXJwY3NwZS9zeXN2NC5oCitpbmRleCA0ZjM1Mjc0Li41YTQxYzM1IDEw
MDY0NAorLS0tIGEvZ2NjL2NvbmZpZy9wb3dlcnBjc3BlL3N5c3Y0LmgKKysrKyBiL2djYy9jb25m
aWcvcG93ZXJwY3NwZS9zeXN2NC5oCitAQCAtNzgzLDcgKzc4Myw3IEBAIEVORElBTl9TRUxFQ1Qo
IiAtbWJpZyIsICIgLW1saXR0bGUiLCBERUZBVUxUX0FTTV9FTkRJQU4pCisgI2RlZmluZSBHTElC
Q19EWU5BTUlDX0xJTktFUiAiL2xpYi9sZC5zby4xIgorICNkZWZpbmUgVUNMSUJDX0RZTkFNSUNf
TElOS0VSICIvbGliL2xkLXVDbGliYy5zby4wIgorICNkZWZpbmUgTVVTTF9EWU5BTUlDX0xJTktF
UiBcCistICAiL2xpYi9sZC1tdXNsLXBvd2VycGMiIE1VU0xfRFlOQU1JQ19MSU5LRVJfRSAiJXtt
c29mdC1mbG9hdDotc2Z9LnNvLjEiCisrICAiL2xpYi9sZC1tdXNsLXBvd2VycGMiIE1VU0xfRFlO
QU1JQ19MSU5LRVJfRSAiLXNmLnNvLjEiCisgI2lmIERFRkFVTFRfTElCQyA9PSBMSUJDX1VDTElC
QworICNkZWZpbmUgQ0hPT1NFX0RZTkFNSUNfTElOS0VSKEcsIFUsIE0pIFwKKyAgICIle21nbGli
YzoiIEcgIjs6JXttbXVzbDoiIE0gIjs6IiBVICJ9fSIKZGlmZiAtLWdpdCBhL3BhY2thZ2UvZ2Nj
LzguNC4wLzAwMDYtcG93ZXJwY3NwZS11c2UtdGhlLXNlY3VyZS1QTFQtd2l0aC1tdXNsLnBhdGNo
IGIvcGFja2FnZS9nY2MvOC40LjAvMDAwNi1wb3dlcnBjc3BlLXVzZS10aGUtc2VjdXJlLVBMVC13
aXRoLW11c2wucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMC4uYThj
M2ExYjUxYgotLS0gL2Rldi9udWxsCisrKyBiL3BhY2thZ2UvZ2NjLzguNC4wLzAwMDYtcG93ZXJw
Y3NwZS11c2UtdGhlLXNlY3VyZS1QTFQtd2l0aC1tdXNsLnBhdGNoCkBAIC0wLDAgKzEsMzUgQEAK
K0Zyb206ID0/VVRGLTg/cT89QzU9QTBpbW9uPTIwQm89QzU9OTllaz89IDxzaW1vbi5ib3Jla0Bu
aWMuY3o+CitEYXRlOiBXZWQsIDEzIEp1bCAyMDIyIDE4OjQ2OjMxICswMjAwCitTdWJqZWN0OiBb
UEFUQ0hdIHBvd2VycGNzcGU6IHVzZSB0aGUgc2VjdXJlIFBMVCB3aXRoIG11c2wKKworbXVzbCBv
bmx5IHN1cHBvcnRzIHRoZSBzZWN1cmUgUExULiBnY2MgdXNlcyBpdCBieSBkZWZhdWx0IHdpdGgg
bXVzbCBvbgordGhlIG90aGVyIFBvd2VyUEMgdGFyZ2V0cywgYnV0IHRoZSBjaGVjayBpcyBtaXNz
aW5nIGZvciBTUEUuIEFsbCBkeW5hbWljCitwcm9ncmFtcyB0aGVuIGRpZSB3aXRoIGFuIGlsbGVn
YWwgaW5zdHJ1Y3Rpb24uCisKK1Rha2VuIGZyb20gVHVycmlzIE9TOgoraHR0cHM6Ly9naXRsYWIu
bmljLmN6L3R1cnJpcy9vcy9idWlsZC8tL2Jsb2IvMjc1ZDA1YmI3OTk0N2Y5ZmY4ZDk4NDlhYzBh
Y2RkZTg1MWRjZDFmZi9wYXRjaGVzL29wZW53cnQvdG8tdXBzdHJlYW0vMDEwMy1nY2MtcHBjLWVu
YWJsZV9zZWN1cmVwbHQteWVzLWZvci1wb3dlcnBjLWxpbnV4LXNwZS5wYXRjaAorCitVcHN0cmVh
bTogTi9BLCB0aGUgcG93ZXJwY3NwZSBiYWNrZW5kIHdhcyByZW1vdmVkIGluIGdjYyA5CitTaWdu
ZWQtb2ZmLWJ5OiBQYWxpIFJvaMOhciA8cGFsaUBrZXJuZWwub3JnPgorU2lnbmVkLW9mZi1ieTog
xaBpbW9uIEJvxZllayA8c2ltb24uYm9yZWtAbmljLmN6PgorW0pvc2VmOiBvbmx5IGNoYW5nZSBp
dCBmb3IgbXVzbF0KK1NpZ25lZC1vZmYtYnk6IEpvc2VmIFNjaGxlaG9mZXIgPHBlcGUuc2NobGVo
b2ZlckBnbWFpbC5jb20+CistLS0KKyBnY2MvY29uZmlnLmdjYyB8IDQgKysrKworIDEgZmlsZSBj
aGFuZ2VkLCA0IGluc2VydGlvbnMoKykKKworZGlmZiAtLWdpdCBhL2djYy9jb25maWcuZ2NjIGIv
Z2NjL2NvbmZpZy5nY2MKK2luZGV4IDQ3Y2ZjZTIuLmJjYWJhYzEgMTAwNjQ0CistLS0gYS9nY2Mv
Y29uZmlnLmdjYworKysrIGIvZ2NjL2NvbmZpZy5nY2MKK0BAIC0yNTA0LDYgKzI1MDQsMTAgQEAg
cG93ZXJwYyotKi1saW51eCpzcGUqKQorIAl0bV9maWxlPSIke3RtX2ZpbGV9IHBvd2VycGNzcGUv
bGludXguaCBnbGliYy1zdGRpbnQuaCIKKyAJdG1ha2VfZmlsZT0iJHt0bWFrZV9maWxlfSBwb3dl
cnBjc3BlL3QtcHBjb3MgcG93ZXJwY3NwZS90LWxpbnV4IgorIAl0bV9maWxlPSIke3RtX2ZpbGV9
IHBvd2VycGNzcGUvbGludXhzcGUuaCBwb3dlcnBjc3BlL2U1MDAuaCIKKysJY2FzZSAke3Rhcmdl
dH0gaW4KKysJICAgICotbGludXgqLW11c2wqKQorKwkJdG1fZmlsZT0icG93ZXJwY3NwZS9zZWN1
cmVwbHQuaCAke3RtX2ZpbGV9IiA7OworKwllc2FjCisgCTs7CisgcG93ZXJwYyotKi1saW51eCop
CisgCXRtX2ZpbGU9IiR7dG1fZmlsZX0gZGJ4ZWxmLmggZWxmb3MuaCBnbnUtdXNlci5oIGZyZWVi
c2Qtc3BlYy5oIHJzNjAwMC9zeXN2NC5oIgpkaWZmIC0tZ2l0IGEvcGFja2FnZS9nY2MvZ2NjLm1r
IGIvcGFja2FnZS9nY2MvZ2NjLm1rCmluZGV4IDIxNTJiODFmNzcuLjRhZTQxZWZiN2IgMTAwNjQ0
Ci0tLSBhL3BhY2thZ2UvZ2NjL2djYy5taworKysgYi9wYWNrYWdlL2djYy9nY2MubWsKQEAgLTI1
NywxMSArMjU3LDEyIEBAIGlmbmVxICgkKEdDQ19UQVJHRVRfTU9ERSksKQogSE9TVF9HQ0NfQ09N
TU9OX0NPTkZfT1BUUyArPSAtLXdpdGgtbW9kZT0kKEdDQ19UQVJHRVRfTU9ERSkKIGVuZGlmCiAK
LSMgRW5hYmxlIHByb3BlciBkb3VibGUvbG9uZyBkb3VibGUgZm9yIFNQRSBBQkkKKyMgRW5hYmxl
IHByb3BlciBkb3VibGUvbG9uZyBkb3VibGUgZm9yIFNQRSBBQkkuIE9uIDMyLWJpdCBQb3dlclBD
LCBtdXNsCisjIG9ubHkgc3VwcG9ydHMgYSA2NC1iaXQgbG9uZyBkb3VibGUuCiBpZmVxICgkKEJS
Ml9QT1dFUlBDX0NQVV9IQVNfU1BFKSx5KQogSE9TVF9HQ0NfQ09NTU9OX0NPTkZfT1BUUyArPSBc
CiAJLS1lbmFibGUtb2Jzb2xldGUgXAotCS0td2l0aC1sb25nLWRvdWJsZS0xMjgKKwkkKGlmICQo
QlIyX1RPT0xDSEFJTl9VU0VTX01VU0wpLC0td2l0aG91dC1sb25nLWRvdWJsZS0xMjgsLS13aXRo
LWxvbmctZG91YmxlLTEyOCkKIGVuZGlmCiAKICMgT25seSB0aGUgODU0OCAoZTUwMHYyKSBoYXMg
ZG91YmxlLXByZWNpc2lvbiBTUEUgaW5zdHJ1Y3Rpb25zCi0tIAoyLjUwLjEgKEFwcGxlIEdpdC0x
NTUpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWls
ZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMu
YnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
