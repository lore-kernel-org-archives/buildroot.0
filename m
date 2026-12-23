Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C392606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qnzWy9D6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DVlbZiPs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECE8760687;
	Wed, 23 Dec 2026 10:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FTsfA0b_pHwo; Wed, 23 Dec 2026 10:42:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1539B60AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798022578;
	b=KBeqH7RPSL0ycMLJXXaUPm34wMlKNumVoh7q6O7Sx5bk/X74pQgV2NAhULsd7X/+05fN
	 Km+NpVpkfpprWeN8D8RwEXVJermvqzKcjWTqgJJpvEWL4Ncs8fMI8fL1UPsv9zvocUp47
	 1sbGe+iSn86aUxk9fhWeBIIJrpNrhENj+NFEIlEiOGurY5TsVHt5xrZSDFUQeWVyiQBF2
	 ih0srzRr17zfArh2IeWB2A+cb0aEOyQmTec6KFTnn7RleK/ZlO1SHMHMiJ3Wzd3qEyHcF
	 afEDJfR/uayw4oUaDun+kN15f+nArAFtxru0ikxO8Ogr+0xOuau0isMSQah2CNXyajg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798022578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qTnSj+28yCsqu/HJ02GUe5tcQHa4Oqayb2+VW4+Ch4M=;
	b=hlo6SuRDZs3gwLQ1xC9xayBG6MGSH9PPIB4dSypaXENe7/nFEk+8GAIcHA4wONHpvDVb
	 T3fByxMrrpYthyOMpp+s/w9DL0rVPCgYEwu1zuuDsw54bKWUx0iAfontTjjrh3CupWX21
	 41pPO5kZ8Q4ZzAS8itlaFefI07QAEhRk3SDeH/Y2Vp4lZqz12cUuZT6d08C1uMuP7noxs
	 WficZSHgPdG7QbPcgp2jbjFqGp3IjyFlOnD8133GU+ZHXK34IJwK6Cmt4l3W7Oz5WIll0
	 ER3dfXlKiTC5xUGojh40Y+4qIbplS4iUn7XiHn1OuuB/eZlBi6PE4dleehcIzm72uVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DVlbZiPs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798022578;
	bh=qTnSj+28yCsqu/HJ02GUe5tcQHa4Oqayb2+VW4+Ch4M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qnzWy9D6xBtteQ1sW2lwiMalgTzDj64vfpBYsWIbS6VbvoD/vzADZpjuvTaIkV2dX
	 lfs+vkk/zlnJqvvwkRl+ds4NpVG425yyLIrk6YhLzpHzKLADPpw8Pc153njZwAvFZA
	 J5yeAdrZUwlDQC8Vhn5/hBvgU5NnxatXTfzpnbtimIDvaM2yY6MAslHynNp6keUKAW
	 V/Y5uciQAzONLhVpPhkDaCHT1knw2FBUL1SM5N8xOu0mAEEAVdF6m36HoKwDhKPjDP
	 OHSvlFPvY5HP6YD5nq2zhzkO1da4z8Z8e5y2PeTQl0vGwC9DBO4pmJxAthNzEVaNqd
	 PrcARyLIzx7CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1539B60AAA;
	Wed, 23 Dec 2026 10:42:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BEA6D22D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:42:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A405760AAA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9BG8yC1Tdj_z for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:42:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65E7B60687
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=DVlbZiPs
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65E7B60687
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:42:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gJo2x5tbq6VShgJo2xi7W9; Wed, 23 Dec 2026 11:42:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798022570; bh=1d0MU+WQ1ZSTvz/+wbQe37/NQpijEijCv6WFvpacQ8Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=DVlbZiPsfsSfm0m6bfy22QswU+nBUJsOIVKoxwFW1w+HXJOU1pEQIF1bxYPJDxK97
 lcbTGZnIiIwGAJe81TNYI5N0VjPvDkcmeKoN593PoF8iFi3d3HseonHaqsn1gIri1S
 sxgZil7oBdAKiN0KLCw1TbzZzdkVCKQ6UvVaAlXeG6knAh12dEA91F1kYjAXMLl56j
 zKfnbmIp6KKnlZ0Swn5365dTy5SWNLb5gL/n2Wp/STy1rfCAUFZlbbtum0M65qNfi0
 VI6uMalui6qM3JXa5iptzhSqtUKJt/McuzJT8E2VIFfjc/HXRO4bJjECCrNTu4Ct4G
 u2zqNjezcxKJg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: buildroot@buildroot.org,
	thomas.petazzoni@bootlin.com
Date: Wed, 23 Dec 2026 11:42:50 +0100
Message-ID: <179802256965.537030.6908398119581504600@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109095712.2253246-1-shirokovalexs@gmail.com>
References: <aq6zA108SfaEFytJ@windsurf>
 <20261109095712.2253246-1-shirokovalexs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPNQaMxRieNAfEQBY2Fk8kaNDHrozL/1RbSAX87rA3cW/NPQo1S733byEmIKewZRP4AqfnBaXrv1T0p8AdxQBIe+owfLu5bbMehG9wyvtDgac0YBmd5V
 ZD4cn4EyAbGscyG+CVWqK2S3SKN6Iy4n12i/smDLN6bc0Ay5AIvpv0g6MC1Ee+dmR94prPouokGDWbt8GGJuy+JAkpLkhxgBZKjTESRpDR4R1kVObbd27Zku
 1qdB1YzA49z0lUHJqhYlXBVWx2+0eZi/OIanuDoJ/MT3TbY1nUx5qpH0uUcr1ZolE+tB8x7bC9VGDr6r6ldMCQ==
Subject: Re: [Buildroot] [v2, 1/1] package/nnn: bump to version 5.3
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Thanks for pointing me to v2. Sorry I missed it when I reviewed the
5.2 patch. This version addresses all my comments.

> Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>
> ---

Please add a short "Changes since v1" changelog immediately after
the --- separator, before the diffstat. Please mention that the
threads dependency was split into a separate patch and that linking
with libatomic is now conditional.

> +ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
> +NNN_LDLIBS = -latomic
> +endif

I reproduced the undefined reference to __atomic_fetch_or_8 on SH4
uClibc with -latomic omitted. With your patch as posted, nnn 5.3
built and installed successfully on the same toolchain.

I also built it on SPARC uClibc, x86-64 musl and ARMv7 glibc. I
checked the link commands and confirmed that -lfts is passed alongside
-latomic on uClibc and musl and omitted on glibc.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
