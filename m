Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFED606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G/3WfR6J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EutvYb9N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 170AD40CEE;
	Wed, 23 Dec 2026 23:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QGk-9S8gUnMz; Wed, 23 Dec 2026 23:00:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0183740CC6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066827;
	b=XmMdduwmnvOGRpiRPG+MB4+Ud0NCOtSoYzTV8sS0h2C3Eb278digCxqbk1UQiOo5Pkv4
	 oQdRS6EwTCIj8AV6MVm4StW9c5B9ZRKaIF7mL9gnT8QccqPL276mDDwevxyg+Cx8U0Jwb
	 FON2AfqzkUD1kxFeJNEVbW3h+qgv8PGgIwahOmu1shjf/z5grxfvyIhlI0tGrpus1A01A
	 crgow8DhK7ej7iSndXGvcoMr9LcPyN+OOM1E9k88Cjv9ej5ENwm1C/h+UA3yoFEy8P9GH
	 parC7xvRl0grCnLKRcCplhGGXbpze5/QJO9yMhl/fMNddIIJZj4T/WyUQY7fPLowNwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Qq2RcQCaL55CrVKA+kZ9mtoVrtLA8QdaU+rI2nlcr0I=;
	b=g1JHM1o6N5Z4Ru5p+WXromIggHjH4MrLLSgPc5oQjxT+OaHa7mpTI3iVI3NsJz7eT8iK
	 p3s2VBRFDab50ofVCk9pkGDsnIxzcyBjBL5Azo1vxHwQituEBkvVsGWWDn/5mkEL5uTq5
	 UXTTnZThOfm21aUMfSaKv8XSbyz+LgH/HqQlypY4su7Sz2Mlg9Z1skXm6R9V4h4PYXScH
	 qMalkLeOLbVg/uxO7N+LqxgfpDoYUr6EM5L90L5D3UaNwNn283ZDjK3qjYTMkrF8nd0c8
	 LPOW7+B+zvQIOAfimDpxpPj49MxekxnaDNhamQv6o6I5Lz2csW/sRvncM7tQEl270Kw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066827;
	bh=Qq2RcQCaL55CrVKA+kZ9mtoVrtLA8QdaU+rI2nlcr0I=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G/3WfR6JX5jL4Za+6Hohy0ifA8StBr8RKYeVx3JZ6/1Sslmej/K90HKQCNi81wyvC
	 pW2Rve+0uFjtPROSdX8kbsmogYeFarmXVPINCBqkk8TrHL/zxvfpU9mFddPncoIrTF
	 l/4Hk6vMryJWZv34hWUwMyNsMoVxzYcmCpOiu7UpLKHAPOBpvFI5FEcPuea1+8ErGD
	 3CancIjoUN1zlDqj6d611Twf0TeIZnja71SHF/zpR+WksuepK7RjPkRlz1rNOG9HD7
	 kIvzAzLc0ZT1AXkoQA6ENY2jfkXHx/JZ7aAmtgbu9ZUU4ibNBJafUSPOUnq7w66zjt
	 6TyG8Aizi2WlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0183740CC6;
	Wed, 23 Dec 2026 23:00:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 83BC96C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 75F54606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kw-MLZmGOSn1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8DB63606FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EutvYb9N
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8DB63606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJhxSiXWFSE1gVJjxPx6g; Thu, 24 Dec 2026 00:00:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066819; bh=CG2zDemipSGynDrwwj0iD8XUNkCDYtY07X0HE+x2qNY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EutvYb9NBnuPIo3bKb5cf5VF4I791Zqg4vN+T6eiX/3VTzkYkLBF7pt3QI/4jqW3p
 XIsQQJq6U4XpvOEGmFXx18IswWFF8WmROrUisX8Z6r0kScgWYME7W61XcAHwJvL8Go
 7wpKJUFCcTN7qIgsqBdECOjtJfQlH8rBCOsrDYvHjqNK7gEBNRvtjXzgXpFDrEH0bU
 oNq4eg2sB568rNEWsHNJvV1mP9AeXxMQG1s9T3tvyS99Ah3BoRU3v7kUv4+qknXMO3
 m7xzLi9yL3ecBq8uMIzgMrf8qU6fXxQb3OM6TEZdiUSAtkv6G9NqhrkEUMaYFQqm6L
 9qewR8AhV53vw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Michel Alex <Alex.Michel@wiedemann-group.com>
Cc: buildroot@buildroot.org
In-Reply-To: <AS1P250MB06083B276F1C7F6BD6257698A938A@AS1P250MB0608.EURP250.PROD.OUTLOOK.COM>
References: <AS1P250MB06083B276F1C7F6BD6257698A938A@AS1P250MB0608.EURP250.PROD.OUTLOOK.COM>
Message-ID: <179806681913.1224430.14882219672595515543@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfC1O1UEzKhnBPimtpnqe3y2gSX3ksyR/VDdOe/Ek5JX8Qyb6SbqagNMYS6TIoiJcVGZlcF3ICnBvd60bUJbc29ZQbxzIEcz5oRIEaOz3HMvyOxTYiAOV
 r4VzHWf+i7KaORcHgbO+W4m2IuHMWq11/pyKJz2gKV6TpkRzbbwggxctGbj66npg7QVmANnYNZbCwmpkhvphBaoemA5AdPhRiJWBZ/+5Vdk+96Tl+uzlgdGv
 RezaLacF56yaf1JIK1mg1wdbKrLz9nM/1j8UuRmiGQ55jI8Bn4lExWEjtr+soYbA
Subject: Re: [Buildroot] [PATCH v2] package/libzenoh-c: install zenohc.pc
 pkg config file to staging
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxleCwKCj4gK+KAguKAguKAguKAguKAguKAguKAguKAguKAguKAguKAgi1lICdzI0BDTUFL
RV9JTlNUQUxMX1BSRUZJWEAjL3VzciMnIFwKPiAr4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC
4oCC4oCCLWUgJ3MjQFBST0pFQ1RfTkFNRUAjemVub2hjIycgXAoKVGhlIHBvc3RlZCByZWNpcGUg
dXNlcyBVKzIwMDIgc3BhY2VzLiBXaGVuIEkgZXh0cmFjdGVkIHRoZSBjb21tYW5kIGFuZApyYW4g
aXQgYWdhaW5zdCB0aGUgdXBzdHJlYW0gMS4yLjEgdGVtcGxhdGUsIHRoZSBzaGVsbCB0cmVhdGVk
IHRob3NlCmNoYXJhY3RlcnMgYXMgcGFydCBvZiB0aGUgY29tbWFuZCBuYW1lIGFuZCByZXR1cm5l
ZCAxMjcuIEFmdGVyCm5vcm1hbGl6aW5nIHRoZSB3aGl0ZXNwYWNlLCBwa2djb25mIC0tbW9kdmVy
c2lvbiB6ZW5vaGMgcmV0dXJuZWQgMS4yLjEuClBsZWFzZSByZXNlbmQgdXNpbmcgdGFicyBhbmQg
b3JkaW5hcnkgc3BhY2VzLCBjcmVhdGUgdGhlIHBrZ2NvbmZpZwpkaXJlY3RvcnkgYmVmb3JlIHJl
ZGlyZWN0aW5nIHRoZSBvdXRwdXQgYW5kIHJlYmFzZSBvbiB0aGUgY3VycmVudApzdGFnaW5nIGNv
bW1hbmRzLgoKQmVzdCByZWdhcmRzCkdpdWxpbwpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWls
ZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1
aWxkcm9vdAo=
