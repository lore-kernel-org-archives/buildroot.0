Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94870606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i/pAA6TN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 647FE80DCA;
	Fri, 25 Dec 2026 15:29:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fk6FEf2Ft_6k; Fri, 25 Dec 2026 15:29:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9058380DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212596;
	b=GAd6BEB7w9UtxuJ+JmAgcTIq4u8XAbTLTA2BjD/6HfGD0HiSoacI0NUsYq2ov2P1bpn6
	 2Lf4QkYe98Atv5pmbk8ZFpeJQmKN+OKtpnekqMMkOF/dWbUp8loU7HMEN2NBBedn5p+f5
	 UP8X/m4CEHkFlj9HcM5F2Ls7x6h4UL2sDmpQiGK2rWNWA0K5n8eKZBNWEYDj1EwL02IB+
	 ckctePw1xqoS6fIY5g+6TL3yZKXiIuqD3BWn1YUIoQ2LOPMvtbkwdNUJYpabOnLSF5WWf
	 Lvy3kLQTfNzE/UrJESt3sQHSbslT86ooEUWXIHDGm46IoK2RG/HJOk6P5Dd5/Iu2XBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JAlQsylXgCmbDvibswdEtyps+US+uLfxe5fpRrLjf6o=;
	b=S0H688X0a6eeLXHc3Df337GU/o6wz5Z3t1nSb58k07XhT0QdvixH/kWe0t4WwAR/1hQM
	 ZKVKVl61xJboRqeF5zXLK7eVljWP+tt418ASUqoObRtafZ3Yl7FGBY5F+RYOb/JYlQr36
	 /y+eieI4KhemWjcJKFA1o2cWBunnJm4NVz0U4xOVu8ayJhqFbau4pltlIhXEAhMcZ3btm
	 mEWNg90nuKbY+QkYBmCbpCdSfNWsaVMCqOny/AHdq7xJ4lm62pR8ZZM5YvUw/fVNy9rvU
	 2klZ6z5b1Lj1P4knKTL7ismlRnGU+3kkTTlC8tZNXtczOT+96Z0DesD0rJ+o33l9pnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212596;
	bh=JAlQsylXgCmbDvibswdEtyps+US+uLfxe5fpRrLjf6o=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=i/pAA6TNdD0XS+a9aaMXrfumC86RIyXHnC+fSQG86AF/acjPwOSUtmmXxZxmrspfa
	 pZlXdkAlkZENPmZKeZEpeOFrwXxTZOnjxEPWzFS83wXpgEjMTtX8dqS2ztjfn//YQq
	 CSzr75r+vBYfIeW+7mKmr/RH70XBvnAGHI7F9OMVX9T29ucOUYD57ihtdBEG0wTLaH
	 w6C3bgCPcyToXnf8MMVd9+f8afhXeHdRnH7ZIM2Qaq7PvZ+bXP6aTG/7H5tDJpNObV
	 x7iRx3lLVtQsDfj5lShA4pgo1Pzi9wc/cHnwTvCra6qJF9/VflFz+12pWUs2Af+0Wq
	 Zxc69tjKYS8Og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9058380DE1;
	Fri, 25 Dec 2026 15:29:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ADA336C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:29:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A02F36062A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:29:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nIhQLDIOE7qg for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:29:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B688C605D6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B688C605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:29:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 544A8C0D634;
 Fri, 25 Dec 2026 15:29:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3FC2B602EC;
 Fri, 25 Dec 2026 15:29:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CC58C11550051; Fri, 25 Dec 2026 16:29:49 +0100 (CET)
Date: Fri, 25 Dec 2026 16:29:49 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Message-ID: <ay6L6cjGijJmyDxZ@windsurf>
References: <20261218094540.2220024-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218094540.2220024-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-pymupdf: fix build with SWIG
 4.5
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

On Fri, Dec 18, 2026 at 10:45:40AM +0100, Yegor Yefremov via buildroot wrote:
> The classic implementation of PyMuPDF, which is the one we build, uses
> Python 2 C API functions in its SWIG interface files, which only
> worked thanks to compatibility macros in the SWIG generated code. SWIG
> 4.5.0 removed them, so the build fails:
> 
>   fitz_old.i.c:7315:16: error: implicit declaration of function 'PyString_FromString'; did you mean 'PyLong_FromString'? [-Wimplicit-function-declaration]
>   fitz_old.i.c:7601:28: error: implicit declaration of function 'PyInt_AsLong'; did you mean 'PyLong_AsLong'? [-Wimplicit-function-declaration]
>   fitz_old.i.c:9531:30: error: implicit declaration of function 'PyString_AsString' [-Wimplicit-function-declaration]
> 
> In addition, since SWIG 4.4.0 the %init code ends up in the int
> returning exec function of the multi-phase module initialization,
> where "return NULL" fails:
> 
>   fitz_old.i.c:36486:12: error: returning 'void *' from a function with return type 'int' makes integer from pointer without a cast [-Wint-conversion]
> 
> Add a patch that uses the Python 3 functions these macros mapped to,
> and returns -1 from the %init code with SWIG >= 4.4.0. It is not
> upstreamable, as the classic implementation is no longer part of
> upstream releases since 1.24.2.
> 
> This issue has been present since commit f8a1acdb6c30 ("package/swig:
> bump version to 4.5.1"), which updated SWIG from 4.1.1. It therefore
> affects 2026.11 and later.
> 
> Fixes:
> https://autobuild.buildroot.org/results/912d36a26374de494646c86caa3f3cf54f473d7b
> 
> Fixes: f8a1acdb6c300b32c4b29a9b41e9cafbd1389962 ("package/swig: bump version to 4.5.1")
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
