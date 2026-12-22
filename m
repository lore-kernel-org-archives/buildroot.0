Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F47606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 21:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K0QrYADB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB9E980C53;
	Tue, 22 Dec 2026 21:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ycOKNEzWcl7l; Tue, 22 Dec 2026 21:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79A9C80C67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797976414;
	b=XDfYVUO/GLtQ1jpstkNyeBKVmQzX+rXln++WqmQ4P55CZBs6xl9kqGCKIXJB2QIelA+p
	 8O3xRMAh/pR4IkrRg/Bkxp3Eu/FxPrrdcLAkZ3uv9GuWZlHWQRh4vmFKzeNqqExDmHlGJ
	 J8VxZ1jl0MMzBKbcB5BrjFAcxGL6E2k89cFxFWFbSv8jP/8EHOUiReSTEQoRBOocHbeja
	 tuSkHpDN3VSExhf9HE72rEQAsQO8b0beibJrKLm1P4mEb70ts1Qg5BgLR+wVh8EqWfZs1
	 jX2azAzFfGpEgqFpPi0QWYbqq9Wix1oWQkTVNSsmTvHG3a6FS54McQfBAVZAN6Q0e4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vSSZq2Y6qbeDJzeDN+e5Ujsah8Hy+i0v0TqIG5tGLb0=;
	b=gSulsa9tyH8pthaex5CxUoDcUbr9yZ7jHcO1KDXdl+hqh8RegKj76vk6lQKbVf0t8wGl
	 cTBzRkavkU1dfCiNOULEH/BmK/Af80uz/ue9T+02QsTYtiPh3a0DGEFSsuTMcJ2OjNP2F
	 ZNmw6T/11+sRxA5jTX2AnJZPdNJ8MN/6e0h3Y49lEK5CqGBG2doA9JHuoap6vtfWkfVC/
	 cJYpELxD3irAcmQVWVm/X5zvMaJNp5je09HxYGQQvGF4CHmfI12AA/7aBXYxAeTUzA8q4
	 +gOjFqDoq2b0CKSqLWQ3+Nm4gppjbA9xT5dyj2demu1l0vshsV1rJIG4/wFFTEpI8+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797976414;
	bh=vSSZq2Y6qbeDJzeDN+e5Ujsah8Hy+i0v0TqIG5tGLb0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=K0QrYADB4DoFRWHORK54e7Wcrh/9KokEkHF7hVNJnUvxrh1jgWPdG7QDc8/lCQ2tw
	 PQ9opf64C2BO4gMJcigk1kWIJbMrh0B4C7o5+qhsYpfQkOcNgm0a4cIIgs0QSfKChW
	 8dm/6J9sWjdzf9J4vOcFpme6f8JxdKoT++1AlonJGEu9EECdEMLlIyTpVcwSa6d3TE
	 ifCsUzP231+d/GBvFUrlzFN7VUEhXF+OwWPl+kOHv+zbkUjEgyPHN2rlf6mrsHVOzG
	 Ah315tTwGaj/p/N3Q6pj4E25fwNC07MoZeYb4TtiOQYOc86I3w57my7wZZZTRI+Idd
	 oxMeVrzHblxHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79A9C80C67;
	Tue, 22 Dec 2026 21:53:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 79A42105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 21:53:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C69F40497
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 21:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tiJIOh4bVD65 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 21:53:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B232B40401
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B232B40401
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 21:53:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 849EEC01332
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 21:53:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1AA28602E5;
 Tue, 22 Dec 2026 21:53:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BE622103C0F83; Tue, 22 Dec 2026 22:53:19 +0100 (CET)
Date: Tue, 22 Dec 2026 22:53:18 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayrxQHa0jLE7g3Ud@windsurf>
References: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209184723.15908-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/5] package/dahdi-linux: fix build with
 Linux >= 6.11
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

On Wed, Dec 09, 2026 at 07:47:16PM +0100, Giulio Benetti wrote:
> Since Linux 6.11, <linux/minmax.h> defines a MAX() macro, which
> conflicts with the local MAX definitions in some drivers. The
> redefinition is an error when the kernel has CONFIG_WERROR=y, which is
> the case for the x86 defconfigs:
> 
> wctdm.c:626:13: error: 'MAX' redefined [-Werror]
>   626 |     #define MAX 6000 /* attempts */
> 
> Backport the upstream commit that renames them to MAX_ATTEMPTS.
> 
> Fixes:
> https://autobuild.buildroot.org/results/886/8861a033df64d27b9f39412f0a065021c59c90f1
> https://autobuild.buildroot.org/results/61c/61ce7208b1f23e13f23c9d4e4b8358fa36cf2af7
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks, entire series applied to master!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
