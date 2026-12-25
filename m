Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EC7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DSp9XKlq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91AE380CED;
	Fri, 25 Dec 2026 14:30:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NHUgsbs1SbhG; Fri, 25 Dec 2026 14:30:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B674A80DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209032;
	b=SbUvtLKDNQPJjujtMsVKm5vaZOfK76Dasbab2HbaubrYpeQWJkoximDFjhftUDPkDef/
	 E9s+j468RzZ/+acAr/sGtkZZbbmdi74+B1Heddl5SmfZgkqoNFmMiS2+BbTE3H3MbIa3N
	 mqw3l8PncGjz1lGXTBnQK5xfz0GTcRvZHmlKRYQD2MeHAch79hLwoNttbkrssqpsKg55q
	 IzxR9FZtEX1oNprvsflNX1432ecnsLYeqxNiz85V5ONtVCHIKNatNvtuUGJJZdfbDw8fN
	 0Rsxe38qMiZv4YUCJQQ7WIjHMksVIQUkPAP6SMF2Yts5dEpBzq/Cs1QpWFrJSmse9oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ytJ7PtCqYbCObZzKXX+nmNq2OK7xqYvJXMkIREKl360=;
	b=P92+R2jCpmd+zHu+MeiYnvUBjwwchYXceePN32hDcD8UxTh4J2ulSs5HW6gYsB2zHT+X
	 LIXihDe94gbHW8M/sybCVxt04KZQptib/A7EtBr9wWJgTq6zpMwQst+U0vHCpvxLj8/6O
	 18sabmCt98RiKlxlutUlNG7qs+oqFlFfhPn+TfpHpqSQffaThV8+USYHg8bPaLjNoK7LL
	 Z/LUGBeiWlNcrByYs2UMDDqX/3X2z70NRDHLnmi1AKeq0Azxefqa3jCHaPIqFtprKnRJt
	 vz/Cpeix2wK604tMXxvDxwJm9c+37Oct6lHB4pUfSFCXDifBlaEu3+qzQAfoNRRCVJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209032;
	bh=ytJ7PtCqYbCObZzKXX+nmNq2OK7xqYvJXMkIREKl360=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DSp9XKlqBeVaGvPBmdhyxLDiAOF00AjvIuqqxO6yA4VV4f5FIjCVoErmPzzxCH8Ct
	 k66wWyKEBErHbfw3AsazW1u6wRZ2Oum6NZM3fGRpoQiaaubSvWtodMEaA2YC8KtVoB
	 v720UqeWbVLise1VyhEkfQ2NEm1pziTXMYIbmEI2ifZWq/YI0NVeWrteraKtVYEtGj
	 282KlBuF9nJhuBGl9E0E2dhOP19H6h5OnzHWMx++KFKCA/hjwcOybG63J6dtA7Rpmi
	 CTI1t6Jc7Z6tU7ygGV+sDniy/lm20mImJnXkLkS5Sz8Cpb8kqgGK4FPcQC6ySdxsXR
	 cFdTN/Tl83J4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B674A80DEE;
	Fri, 25 Dec 2026 14:30:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA72C345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:30:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D786780DEE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:30:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EFA8X_6dMnBV for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CC25F80CED
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC25F80CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:30:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D08F0C0D634
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:30:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 99504602EC;
 Fri, 25 Dec 2026 14:30:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BAA1811550051; Fri, 25 Dec 2026 15:30:25 +0100 (CET)
Date: Fri, 25 Dec 2026 15:30:24 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay59_Fs3-QSCnmYe@windsurf>
References: <20261221170455.2093521-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221170455.2093521-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/util-linux: bump to version 2.42.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:04:55PM +0100, Giulio Benetti wrote:
> Besides the 2.42 feature release, the 2.42.x stable releases harden
> the mount(8) and libmount code against symlink and TOCTOU attacks and
> complete the fix for CVE-2026-78408 in nsenter(1).
> 
> Release notes:
> https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.42/v2.42-ReleaseNotes
> https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v2.42/v2.42.4-ReleaseNotes
> 
> Drop all the patches, they are part of this release, and with them
> the AUTORECONF that 0002-autotools-optionally-add-libpthread-to-uuid.pc.patch
> needed.
> 
> The new getino and copyfilerange programs are built as part of the
> basic set when the toolchain provides the needed syscalls.
> 
> The license files didn't change.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
