Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8246F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XyPRSdv2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A15E4061B;
	Sun, 13 Dec 2026 14:52:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nBShvPpJ8ATR; Sun, 13 Dec 2026 14:52:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FABF405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173542;
	b=SOLQH8L8SWufPGIGKuwLF8YAFhaqQHlqMRBQ4UUGwaKXS/ZGl+jmcXoNXyewr1BPpiTF
	 8QbBCqD3BRsL8nxL6PiVw9etdosr0DNfg7HoR320M5By7DLDOQbdQ/mrbsCEouy3drGTc
	 Cd26mQnmrXU3V7anAZ4X2X4DgDCl4Zk8qkikIRD3aXeX4CJbgBfpBSz6S5fsVVp7UXJnu
	 tNV96F2bS9OVn85GBVc6pGaUKFpopLWrSGqmkzg8f8ticclMjIQ9RR2OjKv2/DaLeV/Ab
	 1mSW7I2VZe7k3FrIKP9TRTaiDYBPbPVkwXVABi0r8WASpb5KnlD8jaxQ98qAfyd2lCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Wn9FdjSTzFOH3693VlaxTdCPgo0RZYkuogDwrVV7mKk=;
	b=q5c4TBqT2PVFvpbHbpvmuYpO8Qltz0iWe1idXJ+hNrX7i+J8ouLleQwvQ8qm/cGdEHdZ
	 o09oLIlAtfunWzWl8VibDgJbR3z+jGuWEd05Rh21gu/q8BFDSOMmMKLJA0GF+cPHQwT9M
	 lYH7nCkrvgWbf2wDnHNUwPFenGNMwz1W0S/qvN9guyrJWzViwtQleELAChpsmXu0Z2UPm
	 fkzcUjOQRda+gMbn3tAERLjVY4Zuoxw26eKaQlSBadsDsdKddQM6Aci7PUv4BGjD5eIPM
	 rVlgzbNKhWCZhUdbCnv8KgRytCR8BXAi7Pk0Y9LNB+tnvMSacdnDGoXL16K6B3yX9iA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173542;
	bh=Wn9FdjSTzFOH3693VlaxTdCPgo0RZYkuogDwrVV7mKk=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XyPRSdv2mQvu7MK/ZTl7/iCW7OuZ5kXoMWRMPF+O4pWYpiosSIHmwJ+G+o0oG6UUa
	 VT8p9UlX4TTBS7uRW3duS46bqwbCC27Y9cBEXcmrLEiH8ZXz9iy00jdvTzNJvWpa+5
	 iVO3QpBouMembN5zwCB8yGRvrSie6YQi/u76/dkHMq/QB5BqA0Izb/LBt/+3lg+4ix
	 i7QHmxw0j89EcBKvt3659G1q/8DDCGf3GDu2KlCMt0RDTuTiNSGN+zOxLeyawHdxln
	 +R3dMo4IlOjO+gkw/opc6t/5z6CvHZtD2H8St2qTgkiALRX6yNr9x481OGUskdwHDY
	 mXrZD0bz3XWmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FABF405E2;
	Sun, 13 Dec 2026 14:52:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49A6B364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EE7880C8E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RwRIp4a6EId1 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C02A580D13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C02A580D13
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8C0A41A1A83
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6116C60887;
 Sun, 13 Dec 2026 14:52:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9A18411ED05E1; Sun, 13 Dec 2026 15:52:13 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-improve_top_makefile_snippet-v1-2-c0a049e63c79@bootlin.com>
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/5] package/doc-asciidoc.mk: preserve tabs in
 generated doc
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Alexis_Lothor=C3=A9_via_buildroot?= <buildroot@buildroot.org>
Reply-To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRvY3VtZW50YXRpb24gY29udGFpbnMgdmFyaW91cyBzYW1wbGVzIChNYWtlZmlsZXMsIENv
bmZpZy5pbiBmaWxlcywKc2NyaXB0cykgbmVlZGluZyBzcGVjaWZpY2FsbHkgdGFicyBmb3IgdGhl
IGluZGVudGF0aW9uLiBXaGVuIGdlbmVyYXRpbmcKdGhlIGRvY3VtZW50YXRpb24sIGFzY2lpZG9j
IHN5c3RlbWF0aWNhbGx5IGV4cGFuZHMgdGhvc2UgdGFicyB0byBzcGFjZXM7CmlmIGEgdXNlciB0
aGVuIGNvcGllcyB0aGUgc2FtcGxlcyBpbnRvIGhpcyBvd24gcHJvamVjdCwgaXQgd2lsbCB0aGVu
CmZhaWwgYW5kIG5lZWQgZml4ZXMgdG8gd29yay4KCk1ha2UgYXNjaWlkb2Mgc3RvcCBleHBhbmRp
bmcgdGFicyBzbyB0aGF0IHNhbXBsZXMgY2FuIGJlIGNvcGllZCBhbmQgdXNlZApkaXJlY3RseSB3
aXRob3V0IG5lZWRpbmcgZml4ZXMuIFRoZSBleHBhbnNpb24gaXMgZGlzYWJsZWQgd2l0aCBgLWEK
dGFic2l6ZT0wYAoKU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90aG9y
ZUBib290bGluLmNvbT4KLS0tCiBwYWNrYWdlL2RvYy1hc2NpaWRvYy5tayB8IDcgKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3BhY2thZ2UvZG9j
LWFzY2lpZG9jLm1rIGIvcGFja2FnZS9kb2MtYXNjaWlkb2MubWsKaW5kZXggZDZlY2QxZTMwZWUz
Li5hMTBjYWI1ZmVjZDQgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvZG9jLWFzY2lpZG9jLm1rCisrKyBi
L3BhY2thZ2UvZG9jLWFzY2lpZG9jLm1rCkBAIC0zNSw2ICszNSwxMCBAQCBHRU5ET0NfWFNMVFBS
T0NfSVNfQlJPS0VOID0gXAogIyBBcHBseSB0aGlzIGNvbmZpZ3VyYXRpb24gdG8gYWxsIGRvY3Vt
ZW50cwogQlJfQVNDSUlET0NfQ09ORiA9IGRvY3MvY29uZi9hc2NpaWRvYy5jb25mCiAKKyMgRGlz
YWJsZSB0YWIgZXhwYW5zaW9uOiB0YWJzIGFyZSBtYW5kYXRvcnkgaW4gc29tZSBsaXN0aW5ncyAo
ZS5nLiBNYWtlZmlsZXMpCisjIGFuZCBtdXN0IGJlIHByZXNlcnZlZCB2ZXJiYXRpbSBpbiB0aGUg
Z2VuZXJhdGVkIGRvY3VtZW50cy4KK0JSX0FTQ0lJRE9DX09QVFMgPSAtYSB0YWJzaXplPTAKKwog
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKICMgQVNDSUlET0NfSU5ORVIgLS0gZ2VuZXJhdGVzIHRo
ZSBtYWtlIHRhcmdldHMgbmVlZGVkIHRvIGJ1aWxkIGEgc3BlY2lmaWMgdHlwZSBvZgogIyAgICAg
ICAgICAgICAgICAgICBhc2NpaWRvYyBkb2N1bWVudGF0aW9uLgpAQCAtNjQsNiArNjgsOSBAQCBh
c2NpaWRvYy1jaGVjay1kZXBlbmRlbmNpZXMtJCg0KToKICQoMSktY2hlY2stZGVwZW5kZW5jaWVz
LSQoNCk6IGFzY2lpZG9jLWNoZWNrLWRlcGVuZGVuY2llcy0kKDQpCiAJJCQoUSkkJChmb3JlYWNo
IGhvb2ssJCQoJCgyKV9DSEVDS19ERVBFTkRFTkNJRVNfJCQoY2FsbCBVUFBFUkNBU0UsJCg0KSlf
SE9PS1MpLCQkKGNhbGwgJCQoaG9vaykpJCQoc2VwKSkKIAorIyBQYXNzIHRoZSBCdWlsZHJvb3Qt
d2lkZSBBc2NpaURvYyBvcHRpb25zIHRvIGFsbCBkb2N1bWVudHMKKyQoMilfJCgzKV9BU0NJSURP
Q19PUFRTICs9ICQkKEJSX0FTQ0lJRE9DX09QVFMpCisKICMgSW5jbHVkZSBCdWlsZHJvb3QncyBB
c2NpaURvYyBjb25maWd1cmF0aW9uIGZpcnN0OgogIyAgLSBnZW5lcmljIGNvbmZpZ3VyYXRpb24s
CiAjICAtIHRoZW4gb3V0cHV0LXNwZWNpZmljIGNvbmZpZ3VyYXRpb24KCi0tIAoyLjU2LjEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBt
YWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJv
b3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
