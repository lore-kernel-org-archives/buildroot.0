Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04563606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IAAXlglz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1E104052E;
	Thu, 24 Dec 2026 14:43:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e9SOcgdDSfNm; Thu, 24 Dec 2026 14:43:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0ADEE40597
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123412;
	b=PwuJKiiVJId7PmtDZai2P08zJ7/61gQ409aUqRN2lpQWt5i3t6+7wIN22fAmd+YQN8pR
	 jOa7XfGPUQbOOb/6uIEk+qBP+Jh8T2L3EnzAPq0n+H/viA5kMIvYulfcYOBMR+us6oLgz
	 iA4NCj0JO3qnSPdgcY1qHDKXn9satQuRraYoelHPdHeKvattQl2oz1vVpK2/uH41cMzQV
	 T+IgMNAp7lYvaVmzqO6BEksoD14SZGjqjRQx/cqQ1g271iBoRoAzJpNTj8ofJXD2yf+Z6
	 IaQZ6fsuxHNV1oE1VkNqxUQouKb+K9K5gaNEnxP6kUP9V2X7GSiO1V95Rs2SqLfteuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KNP/8JPCbrumOD1F67bk5EbQn1IjOXCLBdPpUn8mPyM=;
	b=AuCNxEXBZAyQK7OiBgt2ldUzYKa7Vt7uNNhw9zxXC9fZFjO+4z2HnWU6f4tlGwtzbmcj
	 6GvqM7KnDqo0mnx/X+xOXfE9H/gaPy/x0Tz/tWCfeEPpWur95luJGgxGUAeQ2S2g6Xe9J
	 yQ2hrpUp745WilEfpu/ka7SppD+7lk4BMzmjmhBJkKts3nn3aXgsHuNr3UzGIYk84I4TY
	 r37uBXlTvmy2NFRpUsDOVYKGiQH7ylgJx8YzdDWNghyXduOMO4MB8cp5QNIwuj1J8VMyU
	 nhTDxzJ2n14qYdxoxWXcibOJIjs4SahbLikCJq8tSsMkeP8fmisTMpltc9FXQwV724A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123412;
	bh=KNP/8JPCbrumOD1F67bk5EbQn1IjOXCLBdPpUn8mPyM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IAAXlglz+UJySWymgOYNgYX3WItWRfYV/SX9zLZ67sLM29sqwLZr8SPmDksBCDF1A
	 hdRkCEv/+3hN9BAr3JtBte498CO8VC4JcA5eKubO6/j+NRILTUzuOnhThaoWtbBWjv
	 1VRNpq3CsYxnD1368VHEu5ZuaYcXzWKY68IIP+kVxo5iWrjmGfsFvH7ZEimnORdcm2
	 /Li6KPPlwPbCukY5Em7MZUrX6dDnp89cwo9SfWdHFADxwAZVpprP9RpCIS3jXM8rZE
	 ztJinfVfHF+imSVHeZa5lRuvVvlBwZT9UfhnykKMc4NKRmyknQx+U7mYtyy9IZswDH
	 q7IS3TAa343Tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0ADEE40597;
	Thu, 24 Dec 2026 14:43:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 324B022B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:43:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F6B1405CC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:43:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gAPcE5ck3yCB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:43:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5165240597
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5165240597
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:43:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 36BBA1A1BE4;
 Thu, 24 Dec 2026 14:43:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F3E05604ED;
 Thu, 24 Dec 2026 14:43:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BDA4E102F1ED1; Thu, 24 Dec 2026 15:43:25 +0100 (CET)
Date: Thu, 24 Dec 2026 15:43:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Message-ID: <ay0vawptpPoRyqw_@windsurf>
References: <20261023182805.474759-1-bernd@kuhls.net>
 <20261023182805.474759-2-bernd@kuhls.net>
 <179812107503.3799525.8399779390515638478@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179812107503.3799525.8399779390515638478@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/exiv2: needs gcc >= 8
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 03:04:35PM +0100, Giulio Benetti wrote:
> Hi Bernd,
> 
> > first released in version 0.28.0 which was added to buildroot with
> > commit 5e99e8a38282dbd810450c4be0156ea77e4c6e04.
> 
> I checked 5e99e8a38282. Buildroot went from 0.27.6 directly to 0.28.7. I
> would fold this wording and trailer into the commit when applying.
> 
>     Buildroot picked up the std::string_view requirement when exiv2
>     was updated from 0.27.6 to 0.28.7.

I actually think the wording of the commit log was OK.

> Fixes: 5e99e8a38282 ("package/exiv2: security bump version to 0.28.7")

But indeed, this should have been added.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
