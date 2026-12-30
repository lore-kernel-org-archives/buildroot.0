Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF631606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LcT6gI7A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd74g/Xj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80A08404C8;
	Wed, 30 Dec 2026 04:07:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n5oKSq-CdBdl; Wed, 30 Dec 2026 04:07:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F8CD4043A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798603661;
	b=bfUiPZLOeNZldMhoQOBtghTbec5ZpxZK7EI4Bxs+jrIx5ViftlRGAEQ370HYSRFzpal0
	 WVBD43C7THX95nKK2LNOZZsuiWqWthXAMbgOSJtGfyBcB2ehyIsqe40xCjEIOCiaFXxkp
	 SvOxkPUEvTGx8FhRjKitENIQgBlxRk7NuPqcVCf7q9MI9LtEvrHUwwp+ojbN57LPLBS80
	 zPpJHhFrf+i2mQ1AFBQCwBiWGV+L9BajRXPcpuAJSxah/RbuP4/9+f1sYSvbKVMioC160
	 x1vmU1sNA59XlKrxr3NbeB9po4TlvPkg6PU4kGuooDIKgvsVRSCgsDfWrBSisUK2EKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798603661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:To:Cc:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5C8PRtfR3HGHRhnZXbO+WwW3dho6hu+e7Vy9AiVNbg0=;
	b=RJDaVCgP3kVM1DQqDOldi0Arf3JMZOAQ7kQl5JDl+ndSMVZdM3I703SehMZRGzSicT9c
	 V4H9siKYTltaiTB4QtFjoVWvs/CkTyouiJARsY7Gi+d/UrJOucyUIR7F/YO/BVKP+nlhR
	 hKvAHfmvnUvSK8PfZbewxKfrV01Y2SLxf8b2trye3B3QGZkIVDmdN34rbb0eztnnnibLI
	 NWmZYiAopuMIN8I9QCMHetnULN/bmVlz6D9SdzizORNOx/Xn2l168HDhkBEGLTCKEFOJQ
	 2iwjn/iH1v7BncW0lcFdaZ9fQ7uYJjeJagCtNhf/W1E4hrBjefepNDmlr+RMlucHLLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798603661;
	bh=5C8PRtfR3HGHRhnZXbO+WwW3dho6hu+e7Vy9AiVNbg0=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LcT6gI7ABHkMsF4fBZWMnrE6oP3+vXMQfgK1hXTmxClfY4Z4vOqydfZoMo61kGb0X
	 dLRgRqtC3noUL65OybuQkkKKwGnQcrH/iOPXMiQI/SLYzIIWGzDL5ezn4dbes8Jzzj
	 9uHzaDd7g4UUyJG656tFi2ZWAT6UA/mtjNenBOUFHvt9tv85mRWCJ3uhOkfj5YJhap
	 A22fFlUQMR5HhUQ4VJ/1pkia6pt1LCB7sLxrWGyWdfDMdvrzDFstHDZkkcSL9t4f3f
	 RhmGvogzrpCtXytpHAc0C96fEGElqZyvFhDSm+nHBHbSweR1gDyOTxWyW2i/rQZlhH
	 4AtxMp+iYcr3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F8CD4043A;
	Wed, 30 Dec 2026 04:07:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CEE81A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:07:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2352C60678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:07:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CX_1A586w1TC for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:07:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2C61060661
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qd74g/Xj
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C61060661
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:07:38 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-586d85fe10dso4046286b6e.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603657; x=1799208457; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aoe8az5X1Tx+pZX2qoy/Td399+3oPyY5jtoZWif6rOc=;
 b=qd74g/XjerEpt8zh0daPJ2rUkMSF/KReM9HMxYUFV6w2jgUjapamRXw2nbuDeuR7AR
 5+Mb3GlvWNqVtTAvR6he7laIlSPeHHNdD+FcMAy0YX6UtElRk70gy0ZVAeJBPh7uOlAL
 MoOZ6wHqaspj6CuXAq0pWfvCHEtAql+LkHftcZ13BiX7TYySIg5kX816C8GiR+rWUkdU
 nG5zLsMVqJalkIMo4JtMYZ2w9X1BmGCXJI2iaGYJg2XHA6n2koBFLlawR733b3YuipFF
 JgvxW80Anw7+g1UbRX+MuCLRRcOqqYnfRowwvLcwiIG/NVK8pkdDf4adi4UfrZeJsKwA
 4IFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603657; x=1799208457;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aoe8az5X1Tx+pZX2qoy/Td399+3oPyY5jtoZWif6rOc=;
 b=i2jCSf2vtQNcSCFcesIlOAuFHIcNrPvI2Yl0YGOeoyH1YfnuP3RpDcsg3VZIPxflCT
 86qms6qbLGV77kBXYHUz5uUjOGfo8YZCPlJUgpBjuB/l80OLvnOm2/5laCRc7muMtcGN
 hqzKrO5LWJVG8DrWkV9jgFb/6Gy9SPoMH9T07iLAPKwucyr6DImvvImjQBgQYQOQ3cSM
 baNDPE0XE7SkTrf6+H4uCDYD7RZS7TSuDg48rufEZNaC19c2AOX+TMMzxuon1ZuZBSLv
 huGYkq/9CLcQ9EN61Wob/qScuIJ9bo1bwFlecMmDaJwp0Et8p2gPpA4u0rN9gP4ZLqVu
 f75A==
