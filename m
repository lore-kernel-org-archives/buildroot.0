Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E38606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OYzALpeE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NG21f3Ig
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36C3F8111D;
	Wed, 23 Dec 2026 23:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X_50PljTtVeE; Wed, 23 Dec 2026 23:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5277F810FD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066824;
	b=KKGc4uF90zLgsQxZ9lzJZlO2U5sxIOaonO7MezlL0rfQv2Xp/yOUYa6MHletBgs2XB8r
	 E7bsXjgD5uQBuunDtuCZouN0/BU/61hMZdzono12IzxrPqB9Vd8S1d/I0+URkf3t71PXK
	 R4ub/J3fFYDvbMHMsmpm74O7HU2y+4n/9lW7nWeJ/+UqWn2+hG37n5OViCK71aZtJGeXz
	 pnMzZD/Nymagdc6jMjhAkT52I4i7G+1zTnXpA/G3F7WXb17946jtEDxa7dO7AG+Gb4w89
	 p0Ewf9yNrdWQrdknzVqIVlRNn7+NefojXmlgnr8sD4UYYwKfNHBtNBSCQQwPy8arXUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mjq9WPj8w8+/rduRgwvLNv4khxVEIiO3q5XwToVU1eQ=;
	b=WJzNcWC0EXVAKpViObH0FgKki5e9JY1PtdgLquh+28XRPCCRz92B947tHekRdbeZ0KaW
	 T/9k22QQp83YhV82KU2dD6e+xibglYsam5/P7J9xyJGVXtmucV6ktmhW/YhfD79kqsOdJ
	 s+c5lhJnUjBwPFtxi5ySEExtOjrHwcYY//SYBBt3Vohvvpe5dMWaJXIfeNez/A9KpLpjF
	 mjsq82XomaPtQbGItze95c9KuNsSguhcjRpswRGJ5aUeOy0BQwFwmMsjBfbwRRTSO2G8O
	 IJXrLK6vnFsStMkMBSLLn3fW72hF5t+6nMDBTgbQcjw37GWlAcqUxQrs8/Pm3ABprDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NG21f3Ig;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066824;
	bh=mjq9WPj8w8+/rduRgwvLNv4khxVEIiO3q5XwToVU1eQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OYzALpeEsRK+4tqpmvflXxQiJzCl/pvjHLe3IGyUgpZPGzuFFOYdHkp55wlKYHhuB
	 aoabYm5VQbJwX7QWxdwOQ2NGnNZuw/K0eyNmRsicvsa6Nx2Q5ZjZkKdZ0bbovRUOcQ
	 oAEDedbCWRRzrpkM9QtVW/2k6tHj3LdJlT5Mk7mK7gAz+N/H72zJFJ3DjW0zQ/Jjs/
	 7apvk2/FuulrNJ+MD8gOYBf2l+p35x70fYKX1EjM+lZRzzaNAZV7Ds0r405pEHuHah
	 QflK0GT/Sh77vtzriSzpdQcKCVh6fAwuA1ai3ewmwhCds3dC2r7xXme2ZDkQ1YF6+G
	 7bExkIDd3HaMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5277F810FD;
	Wed, 23 Dec 2026 23:00:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7175E2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 625798110E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8D3r2RhyFqo0 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 77C13810ED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NG21f3Ig
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77C13810ED
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJhxSiXWFSE1gVJixPx6G; Thu, 24 Dec 2026 00:00:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066818; bh=ElsDBZCzb8h8XwP6/eLTVKuSjQ3+gk3B6pGqa0xlNW4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NG21f3IgJWzaXifFagtpRAc4i2bo642w8B9hVUe33eJGMBWzj/jYk63hS0Rx51iPo
 hXS5DHPQJTUy1M72DfgyPxjv9RQ8+gQAA0mP9sTz8Z5gg2io3DPFTnvdVLoTNkRt+D
 bIf6xBotOfw/f76rybE+SGVoPnRPRIW3ZVv7/jBTEbGTokdaDqO+vw7VLPQ7fM08Ae
 /M6EA4UAl8Ot5qdStPd2YZkc1g38RIGeixNyVUCg7D+Mt3QLlDB52nOZ56cPqfGPXb
 Uv8lfiYBK+lCbcNqYWnb3bOTJv5MI9JQbjFO4uKPbVIgC/Q5F5/d+IfOJ5MBxQexPG
 f9647r1P3K1HA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bartosz Bilas <b.bilas@grinn-global.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250728130118.18606-4-b.bilas@grinn-global.com>
References: <20250728130118.18606-1-b.bilas@grinn-global.com>
 <20250728130118.18606-4-b.bilas@grinn-global.com>
Message-ID: <179806681836.1224430.5351424361407978665@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHuoxwaezLALEW+E/3fjFUyhRvEhzP4k6gmnjGz6U9JM7lkleyAyM7g0ktoke7NrB1AhKU9xbMiiD6MIOsvbyse/2rzRb3VjKMLhJOK1QCjlWBNVllko
 uvU+jjg+2Fz1eOr0Vasm066tAWw3q+Ihw6L2kg2+jC0VrwAtp+nDsXTNC0LoiHdgfIj7lEi3+KuskIB4JSJrgd7AlCXuojgqu/LgnJ0Rw9DE4I6dhhOla1cF
 cOieDqNpg6gBqHS70y7wulrgNoV10dUVw80RJlF5vs4=
Subject: Re: [Buildroot] [PATCH 4/6] package/python-importlib-metadata: new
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bartosz,

> +	select BR2_PACKAGE_PYTHON_ZIPP # runtime

I built importlib-metadata 8.7.0. There is no definition of
BR2_PACKAGE_PYTHON_ZIPP on master and the upstream metadata requires
zipp >= 3.20. I used host Python 3.15 with the target site-packages
directory and a test ZIP containing a dist-info entry.
FastPath.children() returned an empty list and calling zip_children()
directly raised ModuleNotFoundError for zipp. If you still need this
backport, please add its missing dependency first. Otherwise, can we
drop it as discussed on 5/6?

> +	select BR2_PACKAGE_PYTHON_TYPING_EXTENSIONS # runtime

This dependency is conditional on Python < 3.8 upstream. Please also fix
the help text indentation reported by utils/check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
