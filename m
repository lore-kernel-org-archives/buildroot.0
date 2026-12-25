Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABA7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lcUgQRos;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=E+lzIJwr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE75080E5F;
	Fri, 25 Dec 2026 11:29:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WQkthXJPQxqt; Fri, 25 Dec 2026 11:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D988C80DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798198178;
	b=MFEhdRdhLcLmQq7TUzugAZVgEgDjEa8mRDy599Iy+XhTvHr4Z5Ttn9iSPZNA5vJDGRcv
	 mY2WO2M/gHTCHf0s5WfynAodzFCa7vK2kcX6h8aFCPgPt/5cqXKhEuj3f0QGbHNP90dpR
	 cqciWVn/k8v8pnVKqXo4sQbi1RPOO6grATSf31LJZnkB0YC40cx8Daa475b97pWsfq95g
	 8Gn+koiadOEn0heh1RHSlc4wwNpQ+/T+wwOQUZZM0LGXbUe+68zxU8lQbflDI3+00nbxg
	 ZoXhjYgr/0No8DIUi7EUMjZTZqW2d8EI3ZxFtW0a4QmWDbvJYRwIQy6OpvREVjR0usg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798198178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:MIME-Version:Date:
	 Message-ID:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7H/SKKI0x0PUmXwJUBmZzBjSNJx+l/sHMyi9hyvpceQ=;
	b=IFPCExLTLOPNbIdR5O2nXKp6H3d0BqytZkh9uk5yRp6lHVfKE5b5LHKmaMcjfLgCfSUg
	 0nAJx4NcL2CbOvK83IKoqUgi+yt0cv7PaEWORtWiogHmeJonA8KPMhvFftxxBpgMzXJ7B
	 Uz03R//+RFSHEgEY4cqvRvp3U0H6m+p9Y9BXy+uTL7gUdUrLXka7zuMerF4I04qDS1vnq
	 y5Uao+vj+pf+1j2gFVIwviyK6eEjTXtpzwi0oSzn+qgeF9ibfVJLBixZ+8VgBnoh1Qcak
	 02y43O0WQJvCjPk/Kva8kXebITfVVWIlSPb7JFF2uzthmpNGFBJopPBXVY2VaN+pEZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798198177;
	bh=7H/SKKI0x0PUmXwJUBmZzBjSNJx+l/sHMyi9hyvpceQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lcUgQRos4i2o2aPkTtqGK74if0++UCI33hgJYF0OCzB/v1IjZ+1kpR5P30j1KbBsA
	 5OZGlqYNoyYq9MsaAk7lbVh2qnQNqXYFvfcihU+qG63C8TKRn3HvaaSbS73yDPjsni
	 82dJdbnytRuUDYKA59pd+W9EUCOUUO5+pzQRdD+VOJVskchAa3u8TIN7qTsG5iGzfm
	 v+e3r0hyYb0SOdN4ZhlIr282CHOK2lLn2WsWz75P8BrmdO9AU9JMdUNumuOLzwB79Z
	 wc/Z7fq4sFrmr6UDuYza2vYANpET0BqOZ9DS2TGY31tVJXFj82goMg3+/Fh9TSzYRJ
	 KULawu8maMwzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D988C80DF9;
	Fri, 25 Dec 2026 11:29:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 87BEC266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:29:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7925240680
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWOZgsjZ-yLo for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:29:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9343240689
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=E+lzIJwr
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9343240689
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:29:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h3UJxpbrLLOpzh3UJxqJma; Fri, 25 Dec 2026 12:29:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798198171; bh=Fo2ZQOs/CGNQQ56hBHFJGkQ0ycblnczbMbO+Axk374Q=;
 h=From:To:Subject:MIME-Version:Date:Content-Type;
 b=E+lzIJwrjsuCCyFNBQYnh1KuBJUke62n920bGbF+ZV8ZHJ2cE4nIKOdnYLUQp37VF
 fVUUpwzPn3yURCLnPYf2cnrjPAsPVBM42BI3nDbpmbsdJOyZrATqQy4whgiHN5DDcU
 nNwtDkxGqLk3iRLGTkEuKnlL5vKHd1fOHozp/bMPYeAD/xCBm91XcrZHjAX878V/FS
 IK3leoTDh9Kg/pdLGXekBwdr8rZJ0wkLRqCh4Eo2/sOMfQtk2q0Pca8PPrrXZkDGri
 n7CEr+uyquYyEVPfiSKf11z5JafYQY7u9CjZwIFxq4tPbrMGtQ8IwRXH0qLCguH0Yb
 IXVmdFbX35DfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <ayzkw86Kt705JiD5@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <ayzkw86Kt705JiD5@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 12:29:31 +0100
Message-ID: <179819817119.2768126.12434566584833883368@benettiengineering.com>
X-CMAE-Envelope: MS4xfL1SybOqedj5pxOL2mL8AbPEyWOnLkwuRna1lCFpZCuDDhHRFAUjmpBgYF0gvcmwytEUgScW4qZdkD7andtFYwJFe9OE8IFp/KIFc6louLMCPTCScGXX
 oS8a4RioMa3/AaksX1v6v6GJxGQTHMh9ERhBupfoFu4ItW0OHZedE/AiKhaw/XdV+krIfbwa/AUcM9Yr6Qj9V4tVNJVeqZaB9ypDpKACdlxdqSm4MKJCeqfI
 vehde3H03DPQz4Mpacs+23Fq1xCZCMEHUKFRBFwZMdtCpfT1C0uC7vtq8nfBvBXL
Subject: Re: [Buildroot] [PATCH 01/10] package/s6-linux-utils: fix multicall
 build with uClibc-ng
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

Hi Thomas,

> I guess a better long term fix would be to contribute to uClibc-ng
> those missing defines.

I've sent a patch to the uClibc-ng list to add MS_NOSYMFOLLOW and
MS_LAZYTIME to <sys/mount.h> [1].

> This raises an interesting issue. How do we deal with those projects
> that reject AI contributions. Does it mean we will have to keep this
> fix forever in Buildroot?

For this one we can fix it in libc. I applied just the header change
to a copy of the Bootlin x86-64 uClibc toolchain's sys/mount.h. With
that header, the unpatched s6-linux-utils 2.6.2.1 multicall binary
compiled and linked. Without it, both flags were undeclared.

We still need the Buildroot patch for older external toolchains until
they provide those definitions too.

[1] [PATCH] mount.h: add MS_NOSYMFOLLOW and MS_LAZYTIME
    Message-ID: <20261225101957.828102-1-giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