X-Forwarded-Encrypted: i=1;
 AL+hErFAlJCrt3xspOBfBa4mXf96cJWq/DXhXUMtMByV+wcP6fgdy6Uia03lqx9iP9MhuLJrrvJFFSxgQr8=@buildroot.org
X-Gm-Message-State: AB4q+uERed4hgmXgjK6YcTIg42wSDbmhjnJc9uRmLIs5dW62QtWH8qS3
 SOChvEXrt1qZAyR5vlxFk4dx+OIaZyTim2bufeYZ7reBzt27K4+hv+i8AOv3nEU6PH45F504/Mj
 +YoYBsGeBeTNtLv6Q/O3gCs8C7dfmWsc=
X-Gm-Gg: AZFdTZcIh8/DSJrBqPEg4CyvQ0r4j0iom4lF00iH1oSX6VRCWffZrbu/dyhcRoDQrc5
 g8q+kzoR+DHxMsOELme0JPewnC6pfTBpIwx+wkcnbc2FihP6O98MZRRAtaozGBjoLWKSP5v64tP
 HMuhXLkK5dplR1zH5PJpymQL28r79fovmELVTIstZb8vVGn6oWlwnHrA6pyVA52TU3CE8JPPnNB
 8XeYeS2YY1Uc5uwOkiYv21gJjYbuaqYleFoJmEomRSPSS4CkoplKRFVs4sWfH1DqzbWakgvxjKA
 ouRkNUpMls/KwbLxkzUSyz3cZX21rY1voYPAHjNFiapXL6FFteZ266xGclhNZdi0rNAEXYB+dCn
 6CwOPLAdLiLIeNwWPFJT+7Kyll+xU4ev20dOm3PM4zKWF7oys0ilCGnfM6Q==
X-Received: by 2002:a05:6808:6710:b0:580:cde7:7619 with SMTP id
 5614622812f47-589a2d3c4famr21264176b6e.34.1798603657622; Tue, 29 Dec 2026
 20:07:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229214816.576530-1-j@j-ernberg.se>
 <20261229214816.576530-3-j@j-ernberg.se>
 <azQxx8cTF9OfMWEW@windsurf>
In-Reply-To: <azQxx8cTF9OfMWEW@windsurf>
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Tue, 29 Dec 2026 20:07:01 -0800
X-Gm-Features: Aa3M54rdkA7N4b8f4agBySbDm14TjjgapZvuuB-KJEXm3Pu2baLfDs0aMbwLR4A
Message-ID: <CAMWSM7gb=ZfuQDRnL-cxP4wWcq07gB+bMsobpBy-=FEhDhrYug@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: John Ernberg <j@j-ernberg.se>, buildroot@buildroot.org,
 Bernd Kuhls <bernd@kuhls.net>, 
 Romain Naour <romain.naour@gmail.com>, Adam Ford <aford173@gmail.com>
