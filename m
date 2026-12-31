Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E69D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hQCEqemH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE25040626;
	Thu, 31 Dec 2026 16:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BquJj9YwLI2a; Thu, 31 Dec 2026 16:59:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A9C4440611
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798736394;
	b=gdhdRjm36kiBgc5tqaxBHSU0XuSY4EfBIu26hKggfZ6wfIJU07p2EFzNY9Pd6q6ixzOC
	 GxqQW1K3oo2ZB/EEUjiunooj/DarOOLPEqfwis95690lDNWubdKKxgGF89KMuELwbgxk+
	 TJyUW55eFcb4C1YqvJ2Zq6NSDHW4knQ9DsN06SEyZkJlGSpwWmK1Yllv1Dev2DcDqLiBD
	 /7NAQl8HNC09ZT5LBHAMG0D3JpHNjDZmpVR3YdYfDShRdlnQS51tSkz8ZlA/YRXhHP8Ue
	 PmYxDjIWsWObtTtkMpjOEMk62TfVuGyg/UztcQw6kwkk3OXh79Zis+q39Uv4M3UWkWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798736394;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=F9dlQOJyPgiXnvZ/eZ7V2yn45PE1AZEcKJcSdVwXdXI=;
	b=bz+K0yx7AhVZAF/XgyivmqECrbfElIBc38v65+aujOWcZL+o5b/2rNTHlc5MXY98Byxf
	 pXSIcY19DnHya7Q/4b+cqMBw73BF4C90xzlE8Ot3M3ims98C3tCbkAISXfkDYVb9L2RJg
	 46vj7x2wGMMTolssEDMNgXj1shNefV4Rng2f6hE5XEQu2bbNYwiX9e8NzBUZk/nf6jNcV
	 ulfCafFK11KLdgDhnUGqnFXU/fVdF83nlufnQqb8KUEbhC4CkxcsnxgqgfpdxDZtmXjn/
	 F1vhyrVkgQ3PeiLimcFaNl2kpisI2taJZuYb4x05TmPuleedIg0vXyc8Fy2dA60gcyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798736394;
	bh=F9dlQOJyPgiXnvZ/eZ7V2yn45PE1AZEcKJcSdVwXdXI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hQCEqemH5YZsz5mh111CbCN2SxsPVBK1o0oP5QrxhvuIke9pv9s92hR8KjqoXmt3+
	 G3UvSbIEQrQee6WAp+KoDdKPvDOtFOWTdIEKcPvbo2pcMfAnxv6gXxqqsbP1v2Ptf3
	 2WbPnWsunvj/EtATlwK4bJEjlG9kdjS41+vhJzar+a4pE8wW5Uoy7z1cx6C/3poqzQ
	 RaEReuUy2lqprStAbsI/kog5YiOVIrjt4Sq7hv/xOcLG+ACB4jhxRL4GkGUweeA6ps
	 pIPbgOWHV8oQb00FzS6cF7bciFtmUsSMcd28z4/khPHo9ZpV3TwhhA8uFJ3WvS9G85
	 GWpKVUt6XWL2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9C4440611;
	Thu, 31 Dec 2026 16:59:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CFD45448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C26E660651
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLAOsz8DDmUY for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E697060707
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E697060707
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 472F91A022B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1CA1B608A6;
 Thu, 31 Dec 2026 16:59:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6C8331155006C; Thu, 31 Dec 2026 17:59:46 +0100 (CET)
Date: Thu, 31 Dec 2026 17:59:46 +0100
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
Message-ID: <azaJ_sKY67sdGHBB@windsurf>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-4-adam.duskett@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127112507.2594905-4-adam.duskett@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 4/6] package/flutter-pi: bump to version
 edda7f9a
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

On Fri, Nov 27, 2026 at 12:25:05PM +0100, Adam Duskett wrote:
> Notable upstream changes:
> - avoid blocking the raster thread on page flip
> - add a pixel ratio override option
> - add DRM fd support
> - always force zero rotation in KMS planes
> - fix text_input escape sequences
> 
> Tested with flutter 3.50.1 using
> tests.package.test_flutter.TestFlutter.test_run.
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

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
