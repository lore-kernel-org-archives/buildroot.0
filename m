Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC76606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k0DX7eCt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=J0RjUClg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 289B3406DD;
	Sat, 26 Dec 2026 14:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dSmfNTercfI2; Sat, 26 Dec 2026 14:06:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2E6A440712
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293967;
	b=bMIy5gGfKo3h2hfBr3SeYk1DKdK5e4FfzNttnrBeX25aMoC5jekOriVdKCVFCDJRXHMJ
	 fm365enMMw69IqEy0nRFF5Mx2GRqpQzBRe15UPJeo9G0ZZ2nFKSfjcGIEkHPRyxD3sRzV
	 MRN0Jse9dw3nzMRwIz5KYwTZjacwptBDyrHft1nOjLDp1kqVhLNjB74nr9/UGY1mb4LHL
	 ZB33ti0yq65cMSB5hoKRpz82k2ea66JP3x3Wje+ec0xnB8AHO6gQVG5UJABPexRrpdxkb
	 K2C/CVnf+09z1VhTJB2TlOI0bNmzTIyULZPYxnj5l5w4xJj3R3jU0RIbMLNV244x+nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293967;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VIqkB2GWV1oyj0cyQHGL/RB7WhZuHZFyVqPFJ0LzOAE=;
	b=Zujh6PAl0XX2e3xMt1e4wRFGej+EjEtc2fRXgjFbKl6Tz2MzSqFKCN73H6A3PCIG7wak
	 wnKQgAnSaGMLg4VWEq1KpdlAQmDNgERqzS5+mKN39TUxqM4+UxAjfb1Gn4uLwkIcxR8tW
	 mhUbn7Vr9tcyDAO61IK6oVo4PgvTyzw0/rvgYO52fjmkzvSJfcf4jc5HF38JQ48Utf+/Q
	 Ty9qmsQ30CM830ZfFtAKx3U37A51ctLM6Qt7wbWt/+DYbLMTSr+qJQgm4jf+IyvPlFjiY
	 s7G2Kmm1QFu8zDfI32Q1MAsx0UVcGGWmvdBy64jgc87YtcuYpCSsutGtpDNDUezQzCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293967;
	bh=VIqkB2GWV1oyj0cyQHGL/RB7WhZuHZFyVqPFJ0LzOAE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k0DX7eCtGn3Yq8N6Kp7sQCZ7iFgrI5Bo+BebwCcPG4xCGBA5RpLjqh9BDP2BcPJWV
	 QoxKN9qCbI7nja+QQO6r0GofoDK8ogjI9Nf48MI+mmMuw1tG0GnD/c6dAcDygqtmcA
	 NLrtizfBH8ThJHlqFDFVx1SYE9xLAM/ihVoVllJGwDW2gej1QdMj4Pxn+HxACJ0jHg
	 iaGvvBMHP5I/FsHoiCLXh2PaN01H1fwGmgPC6tg9ZvPOJ35zx/mKk4nqmyBqM2Yc/W
	 X+2S4IEhYDZlafxldejPKbwZw6IZwUsnnn3B0f+2xFoxso6DOMYqMyjkiytSfu+/2a
	 9ZQtgxB0q42pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E6A440712;
	Sat, 26 Dec 2026 14:06:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD2E42A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B34B180E61
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1L5I8TuCd1O9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E2A1F80E1C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=J0RjUClg
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E2A1F80E1C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:04 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPLx7Wa1ct6mhSPMxIJSB; Sat, 26 Dec 2026 15:06:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293964; bh=C6IEV5lnMDL1hvx1MVpnNKKGHjEilFxaLZC9msAL/LU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=J0RjUClg0zhnqgA4h2rTGuCiN8teWLI7lGVlhH6yTssgEzrvkdZkDJys/qscmpSlm
 Wy67amsbTM04UB4Dsi8xNmhGF8wx2tWJ9FDj52Fc/S1l5Kuz5/Us0o+c04RzFgYZZO
 xLKiQGRI96RM5RwwttoH2HVGabux0zMxR5sHDDcULtvx62ABgDOJYsFPPnt0hg328f
 /x1UrBMlIVXv6Di3xJHBqkHTgxVIGS09Gm4hJicNew2ljZh2klqBbz4cWhA4NErHIO
 keZNt0Im7+w1PMapGgedTh8re7/5MH2rszfvL6VTzJna1v7tGtcg7NGadKb+yjL0bT
 Elswhc4qzg1gg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: j@j-ernberg.se
Cc: buildroot@buildroot.org, aleksandr.o.makarov@gmail.com,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261025213932.1697437-1-j@j-ernberg.se>
References: <20261025213932.1697437-1-j@j-ernberg.se>
Date: Sat, 26 Dec 2026 15:06:04 +0100
Message-ID: <179829396438.3112765.7633968721275721131@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKC0q3g9KKdIcka5EaPVz+DSnOHgpxsocCvL3IULVm0u6QYQq4BnoRZuyzOn8tq6U0AQPFllfosemxctETYw1Hbu6sNyGdSghblkUstkIiZC6aCkqITl
 zvm+CZbkteFJ0ak3ss5XKIzyJRPltg1v9GL7NDLcG8sOxF1RZjuy7slfP/6hSpOuBXBz1+xRiOoEMEJ2rtifetq7dm7R5pkUe0S3szVs1loUZRxF60Ofxk05
 bHkmlw1ETzfHALfhhuu3uFD3oF51hnshJpRfK8PrD0BcQRpAzmDwM6ZlTKFTA0sVAV0MRofc5lrcY7Br3NyZ0oT2BB7gZbUu9X26XgzORE+ILp6BJQJxpbMX
 4lEexitt
Subject: Re: [Buildroot] [PATCH] package/libest: Drop the package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

> +config BR2_PACKAGE_LIBEST

I tried an existing x86-64 configuration with libest enabled. On master
it still selects OpenSSL. With the removal, show-targets stops at the
legacy check. I found no remaining in-tree selector. On current master
the entry belongs under 2027.02. Is anyone still using libest against a
private EST server? Losing the public test servers alone would not
answer that.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