Subject: Re: [Buildroot] [PATCH 2/2] package/libglvnd: Drop the package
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpPbiBUdWUsIERlYyAyOSwgMjAyNiBhdCAyOjIw4oCvUE0gVGhvbWFzIFBldGF6em9u
aQo8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBIZWxsbywKPgo+IE9u
IFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDEwOjQ4OjE2UE0gKzAxMDAsIEpvaG4gRXJuYmVyZyB3cm90
ZToKPiA+IEVuYWJsaW5nIHRoZSBwYWNrYWdlIGFzIGEgTElCR0wgc291cmNlIHdpbGwgY2F1c2Ug
YnVpbGQgZmFpbHVyZXMgaW4KPiA+IHhzZXJ2ZXIgYW5kIHh3YXlsYW5kLCB3aXRoIHRoZSBmb2xs
b3dpbmcgZXJyb3JzOgo+ID4KPiA+ICAgICBjb25maWd1cmU6IGVycm9yOiBQYWNrYWdlIHJlcXVp
cmVtZW50cyAoZml4ZXNwcm90byA+PSA2LjAKPiA+ICAgICBkYW1hZ2Vwcm90byA+PSAxLjEgeGNt
aXNjcHJvdG8gPj0gMS4yLjAgeHRyYW5zID49IDEuMy41IGJpZ3JlcXNwcm90bwo+ID4gICAgID49
IDEuMS4wIHhwcm90byA+PSA3LjAuMzEgcmFuZHJwcm90byA+PSAxLjYuMCByZW5kZXJwcm90byA+
PSAwLjExCj4gPiAgICAgeGV4dHByb3RvID49IDcuMi45OS45MDEgaW5wdXRwcm90byA+PSAyLjMu
OTkuMSBrYnByb3RvID49IDEuMC4zCj4gPiAgICAgZm9udHNwcm90byA+PSAyLjEuMyBwaXhtYW4t
MSA+PSAwLjI3LjIgdmlkZW9wcm90byByZWNvcmRwcm90byA+PQo+ID4gICAgIDEuMTMuOTkuMSBy
ZXNvdXJjZXByb3RvID49IDEuMi4wIHhmODZkcmlwcm90byA+PSAyLjEuMCBnbHByb3RvID49Cj4g
PiAgICAgMS40LjE3IGRyaSA+PSA3LjguMCBkcmkzcHJvdG8gcHJlc2VudHByb3RvID49IDEuMiB4
aW5lcmFtYXByb3RvCj4gPiAgICAgeGtiZmlsZSAgcGl4bWFuLTEgPj0gMC4yNy4yIHhmb250MiA+
PSAyLjAuMCB4YXUgeHNobWZlbmNlID49IDEuMQo+ID4gICAgIHhkbWNwKSB3ZXJlIG5vdCBtZXQ6
Cj4gPgo+ID4gICAgIFBhY2thZ2UgJ2RyaScgbm90IGZvdW5kCj4gPgo+ID4gICAgIENvbnNpZGVy
IGFkanVzdGluZyB0aGUgUEtHX0NPTkZJR19QQVRIIGVudmlyb25tZW50IHZhcmlhYmxlIGlmIHlv
dQo+ID4gICAgIGluc3RhbGxlZCBzb2Z0d2FyZSBpbiBhIG5vbi1zdGFuZGFyZCBwcmVmaXguCj4g
Pgo+ID4gYW5kIGZvciB4d2F5bGFuZDoKPiA+Cj4gPiAgICAgRVJST1I6IERlcGVuZGVuY3kgImRy
aSIgbm90IGZvdW5kCj4gPgo+ID4gU2luY2UgdGhlIHBhY2thZ2UgaXMgbm90IGludGVncmF0ZWQg
Y29ycmVjdGx5IGFuZCBkb2Vzbid0IGhhdmUgYW55IHJlYWwKPiA+IHVzZSBpbiBidWlsZHJvb3Qg
ZHVlIHRvIG1lc2EzZCBiZWluZyB0aGUgb25seSBwcm92aWRlciwgdGhlIHBhY2thZ2UgaXMKPiA+
IHJlbW92ZWQuCj4gPgo+ID4gU3VnZ2VzdGVkLWJ5OiBUaG9tYXMgUGV0YXp6b25pIDx0aG9tYXMu
cGV0YXp6b25pQGJvb3RsaW4uY29tPiBbMV0KPiA+IENjOiBBZGFtIEZvcmQgPGFmb3JkMTczQGdt
YWlsLmNvbT4KPiA+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2J1aWxkcm9vdC9hdFlM
TV9OS2lDd1NwSlNVQHdpbmRzdXJmLyBbMV0KPiA+IFNpZ25lZC1vZmYtYnk6IEpvaG4gRXJuYmVy
ZyA8akBqLWVybmJlcmcuc2U+Cj4KPiBUaGFua3MgZm9yIHB1dHRpbmcgdGhpcyB0b2dldGhlci4K
Pgo+IEZvciB0aGUgcmVjb3JkOiBJIHN1cHBvcnQgdGhpcyByZW1vdmFsLiBXZSBoYXZlbid0IGFk
ZGVkIGFueSBvdGhlcgo+IE9wZW5HTCBwcm92aWRlciBjb21wYXRpYmxlIHdpdGggbGliZ2x2bmQg
c2luY2UgaXQgd2FzIGludHJvZHVjZWQsIGl0Cj4gYWRkcyBjb21wbGV4aXR5IGFuZCBkb2Vzbid0
IGFjdHVhbGx5IHdvcmsgd2VsbC4KPgo+IFNvIHVubGVzcyBhbnlib2R5IG9iamVjdHMsIEknbGwg
bWVyZ2UgdGhpcyByZW1vdmFsLCBidXQgSSdsbCBsZWF2ZSBhCj4gZmV3IGRheXMgYmVmb3JlIGRv
aW5nIHRoYXQuCj4KClByYWN0aWNhbGx5IHNwZWFraW5nLCB0aGUgb25seSByZWFsIHVzZSBvZiBs
aWJnbHZuZCB3YXMgbWl4aW5nCnByb3ByaWV0YXJ5IGFuZCBvcGVuIHNvdXJjZSBpbXBsZW1lbnRh
dGlvbnMgb2YgbGliR0wgb24gdGhlIHNhbWUKc3lzdGVtLiBBcyBmYXIgYXMgSSdtIGF3YXJlLCB0
aGVyZSdzIHJlYWxseSBvbmx5IG9uZSB2ZW5kb3IgbGVmdCB3aGVyZQp0aGF0IG1pZ2h0IGJlIGRl
c2lyYWJsZS4gVHlwaWNhbGx5IHlvdSdkIHNlZSB0aGlzIGluIGxhcHRvcHMgd2l0aApoeWJyaWQg
Z3JhcGhpY3MuCgpCYXNpY2FsbHkgZXZlcnkgb3RoZXIgZ3JhcGhpY3MgdmVuZG9yIGhhcyBhIHdp
ZGVseSB1c2FibGUgb3BlbiBzb3VyY2UKVU1EIHNoaXBwZWQgYnkgTWVzYSwgbWFraW5nIGdsdm5k
IGFsbCBidXQgbW9vdC4KCkZvciB1c2VycyB3aG8gbWlnaHQgc3RpbGwgd2FudCB0byB1c2UgZ2x2
bmQsIEkgc3VzcGVjdCB0aGV5IGNvdWxkCm1hbmFnZSB3aXRoIGEgYnIyLWV4dGVybmFsIGxpYmds
dm5kLCBvciBldmVuIGEgY29udGFpbmVyLgoKSSdtIGluIGZhdm9yIG9mIGRyb3BwaW5nIGl0LgoK
QmVzdCwKSm9zZXBoCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6
Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
