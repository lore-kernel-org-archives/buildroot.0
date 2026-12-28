Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79330606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XSLfMmJx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5012F8071B;
	Mon, 28 Dec 2026 10:33:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id paS1USQwqUdz; Mon, 28 Dec 2026 10:33:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8C10380A9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453987;
	b=rdsUmUS3t+uNGELDhrnLqxPAISqdCshak3HpLY/X58TZO46gBEcumPnPRaLsHkirXNVK
	 mB8hiHYV+o2MSaSMe4UhiHMcbweFrmLELyz2yhbiP0NRT0cUJmwme6w7Xw4qtfXy6NV5A
	 2HJHC/K+gUOBT/fah9z9mFaEgXaT+GQcKYvJeHjg8bkR667Rf1nUvdSy2BqvTB8UQcBpY
	 X43C9VUz3mnue2AgvQpaitTF75mFgIKgNeN47ePtdv4Ww3PDEGSu8BrBuVApwA5CznWSP
	 Fh5LeDZIdwzDDi6EgOMaXqeTRv2RNJRPzPyMuunb8dGq5L+5TOd29/LLkr7DUF8lETA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XZZ7OkGGSRwT0Oy3XoLRGi8wcdQvtf0U5MQAvi3VEUM=;
	b=EO4LqszESo0b3opFSZz+RqKybWmcmwg4+AiOsKoBY70HxgLyZqrzqZ85h2e/LsGwDiN/
	 oUqfN4iKqT7B7nrcmGQ8ziwZNWRru0hQErFeuD1lAxcalQwIWX9gQThvwFs3WxxxIJnvn
	 ofIjVbd80LQWxRbn2k6I7B46mHKFSZFDx8eitPHkAV1rNHRUyiHv6sytDZ4Z6UwI776Xx
	 FlbsFm272I9Y9ss3boNY3IuAG4CuMsQDMUE47HhHszDXKQm0ceFqzJdLYxyIEs+SjdghH
	 LpfPBjZpkzKLCCJbbdclDfA4oJzOFPzBe7igY2uOBTbXMyLfwk2Nxg7pDea3KjLIvRQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798453987;
	bh=XZZ7OkGGSRwT0Oy3XoLRGi8wcdQvtf0U5MQAvi3VEUM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XSLfMmJxQSjMxfjW1tOS8orShNO+g/Ff8QA/0K+hd6bYz0XqKu2Vmyn8wQ5z2+WLf
	 rp0L/i8QDbd22I3fUs2Gwvbg1BKVBukXpwh9cR/LAvImfuQaL8naRxGl9JxgPSsbEJ
	 SRvCZFAMB3rX2v2Q/PpPUwZCAMOVZmgpdga0qokrWVDMiy7pu6mQaaPBpTnxCF8Fry
	 8an3/dt7RwQaXwXcDQndt8HW4YCdCG/2LQvntfqUw8quDf0W1uajHjPdBoQ/ARHMUu
	 0/cAAcO3ZYzN46LzkJcZT2u5FqiLJzkMpvj6FpEm8KQ8GsviT3d0nxcZGu/y/91pZU
	 u1BPurGiv2VRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C10380A9B;
	Mon, 28 Dec 2026 10:33:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF25443
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DF80A40093
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F6X7UCA1Wvxl for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:33:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 530274008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 530274008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:33:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 13679C12D48;
 Mon, 28 Dec 2026 10:33:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2EA6A60776;
 Mon, 28 Dec 2026 10:33:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C0ED31155006C; Mon, 28 Dec 2026 11:32:59 +0100 (CET)
Date: Mon, 28 Dec 2026 11:32:55 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <azI602sWSNZXyHtL@windsurf>
References: <20261117222110.4044258-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117222110.4044258-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fftw/fftw-quad: only available on
 x86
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

On Tue, Nov 17, 2026 at 11:21:10PM +0100, Yegor Yefremov via buildroot wrote:
> Building fftw-quad for powerpc64le fails:
> 
>   ../kernel/ifftw.h:73:25: error: implicit declaration of function 'fftwq_stride_destroy'; did you mean 'fftw_stride_destroy'? [-Wimplicit-function-declaration]
>   ../kernel/ifftw.h:73:25: error: implicit declaration of function 'fftwq_mkstride'; did you mean 'fftwf_mkstride'? [-Wimplicit-function-declaration]
> 
> The stride macros for quad precision are missing for non-x86
> architectures. Upstream fixed this in commit 40e620ec4441 ("Fix
> missing quad stride definition (#422)"), but with that fix applied,
> the build fails further:
> 
>   ../kernel/ifftw.h:73:25: error: unknown type name 'fftwq_iodim'; did you mean 'fftwl_iodim'?
> 
> api/fftw3.h only declares the quad-precision API on i386, x86_64 and
> ia64, also on the upstream master branch. fftw thus doesn't support
> quad precision on other architectures, so make fftw-quad depend on
> BR2_i386 || BR2_x86_64.
> 
> This issue has been present since commit a2380157f668 ("toolchain:
> enable libquadmath for PowerPC with VSX"), which made fftw-quad
> available on PowerPC with VSX. It therefore affects 2022.08 and later,
> including all maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f46528b5a7a0579fdc7a3f4a6890c6e50a7799b7
> 
> Fixes: a2380157f6688c5c065fa19060a2c33145bab95b ("toolchain: enable libquadmath for PowerPC with VSX")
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
