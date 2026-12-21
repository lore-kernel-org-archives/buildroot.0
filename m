Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECA3606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ii57fNUY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84D8380D82;
	Mon, 21 Dec 2026 17:03:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AghtmS1OmbpL; Mon, 21 Dec 2026 17:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A5D9580D7F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872623;
	b=OPq08vr3RNrVj4ClwZypaC19q3Zkbt9OaOgKDeQLJXumLByVTaesvbRZdQpi99+ZdXNK
	 BhEtEoddzjGPo8BMhPE1aqBEEqP/hhd4Le6S39a5FhUXyCcLIljkZIMvE3q7RcmTLwpzN
	 nHxr/RKo5xapz01lB1CmLvjpFOF+5hp4xegG8cBNINSlfeDCxyknDvN9TTUgrZNK3eKvd
	 HvKVvRWP644I8UNc9W3bvNBl6ombXPefM0cNyRj/yallUqHa3wcZXpxo/oHhg5/S40Pmc
	 DHSjDx8N+WyEx6VoZwd/dTpcLK+3QUE23UVwfrKNJns5KRTP9nmLsvLYjvM8ZBb4kxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=PKb2JbwjLC+Ka4yV4hDNoKLPc/3AXG/tm5Y5B+DX17s=;
	b=qRwwkuqRxs5CmVWSBTCWiqMffIpAtJ8oYQH0IS3GetqgS6fx4UpfulpcnXGhkJWgxVv6
	 RGhhaFbspXuuZjsN4ZylX5ywb2DhWNSohSoo1YAOmYu/v4clp64ezVoKy93cPzNsBh89K
	 V+2JO9PvVWbmFH5pM/8566YRJvxziIZNmL20uub2lAOmrN/KnnyyF7fiPCjamYHOAOjzG
	 W3qwu8q32ATxkdvkgY6ZWn0e+shS7FkFGvlr5CwxhOUo9px8JBEhEqVJKCCOl26DF7CBW
	 P9icZG0wux2JbOAN82hHfQbjnlafQtKZ7aHhNYO+1wZ27Uov8vwMQrPLSaajyoNxTXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872623;
	bh=PKb2JbwjLC+Ka4yV4hDNoKLPc/3AXG/tm5Y5B+DX17s=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=ii57fNUYO0RQ65DHoyFznkl/0uzIX6v0NnyUht8ZvrNu1inFuu+b6uUzpKTdn3J4Z
	 ROVkau8morZoiI5oU+9V6oHjxAJLpdxZWo37GDDqBWZfSXfv543/fiiteBAf3DpAL2
	 2au+u6L6CrJd3XklUmFgM3eu6IReI9YqW1gH3+lXiHtcvJIKPMDbnf0mCGYVc41OFx
	 XSe9R5xM/YWIJzHXMHm7GBU0tZlp8/4eAyd4JDC+mubMs1DouLFqQIprzEpK/QM41G
	 LDGji/XW5ljvE2rDbirzr4ezkU1P0BdNVQyoeX4FoYJdic8n7PavSG+yYCI+SxyCCr
	 MPNKt2/8PnJcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5D9580D7F;
	Mon, 21 Dec 2026 17:03:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B1D512A8
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:03:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9823A606B0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1sLV9mxE-HO2 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:03:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7ED9E6060C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7ED9E6060C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:03:39 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4efa69d4cc1so304020f8f.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:03:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797872618; x=1798477418;
 h=content-transfer-encoding:content-type:subject:from:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G8JENpgwxT/h900yyeWYO7bE10yySqQdCbx00IzlkmM=;
 b=bdlAVPvR4QUJhsDxTLF1bEHhgu5pZAklorLXOmQZXXQOGmwUHuuL0JnP7EGpNYAbBY
 CIsKhS04xGYbUcqiY42vyWic1Z7zJrHKyac0stN2hJm56AQ9wAIfOU9b53cW0Hpu4r+4
 2Kz2Vd5nJnzX4Cq/S9hkbsHbv71MyKPguCrrCEE62NYcTgAYWC26rYh3AA6GNu0qtkit
 2WnNAeA3AootAieMeRs+QyrNn3GCgOom2GgrHe5WVbZl3aUJP3qk7HulABN34WK7ob++
 NvHkyG25ePCh5vYcfkCpuO6hEkq5WRCb7QskCMK7zDbFBCgAvDAgWopOWxD/HrU0Wjw/
 f1JA==
X-Gm-Message-State: AB4q+uHcnaO+PKS6DqEQnUqekQ/2oGGuoe0RSy4fvuyBF2tpk9d5+9dD
 VgEiZbJYSRdwzsoxmvPgeYTOoF6WUfLEPkviydO9489DJvEAC/w7GBGop4oPeCsONf2ebLlaaXG
 T/ZZt
