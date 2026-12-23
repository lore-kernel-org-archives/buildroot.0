Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DFB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KY1xIpKx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jFgC0+IZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0255B40CA0;
	Wed, 23 Dec 2026 22:59:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id socX501JlPFJ; Wed, 23 Dec 2026 22:59:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 06A6240CA8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066797;
	b=cvaP9jmDGACfAr3r4sD8GNd38GTKvpGqyW2hnR0ErydeqfzxCeiClG6mdNxpws3LTqW4
	 pTDnuqRBzXwj+1l+Q4Ensp2kJA+0/Qo0NR1ECvxGVb6gnQfsgK9Hrgtv7ZYUi7eyZ78Aq
	 r9wkOBylWO31R5i75xi0QCJYjn03LlrEj5lYlUa8NWhU1Yd1Mde1qW4c4bWUngzJdRALP
	 ldLjPEAACv78KN7XWZ2UcBkyrCsNxFHZ/W5YgvQIHWv8De4+BF3p1jBOta7RTkByxobbl
	 8RRFDwlPegHYotYi4AuQtXsWQb0m7WN4azW5pBR373E9Di97H9sOiHgN29/BWQfh2XQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066797;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OeZhPUFocrKgWMmZPTgf00PYTr67tuDcT9ESVKsMfp8=;
	b=MJeALGaHAbAqjUkSJFoK7txbMsW4Tamo1yXrQc5tuLjPrzM8H3933ZsW9VHPH2CHf1+N
	 F3QTO7d7wZysOduUjFvLLiaPVorEs1BdKOjryQaCCaPelWeYiRcE3VQffOkp1OZ77Z3DJ
	 D6Fm3RE6izkaSUr6HYoW3qwlQgyvsKPz5r+XsTPprixTWzad6Myryyceo4PwVQ9OqBqaS
	 H3z5A5MDdqCDTXUmEzv5t5qFwlLhnE+xuUXmSlDuZMzM0QmI/m5bQe9hQZ38LWb3gyBN6
	 Ih5PavJkg/AjajdhnZL3Ahp2Sr99FiJL/ceYKBmhJnEipxaP+wUb3fe8LAhxNC2eITg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066797;
	bh=OeZhPUFocrKgWMmZPTgf00PYTr67tuDcT9ESVKsMfp8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KY1xIpKxHA8ii3i8oa7kAOAZJAGeLo3IQ5aDo12JHK3zpN5odYVRRk64a653Ka+c/
	 /1PI3Ui7IywDoBiC0X7MVKePwPt+t9sDhCTWXS+DkHbIomD+8yyqjpsWRE2BtjeO4w
	 mBSd+fT1TRTuEsqA1mBrUOA0omiNzGD6lWSOvg2GLexR/n8UBmkWcJ36sUfRkAJBG6
	 9CQCjPqt6FCZfi/kpH1jCV4T2R1PfVNIs+QjDOSOZLDqGHWMf8mHfJaMwR5FKOPXZE
	 j2Eqkwfiov/MSz5+et0LFXnWxmLsoAd6ylQYwgnvgwZYH/1Uyyf6wwFWHfbrjU23vp
	 sb0KeKMHv23DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06A6240CA8;
	Wed, 23 Dec 2026 22:59:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 833C02A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 697B7606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6rimsEsP_jQ9 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5FBD1606F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jFgC0+IZ
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5FBD1606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJExSiDFFSE1gVJFxPwtD; Wed, 23 Dec 2026 23:59:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066790; bh=kgaW+8udIw2DJImP4kF0xA7wPgZyaL6Ixe6JTnimi90=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jFgC0+IZYSf1QEMEj1r9/UgoMtfmdidZqLpN84RH7sZftNLxzO9+a8c/dK/K5esgh
 30Cqa+VwpFT+/oSWpT9VVVgjZ6cpG+O4NhV3JVD1Ax/nOS6l3JZ0WOt7XJqVygQDrp
 AGaWFGRxIxwp6gNxCidpxapbrDe8Vd1o6D3wXFWxMxKZdiMD1Fx8axkVuIRgG/Eu06
 HJKvwaNn1p0iQehYD+0yILXpoMNgNViaJp+rTKUNktQGRxObUVQOg0Fwh8xDkWisOu
 HZAzOXNhW3RJPXF9uobZsx8FWfAux+ZzcrmlstVlC0ttrNW1PZs9Y8LsvqGHCtShbf
 OXDIukTVERZfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Fl=C3=A1vio_Tapaj=C3=B3s?= <flavio.tapajos@newtesc.com.br>
Cc: buildroot@buildroot.org
In-Reply-To: <20250714144433.920378-1-flavio.tapajos@newtesc.com.br>
References: <20250714144433.920378-1-flavio.tapajos@newtesc.com.br>
Message-ID: <179806678959.962175.11175338906273158654@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE37pURbt/xjVyQnH3G+3OnW74tqNcV2tF4gaxoFBLGGGB3/aq+8g8hxbQ/9Ij24x2syon4HU6BBe/DoUvqVzshtuSRcPYMJZTM+Zn/klmd36KUfoTXJ
 NEUTI1th9WUEYqKT/E8NT79Dr/wXQcfLg5xAoSeqrOJ67hn/rgSXOB20oCiTJa/vjU2iUCxIDGZl3EInomHtDzr3fkI0O2D5EFzx+jFHl6nfTB8T0ZJdaRkV
 Mzy7/4MWUumB/1r4n9GdXsGJR5+zDd4g2W1ZG+u5hq5s5+MVXO2JQ4BwKNwFN7Ab
Subject: Re: [Buildroot] [PATCH v4 1/1] package/nanomq: new package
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

SGkgRmzDoXZpbywKCj4gK05BTk9NUV9DT05GX09QVFMgKz0gLUROTkdfRU5BQkxFX0pXVD1PTgoK
SSBidWlsdCBOYW5vTVEgMC4yMy4xMCBvbiBBUk12NyBhbmQgcmVjb25maWd1cmVkIHdpdGgKQlIy
X1BBQ0tBR0VfTkFOT01RX0pXVD15LiBDTWFrZUNhY2hlLnR4dCBjb250YWlucwpOTkdfRU5BQkxF
X0pXVDpVTklOSVRJQUxJWkVEPU9OIGJ1dCBFTkFCTEVfSldUOkJPT0w9T0ZGLiBUaGUgdG9wLWxl
dmVsCkNNYWtlTGlzdHMudHh0IHRlc3RzIEVOQUJMRV9KV1QgYmVmb3JlIGRlZmluaW5nIFNVUFBf
SldULiBQbGVhc2UgcGFzcwp0aGUgdXBzdHJlYW0gb3B0aW9uIGluIGJvdGggYnJhbmNoZXMgYW5k
IGNoZWNrIHRoZSByZXN1bHRpbmcgYnVpbGQgd2l0aApKV1QgZW5hYmxlZC4KCkJlc3QgcmVnYXJk
cwpHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
YnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xp
c3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
