Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06362606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VjYbRyDP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA14780BA6;
	Fri, 25 Dec 2026 22:51:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zj1rHY1e5ne6; Fri, 25 Dec 2026 22:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9137A80AFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239071;
	b=ZYonSWLoQwW+FGekcUpw9RTpAc9AK5Zrj3eIU7+NuH52cp35BClp0vjQwqEJxEXTJOMo
	 3Xnj5/r7L/A+cpa4vqSoJ3dQxIvUHnKX0i6Ot/XkcaQhMBvyCHcB4kKQvHNll82Y5F41T
	 48c4cn6tvnA306J1QxX44waJwyX0WvpeQp/6c0HHCI96AJOSQ/ekgX/f86XhsRc92Cvmj
	 B4gsHK0gwksaQGMAkHNhRREfR29cEXrhZlgG1ihCuv8MxFSik3cUTjUCl3i6gJNW3THTd
	 Nb5+dHrlkhzKo/OdhTnJzQG5+ngQNBapa2Te1/fl9D0E/vmcG0Wk479qm2TOCP96ilg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fOAAyRPhulM5rYaGedYsp8MLK3AN93GPI2XiXQI44A8=;
	b=EPCQmEf9lFakZdTyVILvK2FXvk29hUBCRZ+hIBF0ka4SxHLBlkciMKAIOLxj5oKgG9yd
	 VRMz4pZ7VLd9jR4NSxokCd5OafkJO1GHsudGrYH4WQvZQWucbDdLkuQhpNSqzo3uDSmWl
	 5Y+256z6g3uTotVrOjspW8PoQ7Uy6ZvdkFHSaWoGyiukWQ+JtbRjunzuPEKgiVam0SqDN
	 nFH6XOb1/dGnOro2eCvMywJ3E0nFjrDBHepzHRphT3riRZefNEAIZgBhZ9+jlgaIHRAw3
	 JlKH0EFNKcg9mu/CPx8Adu8F306K9PbPRFBS8aF1GxrzzFO85bThTjPzU9LKhxSowLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239071;
	bh=fOAAyRPhulM5rYaGedYsp8MLK3AN93GPI2XiXQI44A8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VjYbRyDPiK4JYKO0/4Cps4GZW0qNwdCp/0GwkYfDClPCfOsushnl6d9J5hJzehss/
	 x0poo5XdrtR3TYPFJtuGhaDg1rdsIYzIGdJnyMd6uRfKkJ+u34vNMASDrpP44VaHZs
	 C23/A46LV4wKRzqfxArKrLo6sZdpP2BH3X21B+5odoagASEWbDaLZ4u6cYs859VB5h
	 A5VGhW2fAv6vIlPGa1Mlv5+o0GROsrJTmCormu7u93/1gRIGp/0JyER2MfEko5Lanv
	 3XfToBanyFa+MoeW2rYwCjb565CkdxHntiLmbGdaIN5W6NL7rpsTZ7Bu3nU63L0dms
	 qmKOBqEgJkkIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9137A80AFE;
	Fri, 25 Dec 2026 22:51:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E44A43
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5026B6063F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uqIMSFXtNOk8 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5E54E6063E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E54E6063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:51:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A8C344E41AC2;
 Fri, 25 Dec 2026 22:51:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 62146602EC;
 Fri, 25 Dec 2026 22:51:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8E2B011550051; Fri, 25 Dec 2026 23:51:05 +0100 (CET)
Date: Fri, 25 Dec 2026 23:51:05 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay7zQOgxUH1GFdal@windsurf>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/6] configs/sipeed_lichee_rv*: require
 pkg_resources for binman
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

On Mon, Nov 02, 2026 at 04:22:53PM +0100, Angelo Compagnucci wrote:
> The sunxi U-Boot build packs u-boot-sunxi-with-spl.bin with binman, and
> the defconfigs use a U-Boot fork based on 2024.01-rc1, so binman fails
> without pkg_resources, no longer provided by python-setuptools:
> 
>   ModuleNotFoundError: No module named 'pkg_resources'
> 
> Enable binman with host-python-pkg-resources. binman already selects
> pylibfdt, so the explicit option is dropped.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

I've applied patches 1 to 4. I have not applied the rest of the series
as I have concerns on PATCH 5/6. I'll reply separately to this patch.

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