X-Gm-Gg: AZFdTZcGNJrn60V4KmDlKaTdxUtcaMypogiXtwiOafRjMDpqAsIbAthAaHs3NMXQG4Z
 ddG/0EwNXm9KljTTImCInXuE2WgwL+/EQYfEu9Cmq1muVnUzO8fFys+LIn5fYA04TGowY/Pbos/
 d/B4YdFoMgdHEltzKZqUiyBtTqHqOJ0F7XyZ6zehKH5Z+7JglqXR4QsNbiVqkQee9tJJPJayehL
 QmT513+wT2X9Jx0FP4O9ZRE6GkjuRPGXt3l+Si7xkvJeoDN+c+wniDvh0kF5mqcoyHm7cYBiu9f
 znC8LgWBQJtaeIj7NZ6c5GSpl/6es7TMdCRQFEDxx9kjy7yPwpB7oWPYXRK7VRcoRf17NOU7phx
 oc/d1vGwm4g3FNEdoGwifWmOrEDbgiSjSuaNSRowZIWYxdGITj4gtlNoNV7Tup/VY97/9gGrTJv
 +8ZIdPiNM9jseKW6avEPhrKT62DkX/K9eu6tXHxKj4brMo6Eh9NbZhMzss2O054hoCUkShsJ1+C
 V1NLaT+wLuUtLrtKnF45lvFLp0WQdAEb46K+HST0i+OxtGZg6sW8THnw7KqfNbq6wp7mBypoiY2
 TvohZExwW3gVi5AJNITGHpMVd0RPxncSreDF35Una2ji4aSiRLMBnxu4AFOqBIm0Avo20jpvO54
 Ox3PtdUd2btFu4kjEAMkIP+n45Gs+r9S2YQ==
X-Received: by 2002:a5d:5c83:0:b0:4ef:dfb5:d65b with SMTP id
 ffacd0b85a97d-4eff7986038mr1292049f8f.4.1797872618102; 
 Mon, 21 Dec 2026 09:03:38 -0800 (PST)
Received: from ?IPV6:2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a?
 ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd150dasm14810093f8f.2.2026.12.21.09.03.37
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 09:03:37 -0800 (PST)
Message-ID: <dbb89093-594e-4aa1-a479-d53bf5c3f56a@mind.be>
Date: Mon, 21 Dec 2026 18:03:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "buildroot@buildroot.org" <buildroot@buildroot.org>
Subject: [Buildroot] Buildroot Developers Meeting - FOSDEM 2027 edition
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVhciBCdWlsZHJvb3QgY29tbXVuaXR5LAoKVGhlIEZPU0RFTSAyMDI3IGNvbmZlcmVuY2Ugd2ls
bCB0YWtlIHBsYWNlIG9uIHRoZSB3ZWVrLWVuZCBvZiBKYW51YXJ5IAozMHRoIGFuZCAzMXN0IGlu
IEJydXNzZWxzLiBDb250aW51aW5nIHRoZSB0cmFkaXRpb24sIHRoZXJlIHdpbGwgYmUgYSAKQnVp
bGRyb290IERldmVsb3BlcnMgTWVldGluZyBvbiB0aGUgMyBmb2xsb3dpbmcgZGF5cywgZnJvbSBN
b25kYXkgMXN0IApGZWJydWFyeSB0byBXZWRuZXNkYXkgM3JkIEZlYnJ1YXJ5IDIwMjcuCgpJZiB5
b3UncmUgdXNpbmcgQnVpbGRyb290LCB3b3JraW5nIG9uIEJ1aWxkcm9vdCwgY29udHJpYnV0aW5n
IHRvIApCdWlsZHJvb3QsIG9yIGludGVyZXN0ZWQgaW4gY29udHJpYnV0aW5nLCB0aGlzIGlzIGEg
Z3JlYXQgb3Bwb3J0dW5pdHkgdG8gCm1lZXQgeW91ciBwZWVycyBpbiByZWFsIGxpZmUsIGdldCB0
b2dldGhlciB0byBtb3ZlIHNvbWUgcGF0Y2hlcyBmb3J3YXJkIAphbmQgZGlzY3VzcyB0aGUgcHJv
amVjdC4KClNlZSB0aGUgZXZlbnQgYW5ub3VuY2VtZW50OgoKIMKgIGh0dHBzOi8vZWxpbnV4Lm9y
Zy9CdWlsZHJvb3Q6RGV2ZWxvcGVyRGF5c0ZPU0RFTTIwMjcKCklmIHlvdSB3YW50IHRvIGF0dGVu
ZCwgcGxlYXNlIG1ha2Ugc3VyZSB0byByZWdpc3RlciB5b3VyIG5hbWUgb24gdGhhdCAKcGFnZSwg
c28gd2UgY2FuIHBsYW4gYWNjb3JkaW5nbHkuCgpUaGVyZSBpcyBzdGlsbCBubyBmaXhlZCBsb2Nh
dGlvbiBmb3IgdGhlIGV2ZW50LCBzbyBpZiB5b3UsIHlvdXIgY29tcGFueSAKb3IgYXNzb2NpYXRp
b24gd291bGQgaGF2ZSBhIHNwYWNlIGZvciB0aG9zZSAzIGRheXMgZm9yIH4xMCBkZXZlbG9wZXJz
LCAKcGxlYXNlIHJlYWNoIG91dCEKClNlZSB5b3Ugc29vbiwKVGl0b3VhbgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlz
dApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFp
bG1hbi9saXN0aW5mby9idWlsZHJvb3QK
