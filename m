Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D6C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GkCaMjhR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B9F140583;
	Sat, 26 Dec 2026 21:45:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IjFUgNB88SPJ; Sat, 26 Dec 2026 21:45:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 418E1405D2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321542;
	b=tFg4H1qNZeNy9ck7AETKfAOEarn3vJqg/zb0fF+Iqzo0uGIWmuU7tebR7xTWEkx+Wf5D
	 FkckCKb5xHmWNs3junNIIXf57jFK6C2g7IzXBMt6c9UvLpPc1yyClMS/G8DuO0rXlz/Pm
	 Nb0abNzpqLCUxGH+JxbSnsoq1Vtod57/vLsAfw1xWceQVc5i+uzHhzp7QLXBCxg7Dat55
	 Dt8m/ab7SIzTQsEtbdeDJEgNuhWR7x7+gOs8aUcVnO57iBVC7p3wyOCbj/IOwsq2g35SE
	 L9rEGUG2bHRAwPzLDLSUDYbdcNOBcjLs4AJFJ6d8f9AZnHf7E+LuKPgGDR3/IQWrpyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/A5upJR8l/IJB0dtqpmdP2HMiP2oGgKggbzacjjmMC8=;
	b=rmYkre30ZRXn5xTR+6rldzx8VeeHVnfY74Pkz3rlZwTH0nOqAIuC/EvIrEJLpMGmHV5H
	 U5jgwiODwVzesV9ZuXBCndGVsAZ9X/2Rv8zT5Hir5IlljfMx/sxfp5t6rUhOR46fc+N99
	 9B6AQgluLC/4NymkarJ2/0OUj+oeaaIehtKPPVR09xo1qV1twmIYsSGhqi2iYt/3uGRY6
	 gTX+TA9XEyoo7XvrLPtDVgISEZxHktj7XKjbeMA3pLOWlodq2C1EmySMgV1kSq67Po5U3
	 f2PiMKyKj8UxpvCqPl6e0q2S1uWK52rDzFbz4NdGr6w4+RuRGXLOHOHrexbitdSn5YQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321542;
	bh=/A5upJR8l/IJB0dtqpmdP2HMiP2oGgKggbzacjjmMC8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GkCaMjhRDEOQruuIMRPqrqKjK2i4ykWSdhf0QQG/njuoEWHctOpha6BxcbzHBtboO
	 F+HVA9ZDD0ErB6HgbTGhCS/TLbXOcvTahvw115lrB/gkqert8wnYBGQgy30UZ0moQu
	 kjOh4bo2SVc5oz0raTNQ9Ah93RpjY4uMPdDBgicJWp6v7AEiDRkFvYbEx4gOj/UV0F
	 PpW3/7CX83Ub5Qq/NyuI1/4f+3gTuHi3flIccrwWftk9aSwjFL5SWkUnqtE2UAIHRf
	 Iy7SDC0plvWFDYqY9CMuZ+hvGlLSdMRklmLbZGeMlbgeAWrQYN91iJCLCteBUXsxj6
	 GSZjJ9C1P4bbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 418E1405D2;
	Sat, 26 Dec 2026 21:45:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 224242A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:45:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0806A4008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:45:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fdyd65OOl1XX for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:45:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3091F40068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3091F40068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:45:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 36B5C4E41AD5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:45:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 06239608A6;
 Sat, 26 Dec 2026 21:45:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2717E11550051; Sat, 26 Dec 2026 22:45:36 +0100 (CET)
Date: Sat, 26 Dec 2026 22:45:36 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azA1e6x2dd-FXvUW@windsurf>
References: <20261103084504.3957155-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261103084504.3957155-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-netifaces: remove package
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

On Tue, Nov 03, 2026 at 09:45:04AM +0100, Yegor Yefremov via buildroot wrote:
> python-netifaces is no longer maintained: its last release, 0.11.0, is
> from 2021, and the upstream repository was archived on GitHub the
> same year.
> 
> It now fails to build with musl and GCC 14, as it initializes struct
> msghdr positionally, which does not match musl's layout with padding
> fields, and int-conversion warnings are errors since GCC 14:
> 
>   netifaces.c:1808:9: error: initialization of 'int' from 'void *' makes integer from pointer without a cast [-Wint-conversion]
>    1808 |         NULL,
>   netifaces.c:1808:9: note: (near initialization for 'msghdr.__pad1')
> 
> No other package depends on it, so rather than carrying patches for a
> dead package, remove it. python-ifaddr and python-psutil provide
> similar functionality.
> 
> Fixes:
> https://autobuild.buildroot.org/results/dc4a82870828e575eb3bce1b6ea1b281e6e68e8e
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
