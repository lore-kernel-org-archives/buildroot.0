Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B50606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JMLOhQVY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64D8760601;
	Fri, 25 Dec 2026 16:17:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ya7z8_QWAQ3L; Fri, 25 Dec 2026 16:17:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 81F3760626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215448;
	b=BEWhfSybn8nWHoAeWTfK+UoRn2trQwA8y9FgzeIr4LC82KHvxG2WVUVF+ZcXlacBUv4q
	 Vy1a30z8hKADw14ryq6Y/GKflK8n7o019bZYCyIXqQd8lrpWcQSiKqOy4Tl21s1WCi1pm
	 e35aRt0ubu2cEUdRIHbw7quGogya6HM65lyNk8vCFrrpqnsiDcyyE3TxAWjH4AtikFj5P
	 r4lirAtK0XwG3NyE8XTeQR4Juve6IkbOH2ni30q2F3lzV52bUdq9aZHkmkxu6Yxbg0RQ+
	 O+UXwMjoNLXioWYm0mrYbzM0lkHz/tF5x6qMtBPTKjEnRMX8eHo37PE+Y7puspcvG4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=b6aKKRIsjnXv9p40oinExdxByL+/WclX/CENHglT2YY=;
	b=Sp0I4UhqE5zZrc0k6JQR0Y+DhOroz/elu1yc9DOXTWODJ1U02t1q4+HCcmJI3FLPrAlB
	 6m6Q2nd3+hZiug9dXGZ3/IrPThWLB5aFBZvgJrqlQwPDkAWYy4PE1mHY4A24AyeIul9RS
	 9f4LIMG7/fN7WWI6Otr1zJY2UbWlH0N3BxAmUxPYfoGylD5i0c3VHYmDgmHDdL83wrzZ8
	 FfNUBpmgLGWAt1N9EVdU8Lb/TJhtdk69xzBeI9QTd9a+DTy1NnnOjJEJSfnKLVyW7eI1e
	 c2avzCJorKXgLO11sRX1VfEVP1DObsD/ejggZJpI2zpMIkls5y3w4+I20XZt0bNCOoQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215448;
	bh=b6aKKRIsjnXv9p40oinExdxByL+/WclX/CENHglT2YY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JMLOhQVYIHl6Eqb/xnGhaSs2lb+1AdXrR+Ul2RcSByi606K2CZoLgZjGLQsbHfG//
	 nxkYMxCpWKmR/ZS5crjzVl1IIOu8m4ecECVGEA5HDnI/LFZ/sBBQPNJtEripXGayXJ
	 1sfu29fXHX8Mg3g6oGu4UUjSjEn/7i0vC5JFezb0JJ7hXz3UrAiZYh+vwly2gL/jER
	 46UrSOqbrvAOaOHlgdRwpJ1u32+c2u7cz0CGds+QXen0UeaJfxDqJgb/uJ1astNir5
	 5lgiR86yXXoIVTOEaJo5kU230GBPQPx2jZ2i5FWZpbv0O8aJCerhmdPZv1pJuFRJSq
	 v2tNyMNGdvswA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81F3760626;
	Fri, 25 Dec 2026 16:17:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7D8E22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:17:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9D6C960626
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:17:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ybc-Jh5VNyrm for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:17:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC80960601
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC80960601
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:17:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B06454E41ABA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:17:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 854F7602EC;
 Fri, 25 Dec 2026 16:17:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DBDDF11550051; Fri, 25 Dec 2026 17:17:22 +0100 (CET)
Date: Fri, 25 Dec 2026 17:17:21 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6Wr3_TeHKSzKU3@windsurf>
References: <ayxhpqfN68n5IXRe@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayxhpqfN68n5IXRe@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: strip host build
 paths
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

Hello,

On Thu, Dec 24, 2026 at 08:04:54AM +0800, Jeffy Chen wrote:
> tools/perf/Build (since Linux 4.6, commit 84cfac7f05e1) passes
> -DDOCDIR="BUILD_STR($(srcdir_SQ)/Documentation)" when compiling
> builtin-report.o, and tools/perf/tests/Build (up to Linux 7.3) passes
> -DPYTHONPATH="BUILD_STR($(OUTPUT)python)" when compiling python-use.o.

So the tools/perf/tests/Build problem is already fixed upstream, but
not tools/perf/Build?

Would it be possible to fix the tools/perf/Build in upstream Linux?

I understand it would mean only newer kernel versions would exhibit
proper behavior, but I'm not sure how much we want...

> +define PERF_STRIP_HOST_PATHS
> +	$(Q)if [ -f $(LINUX_DIR)/tools/perf/Build ] && \
> +		grep -qF -- '-DDOCDIR="BUILD_STR($$(srcdir_SQ)/Documentation)"' \
> +			$(LINUX_DIR)/tools/perf/Build; then \
> +		$(SED) 's|-DDOCDIR="BUILD_STR([$$](srcdir_SQ)/Documentation)"|-DDOCDIR="BUILD_STR($$(tipdir_SQ))"|' \
> +			$(LINUX_DIR)/tools/perf/Build; \
> +	fi
> +	$(Q)if [ -f $(LINUX_DIR)/tools/perf/tests/Build ] && \
> +		grep -qF -- '-DPYTHONPATH="BUILD_STR($$(OUTPUT)python)"' \
> +			$(LINUX_DIR)/tools/perf/tests/Build; then \
> +		$(SED) 's|-DPYTHONPATH="BUILD_STR([$$](OUTPUT)python)"|-DPYTHONPATH="BUILD_STR()"|' \
> +			$(LINUX_DIR)/tools/perf/tests/Build; \
> +	fi
> +endef

... such complexity in Buildroot "just" to solve this situation.

Other Buildroot maintainers, feedback?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
