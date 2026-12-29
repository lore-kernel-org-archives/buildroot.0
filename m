Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB25606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Acyi64Yj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A72E280619;
	Tue, 29 Dec 2026 11:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p0ArImvT7BWE; Tue, 29 Dec 2026 11:07:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C41AC8064A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542420;
	b=bwdOSFFdfbjGiGB5uYrt1ffw1KKS3KnU6ZDE7WEByuGOPgEKJi99EhxCU3fqRV9GHJ+g
	 iIodTbSy1SMlOJk+R6FbfO90Ozrl3/ru1hrBnne5dLmgZHwxG2+EwjIM9BgRBuyB1YHJz
	 SWOokZIea+ZCcVeZBxPWbALA8VNcw47Yis3kvzjaXKPtAvlFEbGqtAK1tMDoM/wTOhTjj
	 4MYiwYANISV9C8VQAXAes3elBi0Dmw6KB/BOR3/5yAmrytWoCs6iGPQKWHcHb2mX675xL
	 YT4Lh61QfeuTPCUyrc9ugSf+FEfDTylNY/1/H0kaxHWKDp51r4J/28gkhCBzr+tUQ1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=d5VqtY3gEkKty/kiMucinRDTp0uobelEkC97LWPjsds=;
	b=B2e5IKFzmEB2SWYCOajW6VnONigbvMGbyvDKVSv3tJJg5eRdgtX34dH+V4cOpQDPLCXK
	 aqCGA0NlB4zN6dOtn/tkkGYJiabJOOs5hWIN5HNA93GS39xH8d4+btFibJ6g2AJHb7P27
	 /+LYzM0v+9kBUSrrqdb4mLqrv3CrOONHUKfthkW7o7A8S67mHsFWPmSQ21yzrp98OQVMc
	 hMblNYlHfxxeYuoaya0cNjGqqiDHh8T2hH6iuZjAYp+jjlJ+RgQD/1B29569WQ1aLFjkq
	 mC/zvoirobf9rwRQzvvPtjwGbKK/3TBtN0EbV1lqE1XFiO5M9aqIu3u938FM47NonpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542420;
	bh=d5VqtY3gEkKty/kiMucinRDTp0uobelEkC97LWPjsds=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Acyi64Yjci6KKcWjRV0/yrdYeYnL8TmUSp7CM772pfZY0bN5lXO+mAt2HiC+au9Zr
	 inwsTQehYbj9lcv/J4mL+RMrZZOVY4aHvnsglGCwUEyXtoPFNPBpmpGa/6ti09R8vd
	 EwGUInkKHb1oXMXDwyINRg8rRQSIXoX8ct+u6Xuyvb+/7I3vczdG23433YKIThmm91
	 3MpJCDloBzADZhe3FE8Pke5F0Di5FR1/lvnbK+N09vKI0FqLo8FeAzOjwmlH2e/b3l
	 dUd6DtiaWBBwt0mHd70FHKEiN6495aBFgsfq5rg4W4/oFhvkT1pCsngb62v444+Qwq
	 o9sVsy5Sd/mKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C41AC8064A;
	Tue, 29 Dec 2026 11:07:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66FF69D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:06:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 58F1340312
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:06:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X2rKpn5KOzhY for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:06:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5AB6B402D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AB6B402D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:06:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 75CD7C16033;
 Tue, 29 Dec 2026 11:06:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 208C760772;
 Tue, 29 Dec 2026 11:06:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2D35311550051; Tue, 29 Dec 2026 12:06:54 +0100 (CET)
Date: Tue, 29 Dec 2026 12:06:54 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Alex Michel <alex.michel@wiedemann-group.com>
Message-ID: <azOUEZu6UJYQYRQp@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 15/16] package/libzenoh-pico: fix debug build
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:39:44AM +0100, Giulio Benetti wrote:
> With BR2_ENABLE_RUNTIME_DEBUG, zenoh-pico is built as a CMake Debug
> build, which uses -Werror on Unix. Since patch 0001 drops the -O0
> upstream forces for such builds, GCC then reports a false positive,

What says it's a false positive?

> turned into an error:
> 
>   src/collections/string.c:208:5: error: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Werror=stringop-truncation]
> 
> Add a patch that drops -Werror.
> 
> Fixes:
> https://autobuild.buildroot.org/results/8aa8ed3ffc547ced61f662709c4bdf2c14a6b0e7
> 
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Since when is this problem happening?

> diff --git a/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch b/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch
> new file mode 100644
> index 0000000000..d46954fd5a
> --- /dev/null
> +++ b/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch
> @@ -0,0 +1,34 @@
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Tue, 22 Dec 2026 00:40:05 +0100
> +Subject: [PATCH] CMakeLists.txt: don't use -Werror
> +
> +Debug builds on Unix use -Werror, which turns any new warning from a
> +newer compiler, or from a different optimization level, into a build
> +failure. For example, building with optimization (see the previous
> +patch) makes GCC report a false positive:
> +
> +  src/collections/string.c:208:5: error: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Werror=stringop-truncation]
> +
> +Drop -Werror, so that warnings remain warnings.
> +
> +Upstream: N/A, Buildroot specific, upstream builds debug at -O0

Since the patch is not upstreamable can we instead pass -Wno-error in
CMAKE_CXX_CFLAGS or something similar?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
