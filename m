Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0A1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XT+KjfZO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4B8780E1D;
	Fri, 25 Dec 2026 15:14:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xUiclJMUJ_g6; Fri, 25 Dec 2026 15:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CDE9F80DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211664;
	b=ETeMYD2stss8EcEeGGEW7g1XUxUG5thmjfIHUjRQkjTsgazETFm/C25WJEF/sYFCs8oJ
	 MfD2ihXW639h6Dnb7CRvfJtXq2ujUxGQohSkJ4uJyo/EPp+3XRw63pRWu2mwSMB6KhRre
	 sbPL0UzTySnbv+uSkV+3POcJShAQRdm/gWtver4WJW9h5OppOEKLfnWhgf2zNDDPB0ORT
	 PJrVDbv6bg4+quHzd/5tFNqVtZOgoIuSiRhUrZVk1qBqfhzKvUmf2NPqt44bZc5Iiplkz
	 LlqlsRd3Z91UXbPmVzOuk6qjbfSesKfHzXtb8VRa8leW6kImQ04qYwTurt1Oct4ciqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=f0FcsO4cnspz83SmJ2fViV1ZdP/9erDjbt45BoUgi+c=;
	b=NBe7hnh1PRrWnMFhT0V/1lFToqWTB1ojdFgZKbCJLDkHuCzzoAsvPwDkdzUhHaE7THqz
	 qvVtZyLVcKKTfnccHb8aoREB4VkuEGcKOYUFdwIDl2FE//3i4OmHNGn3VJjSWX8tz8FAZ
	 2zgSHvR0no5eDVB7ibZUOzwykyHd038AYutxX9MmpIwI63ZgKQ7XucTpc9aZujvZC0PAY
	 R/Mgygfo1DXncf87dsOe/uZGxur51lsKZxOtYqvtCfIhuFoQHNOVMzFc57xH3J72iuYbL
	 TSy6yQSnD5+vRyq/0ozck/ttYL2xkx19jdew+8fICBXol4boRdCfjghzOKdz77LO1sQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211664;
	bh=f0FcsO4cnspz83SmJ2fViV1ZdP/9erDjbt45BoUgi+c=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XT+KjfZO6WYCzmXHeTzy+iqkKUpw/JknT/IhRToxt9no9GvN5OJOqTbb5EhGgU8gR
	 eG4GLhVtuMciuo6nDQQP7+dZLw3rVBediG3lY7r85Nitkpe/nqtWi9Dd7gJ7NGTyon
	 iZSTfZT/bDZ0ekkmVjUURzpzRa3Nyxa3jreFyaHI/6Ip2a1oNMDxQidi62vPL587hz
	 C9yrPt5NO+xS6xYk0SrXL1lFvQXR2E8OeVAeA/x5o8GQZ+94/WkDF46NVLOpCO2Klm
	 d6TvaHL2mffIcCyArDaQbjZWY6iqaHzeSH1i7tidMM0xgxxnIORN6qDuV6ocKx57K2
	 530C8PIvsbEtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDE9F80DFA;
	Fri, 25 Dec 2026 15:14:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D04346C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C183180DFA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WBw3qqOdcSH1 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:14:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED1D780DF9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED1D780DF9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:14:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 06F2FC0D634
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:14:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E2F87602EC;
 Fri, 25 Dec 2026 15:14:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ADA5611550051; Fri, 25 Dec 2026 16:14:19 +0100 (CET)
Date: Fri, 25 Dec 2026 16:14:19 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Simon Dawson <spdawson@gmail.com>
Message-ID: <ay6ISIW94zOWaPRX@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-4-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/10] package/neard: fix parallel build
 with tools enabled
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

On Fri, Dec 25, 2026 at 11:20:38AM +0100, Giulio Benetti wrote:
> nciattach includes near.h but its object file can be compiled before the
> include/near header links exist. Backport the upstream change that adds
> the missing prerequisites.
> 
> Fixes:
> https://autobuild.buildroot.org/results/65e423ab89f75b8dcd0ab3959b96e723bfcdb995
> 
> Fixes: ab65f51ab80b ("package/neard: bump version to 0.16")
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
