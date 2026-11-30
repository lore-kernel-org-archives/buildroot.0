Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD92606A327
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 22:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dNN0VRug
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D524607B9;
	Mon, 30 Nov 2026 22:50:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lhUeJ76YZTzj; Mon, 30 Nov 2026 22:50:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDC5D607CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796079051;
	b=kVVNVv/GwEB2kAK/YjZBDtE8h6EHWI6TwGl6Ah+V+OglqUOPQqGzhy+vrTrZyjRNzTO6
	 lO8KW9TXmYPlSQH6e+vbn84WsOpGLyFIybn6Fnwo2wDQW7kEIYqsTcnbA8xa8pK/mElHI
	 5hbksfiv80NL4Vdq2xvD8WClDl6EWvuO0o0+CjKn2Ctxf8Ozdgt/sBMslg0Bo6TUIy0il
	 jC7FJba+d5bykLUzKU/p1/dhE9T96qGt6z05YaTyvPsknHns90gGgEnC6rf06uepwf0oe
	 GzL5rEPKtXDUcTfnx3cLCHD6z7iM7wAybQ7EQrR9MyiSPoMNaOzVfbxGqMccwwt9F6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=T84/vTIisMvlq8wY0LZaCv8GqtssmeOGmzi3GnqtTGs=;
	b=UimmVZMui7FBs96sxgZPfgDgp+H0+J++OOFOZk98YR1uQ69J/K0+yqgckLot1dJFGSCy
	 tmXxDNGvnPdkIUzMsZvABBC7agsF67gMSzDr4VTN0AXlUsNuyMcWjVvYjtWx0ZU6Bw9NQ
	 Aq+9T5kgSfU+8AIK3bYCa+V/9SpQkZTCBK9Wsnesir4/9z40fD4erq7oiZotxdNxd5NL4
	 Wb2JB7nBoI/R+OlNdZIcLUrDHoMXX1qGgRxQaYVg8G0ccBDXI3bKkPxEXYOegPd94q7IA
	 iQwGv3uxjUv7yndGXJPsZjGiZpCG2NR71fGoDuL9gtLRxLdpxM82MlNik9W/5t6HwiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796079051;
	bh=T84/vTIisMvlq8wY0LZaCv8GqtssmeOGmzi3GnqtTGs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dNN0VRugOME992dPA3m7BGovXsRQgIQEr08GpU1ytQMQMwSevB0TjY/iSkG0tvUHz
	 kcqfYE7U4IPMsoWdGRkShFKAZJDWu9e9NmkZoPhv1Pt4ZcVFv2s0QA+UjKgDcLZPTp
	 rhvqBN3tEiyemic0wwqFMtOo9qEVlowgo1d8ohckpxd4CcInsdkIwkFkSDKb9WI6qs
	 wvx2TaPNVu2m9y4VP8uZarGNRYFeNrAWliUYq9mB6FA/VlAcqpGU4eCWo7wGdKgYM5
	 kVW8sN67RBDTUT/r1ZRJcZo0pkjHH4x4SOBU5OAMX/moaVUhy1FeRAAQT91eSPtOVO
	 DuvYQbhA3ImFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDC5D607CB;
	Mon, 30 Nov 2026 22:50:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E88126D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 22:50:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3001A607CB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 22:50:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1bpHZhLOrldB for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 22:50:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6F84607B9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6F84607B9
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 22:50:46 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id E4E6713F86E;
 Mon, 30 Nov 2026 23:50:41 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 30 Nov 2026 23:50:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 23:50:41 +0100
To: =?UTF-8?Q?Jan_=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>, Christian
 Stewart <christian@aperture.us>
In-Reply-To: <20261130165746.1472865-1-sairon@sairon.cz>
References: <20261130165746.1472865-1-sairon@sairon.cz>
User-Agent: Webmail Free/1.6.22
Message-ID: <67e2168efb09d12e6b6a9577679346dc@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH/next 1/2] package/docker-cli: security bump
 to version 29.10.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMzAvMTEvMjAyNiAxNzo1NywgSmFuIMSMZXJtw6FrIHdyb3RlOgo+IGh0dHBzOi8vZG9jcy5k
b2NrZXIuY29tL2VuZ2luZS9yZWxlYXNlLW5vdGVzLzI5LyMyOTEwMQo+IAo+IEZpeGVzIENWRS0y
MDI2LTEzNTg0NCAoR0hTQS1mZmg2LThqY2ctY2ptdykgaW4gdGhlIHZlbmRvcmVkCj4gZ2l0aHVi
LmNvbS9tb2J5L3N5cy91c2VyIG1vZHVsZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBKYW4gxIxlcm3D
oWsgPHNhaXJvbkBzYWlyb24uY3o+CgpFdmVuIGlmIHRoaXMgc2VyaWVzIHdhcyBtYXJrZWQgZm9y
IGJyYW5jaCBuZXh0LCBJIGFwcGxpZWQgaXQgb24gbWFzdGVyCmJlY2F1c2UgaXQgaXMgYSBzZWN1
cml0eSBidW1wLiBBbHNvLCBJIGNoZXJyeS1waWNrZWQgMjkuMTAuMCBidW1wIGZyb20KYnJhbmNo
IG5leHQganVzdCBiZWZvcmUuCgpCZXN0IHJlZ2FyZHMsCgpKdWxpZW4uCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QK
YnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxt
YW4vbGlzdGluZm8vYnVpbGRyb290Cg==
