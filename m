Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E3B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cKYCy9l5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCCAE80D01;
	Fri, 25 Dec 2026 23:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FpRAudBwgKa5; Fri, 25 Dec 2026 23:19:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F0E8B80CB2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240761;
	b=NWx05Xkb5JF362fbV6JqngXTLtHqYLyk7v9US5VkooaEJAps+4UBoH0EaK1oMNhb3wSx
	 zjASTFyK9bUsRegYJJyJV7btsFHXxEQf0l9TQ85TAeey9S56QakQcSHYvGTOM91YE5J84
	 qn+6TPtj2gmzotVEw+sz7hRTEfQ3tTbPe6GwQfFwpHdQGntkYUdqV6zxD8IzeeXLtuDJz
	 hc/W4H7QkVUc41eJxdwz/wSAWKlGZYqUQ5zkTUszH/pVSoRMMyTLHWC09lODAmciidY5u
	 P+fJggfXMAdmU6A6WNg/lijzU5WU8vefs56H5+bWoIMh9hJnyWfTh7aeyPZ7leaO9sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=zlKq/Cus7SHKny1DCLLwNyPQ9h0yu1hZPfBGNQzu+bw=;
	b=RXpsaMLdu0RW8MNaHyKsi/nqYlhoJMJswRAqx/f2yux1x6/lC47AAizbQkQNtkEjkEwh
	 3m1q5GwA7ZV6Tb+xCMb60ZZYFtoHtgdzH95/39S9QbmVkNRMZ6wLVFJDZbTnVVaTSwMN7
	 5IzIiIOn4DV5MBZ6gY3/g2+uz0Wd2kDRVpJRSmLRXdc5HftjBW2nSYzd2v0m629K2p0WX
	 tKefAbGS/Jkp7B/qnpmCqA1EKKI0psUYIvYEzvpybIzcezNtAtqYnpeAOhShvb0CtfSOb
	 KVA5Agb1ow4837R0w+cVvy42Aa9uPIR6vDND7svCcdopSScdBCmFmtdhhM6SEyzRp5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240761;
	bh=zlKq/Cus7SHKny1DCLLwNyPQ9h0yu1hZPfBGNQzu+bw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cKYCy9l5TAtuBTcfN3nPWpRhguSVSgFjHUk2xLrnGUMCOCToXmx5/SubvSVUw+Xx8
	 mcZcE0MlmTEeL3ek3szUW/QYDAYmP/cuzcIpxc5dMaRSB3pYhTsW3nIDL+to1by3TG
	 ILaLGYCYs+62lBe1sPpVWFMl5m0XzdX51LyTE7/MnxZS7hKcQMYTcl9fd+w4L3t7TP
	 otQuR+Qybe0shyYHmT3e+cOEniqHIUDfetTrVHZ0hjpsyhynhjRniwk4IGUbs2Reqf
	 1b06xU6io8TYnARwieYscEXdM0vLD+1/Mde3vU7qruIyyzV+rNPIz+o9EAYXwl0ijm
	 EmsxdzE+Sx5jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0E8B80CB2;
	Fri, 25 Dec 2026 23:19:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB03F6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:19:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC95E406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:19:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KGtNCLGzSzJ5 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:19:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E87DF40672
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E87DF40672
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:19:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B8871C0D63B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:19:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 998DD602EC;
 Fri, 25 Dec 2026 23:19:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C328C11550051; Sat, 26 Dec 2026 00:19:15 +0100 (CET)
Date: Sat, 26 Dec 2026 00:19:15 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay75tjk-gvHZhoKV@windsurf>
References: <20261214134929.2966536-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214134929.2966536-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/can-utils: work around GCC >= 15
 ICE on m68k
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:49:29PM +0100, Yegor Yefremov via buildroot wrote:
> With GCC 15.x (and 16.x), building can-utils for m68k fails with an
> internal compiler error in asc2log.c:
> 
> asc2log.c: In function 'main':
> asc2log.c:963:1: error: insn does not satisfy its constraints:
> (insn 874 1693 1692 91 (set (mem:QI (post_inc:SI (reg:SI 8 %a0)) ...)
>         (ior:QI (mem:QI (reg:SI 9 %a1) ...)
>             (reg:QI 0 %d0 [orig:603 ctmp ] [603]))) ... {iorqi3}
> during RTL pass: postreload
> asc2log.c:963:1: internal compiler error: in extract_constrain_insn, at recog.cc:2787
> 
> It happens at -O2, -O3 and -Os on all 680x0 CPU variants, with or
> without stack protection, but not at -O0, -Og or -O1. Disabling the
> late-combine pass, which was added in GCC 15, avoids it, so pass
> -fno-late-combine-instructions on m68k when GCC >= 15 is used. GCC 14
> does not know this option.
> 
> The ICE is not the one of GCC PR 122438 (also an m68k
> extract_constrain_insn ICE in GCC 15), as -fno-ext-dce does not help
> here.
> 
> This issue has been present since commit 75891397abe6 ("package/gcc:
> add support for GCC 15.x"), which made GCC 15.x available. It
> therefore affects 2025.08 and later, including all maintained
> branches except 2025.02.x. Since 2026.08, GCC 15.x is the default.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a89f5b7b040127d239d07c8d8f4b148ec8b418af
> 
> Fixes: 75891397abe60dbe3d82a1ec39654ff81d1b1406 ("package/gcc: add support for GCC 15.x")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Thanks a lot for the investigation, but can we instead get a bug
reported to gcc, and then a BR2_TOOLCHAIN_HAS_GCC_BUG_xyz option?

In your gcc bug report, make sure to include a preprocessed C file
test case so that the gcc developers can easily reproduce the problem.

Thanks a lot!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
