Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D03D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WffsBdQO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34B2280C87;
	Tue, 29 Dec 2026 11:05:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 15eGGXFivEVa; Tue, 29 Dec 2026 11:05:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 632DB80C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542324;
	b=dxJi8NCohA3aDKV224fyVMsTyywANuLAaJ0hMNYuCtc9jo5RfKJkOan3lLWSmzo3NDrx
	 P9xBr3Bv4zTgFz1vCUk9RlT/f3UfEtrJX7I9R+6MAkojG4v5f9SjBaXkgt6pRB+SxTYqp
	 HEjAI9yI2RVT5WdIjlbNYqiAQ0bp02w6/6UI2Rn2pv9vSN0VDz/jW3PgGQ5/YGuk+gPMd
	 4JkQBRl47EOTsazt7d7LApInpwSDgDVQ9cqnsssvC3y7Ncx/VxRaqKQQ4XSsYjoXMtZ1Q
	 c7BDJHbNEiK1u0EPKMbnAyQ5p2EO61sLdITFxCEbrz8eeJvAng2qCD7xt8rcxbOo6Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dZpL3hf8w9eBIBmWV0xOSH3tNo/GAe5G/BFFlXbYv+o=;
	b=h50ol1ju056qTcj45+jPKayZvRVS+WVP9qICm1cJMPJet5F0gw5W+XG8pmwgEgFMh6/V
	 ORKxQRWBV9KqIdPYZ074WZiTe3nN7V/QGX3+v5LfkK0T51UWhyMZ4bBbI1jge1UDYeMdn
	 qpydChYzHZhlBP0bYhUBuOaE3Q4Lhny6fKDaM5zo0Yo2OJNoKV0y76BcFiwrHfyduPwO/
	 lO8qTw1luuh+EjmWXHNPigP+lpF4AmnI97pBpRX6RhYeMjCmwTsXKoAKSQt2Me0SbkyDD
	 MS1n8SRsEU0NvwFfZEcwqSFcyfaWwGwWRXmITBr6kfiueITTj/MivYy5nRZXN0jQjhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542324;
	bh=dZpL3hf8w9eBIBmWV0xOSH3tNo/GAe5G/BFFlXbYv+o=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WffsBdQOWIr21IcdSCdMcIJp9a402QrrOidVI60QjRYBwthL3kCpgRaRXkx3rITB9
	 WLud5Ceb1i6u7+G+RqYCkWW93WNNSZHQeVIjArjh7ulYRqDwBvwBWXyqMrOX5kohh4
	 oiXz9l+6J3MezYtBno581mrYHAT5e7rYdlRqj3ZAEmp6wsN1noEMvw9lbS0FtJUFEQ
	 WDAQdiNz1fD5t6g30dtLY9DwkiFuLdgz5w6/yZj6IhY1eSeQTIt8sryEJvDjAwtX2Y
	 WAB17Ko3JlCKoIKDqhatm7mi/MJneNZjUOHn10di/MvFtWuefbvSHvzCj0Ci5T8W8S
	 5jERsbVS+TqCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 632DB80C77;
	Tue, 29 Dec 2026 11:05:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC1F2A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:05:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C1B8740127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MqpXSGODtsct for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C060840087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C060840087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:05:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C251DC16033;
 Tue, 29 Dec 2026 11:05:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 50C2A60772;
 Tue, 29 Dec 2026 11:05:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2771011550051; Tue, 29 Dec 2026 12:05:16 +0100 (CET)
Date: Tue, 29 Dec 2026 12:05:15 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azOT6DN7HBv_xgJr@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-14-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-14-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 14/16] package/quickjs: fix build with
 soft-float uClibc-ng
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

On Tue, Dec 22, 2026 at 09:39:43AM +0100, Giulio Benetti wrote:
> quickjs.c includes <fenv.h>, which uClibc-ng only provides with
> UCLIBC_HAS_FENV. Buildroot enables it for hard-float targets only, so
> the build fails with soft-float uClibc-ng toolchains:
> 
>   quickjs.c:33:10: fatal error: fenv.h: No such file or directory
> 
> Nothing in quickjs.c uses fenv.h, so add a patch, submitted
> upstream, that drops the include.
> 
> This issue has been present since commit b2a7c4db4b ("package/quickjs:
> enable uClibc support"), so it affects 2026.11.
> 
> Fixes:
> https://autobuild.buildroot.org/results/936b9b4f3f2bcc6291c55cb80c90e8703b8b23d6
> 
> Assisted-by: Claude Code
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
