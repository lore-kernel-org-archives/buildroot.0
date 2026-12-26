Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11529606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hJyWnhhB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bZ0KUP8E
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6F1C608A8;
	Sat, 26 Dec 2026 20:07:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPKzBvINfNLr; Sat, 26 Dec 2026 20:07:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BB22F606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315658;
	b=HPKaPSxc8DhK6Qm3MrqvbyZrAPhEUHCB8iy7twEWHwP+QtCutBL1T2WL/+dhEmdOw98N
	 JMKG3qM5FcHnNRQ9lJ1XMRZLjeSifcvDpbe935lPOyF41qHb30mzOLdUbvBAWvlxCl4i6
	 EH5hB6oJvtmjqeLyOXBdLrpzrNwC3HHJYHcbraW6DnDqKDEU474VVsQWQrR3dZTPoZ2UX
	 SUUNoAwoQRaqt8hm0n56cy4SnjFSHzwkoNY97+AxwLh7/VduyHA6kBbeSMIoBpZ7yGRMG
	 UCE8c/dH70Czl6gczYbjd3k4Xt9Ol8K06mR5dMWWGYlOkThgchmVrNid4/T2GR6ukhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=I1tQ7UTFS6t1uFpTYQZYQMcvtcHazO0o+em19Hg+36k=;
	b=EMdNAtYjNwGVVkbVwY11xgXs1OjhToeODeCHKhS4/MV0laR18IiqqWj2NfzxYco9rJH5
	 DAEKnQbkTYSPsKyOMFZm2EsfLNRVZ2rgCKW39Bx+H2KJ/XfZKMo4NbbBobwN8UKrVEteQ
	 SrJ7vAMM28TzciW9Usl3y6zVJa7xoUwjLsDd2fJ7dh0HFFNqQNwLsUmt2IS51hQ0G1Ero
	 WAxZmK/VuE3SkDOFvpaYjS5L1Yz9YhNrDXsM3zuNJVZ9pFXIvAN2RK2OmLMqf8ie3HhUn
	 e1GtgRiTsjuKmg3kN547Rj5QbPPX5VzRjCrcWubJbBsZzvsiIi54R9MBrJbFiJxWZmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315658;
	bh=I1tQ7UTFS6t1uFpTYQZYQMcvtcHazO0o+em19Hg+36k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hJyWnhhBmraDIqJ2ZdkJg3RNI/HSU5dkpUD60HkvM/xLdlGmvSmdRaoz6RqVaNwaI
	 JwJoOfQq0z2uW7LDMwzoFCIjnNhropImoHtC0j2sSMV6f/i1MUy5qCbz1c7eB7NuCg
	 AsOPdq8FpV6XeaO2Qd5+ISnDXVHDE07LSqaWgaFZYrizJ+vhLaTTzPgz7e47wUBNlp
	 r/VvsgSgZ80nV0bx6AZ+tXX/3TP7axSxIPB34BeXKmEp7LvHbQuMeirtUeg/byoJWM
	 2Qnc+kxcfVt2kHoTmzSlp1CPdZ9ao0X8H+HigfHMe6IjjDGHs4XS2i4FQEXV00jEtg
	 JgCEPErCHdDZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB22F606A3;
	Sat, 26 Dec 2026 20:07:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 838ACD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 757C9405BF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WFtmEwTEZwwt for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 67A074059C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bZ0KUP8E
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 67A074059C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY38xHzV1bYILhY3Axi1C4; Sat, 26 Dec 2026 21:07:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315652; bh=Nw1RbhP2CIzrH8bMry61MvlFxGdkU4j9a06rDNVd1MU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bZ0KUP8E1yy+Yk78MJhBIdRM8VhTfbbycll+4tmN/mA3nh17twA3oOXJaIRDi50ii
 Voai7KwPq5FIoaAehHirETcnQA5Vn75FaImzyt7Ark/GzZlkB40ymy4gqZw6tDDVJB
 JreuD/5RjcBtmqskaN8lvJrIndUvTi0sSV4SFCk26U2y6oCOXEJ5OTEerMeRted7ok
 vY3hkzONm6gu0rHiBTt5vpP1Aer5f7+KX6R+9U9aQR4SNIGk/UCirqWGc38zotEAN5
 3iolNTIseVRCOblOPYG1AaNTJHjlU8ViNG/6Zjl33/mMLwyIGXbh5lqrfaXHJHOPh7
 iHGpsBnkmvEdA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261127112507.2594905-2-adam.duskett@amarulasolutions.com>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-2-adam.duskett@amarulasolutions.com>
Message-ID: <179831565217.1338684.3179794523640608567@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGJzXCUlEJ4Fi/ZOHuBwOP+plWHPK5aOp3VqNGqzzZLRaq2htp/VhMuAHXbdyj4IPEfVNmIuHHy35ybp2HWTqjekSf16fB1jyNS/hkR9C/VXEMyJviNz
 SimgXaXvsaSFlBwCldgq+3RushUmBduiYCmfAQSvWsYjT/pXRoyi1o9H8xWa//48qi8RS7N8ZNMqw8+gZuqaeBJPkyz7OVild9W8BbLM3gFWjaSbS87Lr+wT
 QfaMVES56r5NxUuFFqmK22vnesnnMS76MH7GpG61gtm30c+OXDAyYXNjyJqkpwHp
Subject: Re: [Buildroot] [PATCH v2 2/6] package/flutter-{engine,
 sdk-bin}: bump to version 3.50.1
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

SGkgQWRhbSwKCj4gLQktLWRpc2FibGUtYW5hbHl0aWNzIFwKCkkgcmVwcm9kdWNlZCB0aGUgZmFp
bHVyZSB3aXRoIHRoZSAzLjUwLjEgU0RLIG9uIGEgb25lLWxpbmUgRGFydCBwcm9ncmFtLgpkYXJ0
YW90cnVudGltZSBleGl0cyAyNTUgd2l0aCDigJxVbnJlY29nbml6ZWQgZmxhZ3M6IGRpc2FibGVf
YW5hbHl0aWNz4oCdLgpSZW1vdmluZyBvbmx5IHRoaXMgYXJndW1lbnQgcHJvZHVjZWQgYSA2LDMy
OCw3NjAtYnl0ZSBrZXJuZWwgZmlsZSB3aXRoCi0tYW90IC0tdGZhLiBJIGhhdmVu4oCZdCByZWJ1
aWx0IHRoZSBlbmdpbmUuCgpCZXN0IHJlZ2FyZHMKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
