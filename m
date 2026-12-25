Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD79C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oX/w2VPj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83FBA409CF;
	Fri, 25 Dec 2026 23:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id in3JAlV6r7W4; Fri, 25 Dec 2026 23:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A332940642
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240313;
	b=VAuIQtLbCCb3iUTpP8fmYnUauAh+EnqWoAw2CZHEFjYSZite289YMcLm5DOUkmBhuHVz
	 LLr6ZeaMyBxMG1KQwiqwBhwr8KRF6gVgNAnQTHjJLQHWLoYmDiIbPzDiU4WLqxFZn/0uh
	 Gq0MJp6ZW7OX399fK0YciCp7FIthFbLpalCI5YjOciJMyWTpinkXJ6w8kUs6Y2Bgb4pSL
	 zC3mbGusAiNe8+ae3fMebMwBSpSSQNlv8cLkCEEFpuU30cnvjG6Q9B5XIUve7CU2kJXY9
	 99o5/O0DFUSb75lDojzW7bmt8uvu1WwTjfper+JyXAp17zIRTAYCV/0GrctcJELXdYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vZFNSRssVNz8b3SvZE3MSINE1Kqc/Ai67jazJelBZc8=;
	b=o4f7w9S2GwZD98IshMmbx0z9Hrce/nOvqqlAh1EDnZu5pQZZWOwAwq3flr229ojI5bGX
	 wGZjmom9jmKYilpihvsY8HrynKfrPoSlQdFP2dXTy9cesPpEF2sLRaly8wIskM7XJK+Wn
	 z5WVBaro1bTNaijM7zn37iPx8Pv7nwjUHSFsoyXQVFGd9ueXJo3pS5ePkWiS1ZlqoKqYU
	 rsHDVnbldtaJ+/gmwn5e+S15YnHDGadwYvjrPBS9zpemzXkvV8eGP+dnsYvYYPnmwVRJ0
	 sgS+v5kxWOMOMi/hxtl/3LFgLNQBuna9c1AsAnONvSZXFxGRNA38l33e5vE0HPcls2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240313;
	bh=vZFNSRssVNz8b3SvZE3MSINE1Kqc/Ai67jazJelBZc8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=oX/w2VPjMCP2hq1Co9Nv/cXaQgosLk5pILRtBrZYJR825ZP25qfXwy50Y1sDQu098
	 WxrAs7TzvvS6wD77ugOoXGKGjHTAnq6Wtn3yMzSURPTSoEOnPtyBXPXTlZtWfSq8NL
	 LMxn3g1ueQeQoJZBjfq/Z0OKhV/iNAyv5t4wM1jSqizW5o/Irrsfzzw0Alfv++dp3m
	 rNecNsKp7FpOVksSMZyhx4+bD6SkEZJMuwVxz9vdmk1/RIDAzCrix77DUBxpVtmtlR
	 1eqvMnhX9DIIZFkWKtD/bFkhkEiPqqkptaNerpz96tatB5NKeDu58W9yoAv7iMQuo/
	 Ovn27r6N5E+yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A332940642;
	Fri, 25 Dec 2026 23:11:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C690F6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:11:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C3E62400E5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kEtHfe7oc-iE for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 74912400A9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 74912400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:11:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4857A1A1C27
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:11:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0B4FA602EC;
 Fri, 25 Dec 2026 23:11:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1924611550051; Sat, 26 Dec 2026 00:11:47 +0100 (CET)
Date: Sat, 26 Dec 2026 00:11:47 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay74MEFwPxWRR7s5@windsurf>
References: <20250820163921.1968030-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-4-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030091538.1773417-4-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 3/5] package/libppd: new package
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

On Fri, Oct 30, 2026 at 10:15:36AM +0100, Angelo Compagnucci wrote:
> Since version 2.0, cups-filters has been split into several projects.
> libppd contains the legacy PPD file support of CUPS and cups-filters,
> needed by the classic CUPS printer drivers.
> 
> The required dependencies are cups, libcupsfilters and zlib (used by
> the rastertops filter function). libppd is partly written in C++ and
> built with -std=c++17, hence the gcc >= 7 dependency.
> 
> libppd needs at least one PDF to PostScript renderer to build.
> Renderers are only called at runtime, through their executables, so
> Poppler's pdftops is always enabled as the default one, as the former
> cups-filters package did, and Ghostscript, mutool and pdftocairo are
> enabled when the corresponding packages are selected.
> 
> The CPE vendor is openprinting, as shown by CVE-2024-47175.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
