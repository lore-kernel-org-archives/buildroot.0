Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A76C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sQjMUSKJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ga+1hYC5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0057660BBF;
	Thu, 24 Dec 2026 00:04:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDGG7zdTwlMa; Thu, 24 Dec 2026 00:04:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D12060BA7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070639;
	b=ZC3L4UJkq+ZokmbeGZh0aq/GW0Mwoi6QlFwgHPhapWPmgYTkEjPsHynQJiky0QssuLkW
	 58rYlobxbnp3LqG8AyGbYV7J/+iczbfpmF6ZtCjn5Zfz3j1Kanksu4n8FUkDm5s41Q+Hx
	 wbsmkK6V0WzFiPXExB0WdAB4skP/xQAKlyYhcm4uFOGafwNzzl38a6pjxz6L4pyaXTd/W
	 OzkH1/hu66+E/cFWs/LOLzLJyhhJsx0aMXF0y9gebA5k6zIobeV6cEihfHlawo5CzFGeO
	 GG4e0bBWQBm+ncTFkoFOTLopbKpiFgDd02EnF67gMecRGdfN8xthv2h3V8BA3BoJXFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ddJtrmFiGJWq9eV+DUVDPJ88loK59PbyvErzt0rEjGU=;
	b=QxL9r4moDmGVVxc+WtsUJDV2kWHq4FC8Tv5zm0rWx0Yhql7cOSBML/bADYygcZY8rAd/
	 ha7md3SnZIVtM4qIviJSTXuanxIwPkXl61EiFNcY4kNysWLN/QREqO9z6ICZdRxxu2sJU
	 KqB4R/p9Z7Imv1ICcLcWehJuDAhW9HfxvkfS3v2anDpJTmqapEKmW6T/0L+VYIrbsakHN
	 Qs8LeUINu1hQqt1zP9A9mO5kF2tArQCtQXERrK1LRwihui39TMp6BEAnOe75dXGvxfwAg
	 QKvu73M5bJs1oE4cF6lh1HcJEmd3wcTYdDMUj7eEzzUkYlQRxi7/L50ZYggsqrWynqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070639;
	bh=ddJtrmFiGJWq9eV+DUVDPJ88loK59PbyvErzt0rEjGU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sQjMUSKJjMKJhEwQALkyJvvpMJ3gV8Ga0yzRrur/cfi3TONxMXFquszp70dG09H0k
	 NSjt5dlkzC7UgTZ7320uJwrv9/f764dtL4a0o7A8aVIeOdv2ILHOFNpQpEtmQCT87L
	 PFQEhX/5tFGjAE5h/sen015Me//ssTym82FaQGD81k66DMu9BSrteIXf1vlciyXvdD
	 JRZQVKndC0Wnc5RyWrtlHxpDdo9f3v22rymwy5BP13oCLkjbnTR6fx3I7qBC64IcLM
	 B3j7A7IkLW8b2I+IDUwjstqc5NtRlrT0SiW6LzNqDirVlo4HZkEE/JGWA8D5EevmMb
	 Iy95kTfLOwVAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D12060BA7;
	Thu, 24 Dec 2026 00:03:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8ADFF1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88CCF400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vOo0d0-t8W8t for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 139CF4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ga+1hYC5
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 139CF4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:51 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJBxT939FSE1gWJBxQ8ZS; Thu, 24 Dec 2026 01:03:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070629; bh=eS9RIk0FndxHjJ0hroqF+I6ZubusN93TDg1h51OFJog=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Ga+1hYC5yiDmrb+hWgjRqgiXRerKwth+RPcmfkkYfB04625HrLLCw4vJBmbpdNWrE
 +T+5NplxTjHhaSbTHZ5nE0iyMthzMJGdKPmS3K6IjR6Qtqjs+chMjOSGP9YBCCvS4N
 HNi3BCa9sY/sGXxjLKlN4PoEq8hX+t/zV6tX7B/dXlba63554yAFjxJvQr29xOm2Lh
 FWOZFRbZcO2fr/9uOw7pMuMG1M4o5/wgf4PrXzs2YRdszIJYji3L8kasDCdxn3ZlCV
 IgGpJVT68HmVdKYVRvdSkIcgCobORfEBJ4OX24JBQMPZRRzDYpUFtbn4M8TTFs2URA
 j2xRdgkDkXQTg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexis =?utf-8?q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251016-openscap-v3-4-d7b28e958f5f@bootlin.com>
References: <20251016-openscap-v3-0-d7b28e958f5f@bootlin.com>
 <20251016-openscap-v3-4-d7b28e958f5f@bootlin.com>
Message-ID: <179807062982.901642.5980314970044347638@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:03:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO8jl2TfI8SeAyYrqD7TIYnYOFmWzPViKOxYlz1jZjCvPDZoji+K6TfvG9XVTPEPRX9SfyySxTMSaebTYRb+MJj2pGqvRoWEXvFQ1fvjryGShHdInom+
 f8TTlrgiIc7S0yjOPX7pHQOnqznOIVh1AznSqAHa5ziowEEViIMircJFiQQUuQh+Iba6OKLzcIZaPXg8B+M1qd8gx57mJbCrwyNxtaBu7/n1N91mLh82Eckm
 NuPtGUOaLKbuT1ltAqgro5Mn5uZXVvTBKj42AohZse8=
Subject: Re: [Buildroot] [PATCH v3 4/5] package/compliance-as-code: new
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexis,

> +	select BR2_PACKAGE_OPENSCAP

I rebased the DEVELOPERS entry and ran olddefconfig with x86-64 uClibc
and BR2_PTHREADS_NONE=y. Kconfig warned about unmet direct dependencies
for OpenSCAP. Please follow the current OpenSCAP constraints, including
NPTL, GCC >= 7 and atomics, and update the comment accordingly. The
libgpg-error architecture check no longer matches OpenSCAP.

> +COMPLIANCE_AS_CODE_VERSION = 0.1.77

I ran TestComplianceAsCode from 5/5 on master. Generating
debian12/product.yml failed because ssg/requirement_specs.py imports
pkg_resources, which is absent with host setuptools 84.2.1. I applied
the following upstream change to the extracted 0.1.77 tree and reran the
test successfully. Could you backport it or use a release that includes
it?

https://github.com/ComplianceAsCode/content/commit/12f2503c51484005f29dad75c80395352ac8b668

> +COMPLIANCE_AS_CODE_MAKE_OPTS = -d

This option belongs to build_product. With the CMake package
infrastructure it reaches GNU make, where -d enables debug output. The
generate-ssg-$(p)-ds.xml targets already select the datastreams for
named products. Please drop -d and check what gets built when the
product list is empty, which is the default.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
