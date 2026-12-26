Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9267D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=csBQRdIa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 650CE4052E;
	Sat, 26 Dec 2026 20:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w6zJ0_RcTwgJ; Sat, 26 Dec 2026 20:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8882440550
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318725;
	b=GKjWB017JRWgtKAqCpFH9PbdPS52Y8TNRkHCcZ64dtwwsriX3IlwdolZydZXx06hjDSn
	 Uyl6Z5YcOhxFAQu1+RKPgFJZVKoVkY3UTyvXku/pMR3SuC+eBGDp1Ln1mx/wOVbIY7Q02
	 x6hnfZKQdAPiv0SKWT/4xc+Y4tUTt5McVwrXZT1DjKBKIeBklshxU6hJZ4/VzSq1X9Gzf
	 bBQrKpOnwh3566tYh5s8q3kaEU11Kf2N8ShLLKaBEKImqM9+MLhPuQu/jBdPSPR0iARHk
	 I1jsZOO3wTnmV/G1swzIPsAJAecXUn6HGRrcQNNH0PRb8Oxz7qtfEx0i+GJa4TBr54A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W+5pxR3R1/MztI3jageTxfFXnTjmuuao2LcI4Z0DpY4=;
	b=Ematnhlb/PVSd4lbQ8j29MY4PTLiEi5ey7gG6fZI6/J0FlXuttav9i7qIg1E5KzxY7+c
	 NqYVT/o/MAslljs+LEbn40z8WPWFfyMwom/wBFGpijlj6UXePFTMIdlqZtwvDl1iDhyYN
	 Qi2M5E07PkTj6AIkqIuyIkE2Ll5rEUR5qV5D2Sr1R5ToL8BirL8p+LfQ2D1dpOEteIdjh
	 x1tmhx/zTziIsGNu3/2rZww3Z7GylJiFrYGxJ93o20vj1LhXuAGTESxX4dNN6nzCTM0fK
	 1AJw245aBWmcdfM4tzeMAO91e3L/T0E5N2OoZoo6GbcJ5EbJ1wdNxRz3RpLy4HJRa0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318725;
	bh=W+5pxR3R1/MztI3jageTxfFXnTjmuuao2LcI4Z0DpY4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=csBQRdIa2Dqwgd/P9pSed14gqPVi8tn/FJGRnugUyjVigOGuMiXOiFL+hOgtmtOSl
	 00iSl6vdB1uhJbKEsFyZSBS8JKQoHwdXvD54//apryygGJTm8UBHBCDTWFqM5p8Acs
	 kNEuV4J4JTzKHmm3SOKVfPaRUivNYzlrHHrbOl1INrw+F3mSwuPQOxbb08X1x5HGUS
	 1+Z07LnGfIWK/MDhprR3KcZZmxWyV7f9xiCZdYEYgkMMrgKxmV1tcF/LOByDNtx0Kp
	 xungyh1MXHk2m8mcgVU/7i5b24IWi9BD1wg9uJoP3Dmadt/qRno1xzM3Fz6V1UQo+8
	 k8yHts8TISa8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8882440550;
	Sat, 26 Dec 2026 20:58:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B212AD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF6E9605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyvqkJy6auKC for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CCCC5605D2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CCCC5605D2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3CCAF1A1C4E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C295608A6;
 Sat, 26 Dec 2026 20:58:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3D5F811550051; Sat, 26 Dec 2026 21:58:39 +0100 (CET)
Date: Sat, 26 Dec 2026 21:58:38 +0100
To: Markus Mayer <markus.mayer@broadcom.com>
Cc: Buildroot Mailing List <buildroot@buildroot.org>
Message-ID: <azAqYaAvqhb-oR-B@windsurf>
References: <20261211215923.4098428-1-markus.mayer@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211215923.4098428-1-markus.mayer@broadcom.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: only pass
 BUILD_BPF_SKEL=0 to kernels that honor it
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

On Fri, Dec 11, 2026 at 02:59:23PM -0700, Markus Mayer via buildroot wrote:
> Commit d2f3cd8cbe33 ("package/linux-tools: perf: explicitly disable BPF
> skeletons") unconditionally passes BUILD_BPF_SKEL=0 to perf. This only
> works for kernels where tools/perf/Makefile.config has "ifndef
> BUILD_BPF_SKEL" and BUILD_BPF_SKEL defaults to 1 (6.7 and newer). Older
> kernels use "ifdef BUILD_BPF_SKEL", so any value, including 0, enables
> the skeletons instead of disabling them. This means the patch meant to
> disable BPF skeletons has the opposite effect.
> 
> With the skeletons enabled and a host clang >= 12.0.1 in the PATH, perf
> builds the bpftool bootstrap, which passes CC=$(HOSTCC) unquoted to
> libbpf's make. Since HOSTCC contains extra flags (-isystem, -L,
> -Wl,-rpath,...), these get parsed as make options and the build fails:
> 
>   make: invalid option -- 'y'
>   Usage: make [options] [target] ...
>   make[4]: *** [.../bpf_skel/.tmp/bootstrap/libbpf/libbpf.a] Error 2
> 
> Without a suitable clang, perf instead stops with "clang too old/not
> installed. Please install recent clang to build with BUILD_BPF_SKEL".
> 
> To fix this, only pass BUILD_BPF_SKEL=0 when the kernel's
> Makefile.config contains the "ifndef" form. Kernels using the "ifdef"
> form do not build the skeletons by default, so they need no flag.
> 
> Fixes: d2f3cd8cbe33 package/linux-tools: perf: explicitly disable BPF skeletons
> 
> Signed-off-by: Markus Mayer <markus.mayer@broadcom.com>

Thanks a lot, but there was an earlier patch from Yegor doing the same
thing:

  https://patchwork.buildroot.org/project/buildroot/patch/20261211215923.4098428-1-markus.mayer@broadcom.com/

I have now applied Yegor's patch and marked yours as Not Applicable.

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
