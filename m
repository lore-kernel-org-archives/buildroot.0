Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ACB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OkX7HqDl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0D6C6068F;
	Sat, 26 Dec 2026 22:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d3yE6vhf9Ro1; Sat, 26 Dec 2026 22:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EEE7560600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325836;
	b=AvTtcRgr2MozLhTZOMK9aYDAqUfmeh/Sz+mh6HV1egpktDfDgxTqCX5Ddh8vo68KA9c3
	 d9wBuw2JlI3EbvNZOVRro91FARQwmaWmRRwYdWgGPY5wMP5kpMtP5J8V8XB634ZvHw1+y
	 OOc7NjIeQV8dfcrMgRYptY2s30vya5ogfVSZd/90e1d2oQ3jlN7cD44e6PvqfgrL0uong
	 rXTqB+MTr68CyYbU6Koq8ro+QmQDEREADL5M2+WZ7TIeGLlfGU357UxtRguQetvMoY7CI
	 Sw/cbuk4C3adoTC5NdhRJYE4mMqJt97ggWEneiA/beRiZfc40TDOyIZX7VR+SiQC9Ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=C16Opo741CSKdwKt3+8+Tg+kWUkmten8kAmcMY6Ua3A=;
	b=RjH7t4uGoHygNVC6dMhXiCtbxejfb+Mf9S3GKMlFwggp8D9RgZuFPvfch3hbGeuLTsWb
	 uMXh8EXBqk20h0xyjSvmby/LcIOYK+p5Qr6BWjf3cCSO/KKh+nk3af5g6+ycAN1LAJotX
	 dIO6lLiF6Tm1JaKDkhmDkXNCCNUQgHxPzIRvaVl8yXJjssIRBFHMpZ00rQ1PlDJtOX2qo
	 hNE1jJuJ1w2w4mS/5AD8rGUlYeS+B4M2FHdOPGvjzZng/3wYirIzt66iP0+l1mjUYJtMU
	 XA/t6b/Z2RSCGbVIHGulyr/Gkxo4Dyp9ssk/xp3lQOzz2aiEG683eWX1HHBoA1Qf4Fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325836;
	bh=C16Opo741CSKdwKt3+8+Tg+kWUkmten8kAmcMY6Ua3A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OkX7HqDlNvIZj4UDcuf1X8TvSOAuo8JDL+I8AKyZtIXwke+LCwiH8WhoZokm/21aq
	 QUrWp7KG8uQ1atBeGrrCdQRDPXWP0rz/UcbtmzdpHvshnAEEWuhV4kf1KDV2iWXO28
	 E6r1HxpY9ZyjKuN//mDg0fgTxGyCJg+fOH4YSzxGVxGZEl+eS0yqPy+xIG6EHLScR2
	 vtcYzE7L6TQwfFpkXLIEIt5UrlLBfj/lBzdvTEM9utUwDYDO+yoEtUATgsfko30Xe9
	 ifR3bbDSyt0kwvuvgKibIrKXN5L0ZjwlEAqlQK6X0eech/J73qoc5Pe9kET+eUjFgb
	 2cWsrUpq2SZ2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEE7560600;
	Sat, 26 Dec 2026 22:57:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0348C43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD68240564
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZN9ITcPz5y-P for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1306C4052A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1306C4052A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:57:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 098F3C072AF;
 Sat, 26 Dec 2026 22:57:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1D9A1608A6;
 Sat, 26 Dec 2026 22:57:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A9A4311550051; Sat, 26 Dec 2026 23:57:10 +0100 (CET)
Date: Sat, 26 Dec 2026 23:57:10 +0100
To: Michael Walle <mwalle@kernel.org>
Cc: buildroot@buildroot.org, Gary Bisson <bisson.gary@gmail.com>, 
 Refik Tuzakli <tuzakli.refik@gmail.com>, Arnout Vandecappelle <arnout@rnout.be>
Message-ID: <azBGQtLA181AVqNt@windsurf>
References: <20261211133936.3760767-1-mwalle@kernel.org>
 <20261211133936.3760767-2-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211133936.3760767-2-mwalle@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1 1/9] DEVELOPERS: update email for Michael
 Walle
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:39:24PM +0100, Michael Walle via buildroot wrote:
> Update my email address to the kernel.org one.
> 
> Signed-off-by: Michael Walle <mwalle@kernel.org>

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
