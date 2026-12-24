Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2BA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qZ9zbNL6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70753606EB;
	Thu, 24 Dec 2026 14:44:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lk9YxLuIg5Qm; Thu, 24 Dec 2026 14:44:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 76F856082C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123485;
	b=PaqiqQnNjHW8AhN/QosRxV3ACO09yX0jzZegjylkhn7KUCAZjLnwdJzMuQ7CG/t/Yzoh
	 PMSg7ahzf5aUu2ITAH/F91OEzw4rA0n4RXW92u9FqQV2fJxCxGP1j784OhwQeGuVTazD5
	 A5tuP2At3Knk8c0wP9hj/5Ww9Twk5/Q7yj83CoSMUDUcoQU5YIz7+eP3IEi05khMN8m7D
	 Y4C4PGhD0KMIS59icbvsOSRfI5IajeXFijLmTWyKykHjn0xTOUbYqSTIjqPVIUwBc5uog
	 DQs/o0UBYgo5SZE7Y3c9pFIwmI9hOSwl5DR2HBY/zH/qRvCmUEUrmXx0CCcZfY8ubAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W1s9aa1/tDQZBWDRx5chTFUCOViYVrfNCsJgQ/XKwYo=;
	b=mLx29UoAtcqa4TeWrLyLF1iRgioL711ikdPQ0kCOt8t92ooiUqtsSnQiYwqk/An7MxMD
	 criFIrbzDCvzodFDwhTtmI0FG3tG8oLEmOcX2gSziGEULw5YDvOLObYoF2z4incxWeIe8
	 GHsq+AWXvj3oSoMxbX/G1d+ohUZE7eEmWgvGzalJiNna14oCOYtf6oEk7mC4nW30Za7oU
	 pYa9ujrwKBu6YmpGXY9iK5Q87xKuFkDpMy1oFk8tCthc9p7PpOHVtEnUMRMquDNYtMiGk
	 LF0i8k4xZa8eRjzvcfpyC+xRk9J2nMDU6Tq1/DZfwu9tMEeRbdvfy4GZFrzojp9khxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123485;
	bh=W1s9aa1/tDQZBWDRx5chTFUCOViYVrfNCsJgQ/XKwYo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qZ9zbNL6viZdQOGdLepjmU74x6Zk0n2Yjjz2Tzv0flXbXV7Rqr0AxeWFvQInDyecL
	 amESaYHrV40xUmBTAHmuWFFK6CgTOaX9HLSD3OhooHrvGkr8e0NwMQptpmpSpZ8cvt
	 e/rhvhk6Zaz4Flgg/uPSwxTh03AkUMUS2JCE1sMd9lRvP8kQTo5nK5xk9sov+gJnXa
	 5VBCyiOoagz5Kb8aLUadMXxuAA/sd1TkzhG9I92oxZrLMATcGhsBv1lE6FKrV0nCQQ
	 kdPgRJwmXuH030A4tDE/p7pZK+vUS6oKd84cV8zNw2ennmw+Q60qA5yu7NqqusOfhU
	 KqhWbSjkRqLUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76F856082C;
	Thu, 24 Dec 2026 14:44:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE8C722B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:44:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ABF0940644
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CH8FhZEoQUk7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:44:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9AFEB405CC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9AFEB405CC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:44:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 090F9C0D61A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:44:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CE826604ED;
 Thu, 24 Dec 2026 14:44:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F2144102F1ED1; Thu, 24 Dec 2026 15:44:38 +0100 (CET)
Date: Thu, 24 Dec 2026 15:44:37 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Message-ID: <ay0vnB3mBi0_uPts@windsurf>
References: <20261023182805.474759-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261023182805.474759-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/exiv2: fix uClibc-ng build
 without fenv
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 08:28:03PM +0200, Bernd Kuhls wrote:
> Buildroot commit 94013c3a95a849b6a8d8db5321f9bfea4c389b10 bumped the
> package which included upstream commit
> https://github.com/Exiv2/exiv2/commit/ebe85e7e872e6f743d6267e406660f50287bf4bc
> that causes build errors on some archs with uClibc-ng.
> 
> The build error was detected by the Gitlab autobuilders and can be
> reproduced with this defconfig:
> 
> BR2_xtensa=y
> BR2_XTENSA_CUSTOM=y
> BR2_TOOLCHAIN_EXTERNAL=y
> BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_XTENSA_LX60_UCLIBC_STABLE=y
> BR2_PACKAGE_EXIV2=y
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master after:

- Adding a Fixes: tag pointing to the commit that introduced the issue

- Adding a Fixes: tag pointing to the autobuilder failure being fixed
  (now that there is one, there probably wasn't any when you initially
  sent the patch)

- Updating the Upstream: tag in the patch to point to the commit that
  was merged upstream, now that it has been merged.

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
