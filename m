Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25025606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hxdihpAP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFF3E605FA;
	Sat, 26 Dec 2026 23:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pl6GnFqYE_qh; Sat, 26 Dec 2026 23:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E983C60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798326174;
	b=tW4uuMZJhSCCWh4AJcPaG23UcONcmJ7sdZFdr4CGzQqwaXqQYzOsQzZLHq8ZOvSP+rhV
	 OstdG4vOBrfF+zHnPriKQKuhUG287JCqh4fnVfO+oCgCHpxy/ggby/EjFA/+9RX1tFlC8
	 WJLTShI0E2P8z1sSJQvKhZx8zBsOuNbMRkTD2tquubwmpfYvxr1QJdtleuI1A8xs/+1Z3
	 3gwWKFQug6fylT4EIj3xctfwU8RN23++oaJzdZTbuLQcUG3TU6FRaTEDfuEFxK6K/e/dl
	 SQuopXIeXiR1qBTf1u28Z54XMz3Hw14ewyhxZA0owIJ0kao1wx2dqx1sG46Tc1ex0Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798326174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EldfwGU4Z1xv5Az5rl19RMzS6e2OjPcWeUsMqkyET0s=;
	b=RCifpQQyJJ4Y46NEEYfpLtckXbD53CoLqy6XdR5nkv2C88SfaE+D2pYJ8Dnfz5ldn0c7
	 7Zd+5niwuRJnSJfbzt3Fr1+sd95IFCVMg0YJ8VHnDf870GPCDftPSXhSbwBX9MxCOrZrs
	 V7E//elpiHQQuqcha6QDyL/MMcPLyFzutvwtlIiksKubQJh1qZr9BiLVrJ+jXQVTuAbP4
	 Ree6IrUPbO3HMni66cAwe3ZYpjlslxvqa0jXb3l5jd+vZL0bNA2d6vZohIZqRuF03GkEA
	 HrQ3NcLAygaIV3ri7JuxIG07Hf1omB5Yivs1AdrmLHMs8uo+XJ+pf44HY0zDic81iaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798326174;
	bh=EldfwGU4Z1xv5Az5rl19RMzS6e2OjPcWeUsMqkyET0s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hxdihpAPG5MR9NMjmtIrhVLjSg8a+kz+E/PsK975zLkHu8ssb6CPNziEHzBj21Wzn
	 1AwUy/JCR/mtV3eWWT2adfSeCGGkLc6zV72To9uF21AQ+5323umGN7nmZoAZ0h6l3N
	 XOEC67A9gvn50640A3tJYiM+fFETo1aaxABhjA951iWix7WJQRo+Dyte/Mhax5fDyG
	 DZUq1xLw7a58i2N1EeqAiS6xXWSswD8K2lz+t9vC+gYZ7ve0o7w2AeamYdrzdHQni/
	 /dBOSXeSE1I73EiaEs4bpDCOsyDk/hJpbZajCOM7Bvz6eqksGTb6UWvMbwFrYKAjXu
	 6dSC1r+YY+ptA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E983C60600;
	Sat, 26 Dec 2026 23:02:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8799543
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:02:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7979E80BE9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:02:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nAQkSeqsyHLm for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 99A3780BDF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 99A3780BDF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:02:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 151821A1C4F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:02:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D84EE608A6;
 Sat, 26 Dec 2026 23:02:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EDDEE11550051; Sun, 27 Dec 2026 00:02:47 +0100 (CET)
Date: Sun, 27 Dec 2026 00:02:47 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azBHkSTq-O9IEU64@windsurf>
References: <20261210152959.3848422-1-giulio.benetti@benettiengineering.com>
 <20261210153702.93862-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210153702.93862-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/resiprocate: fix configure crash
 with CMake 3.25.0/3.25.1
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

On Thu, Dec 10, 2026 at 04:37:02PM +0100, Giulio Benetti wrote:
> Since commit 79adde0180 ("package/resiprocate: bump version to 1.13.2"),
> resiprocate is built with CMake and we preset
> HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE=0, because the
> check_c_source_runs() test for CLOCK_MONOTONIC can't be run when
> cross-compiling.
> 
> With CMake 3.25.0 and 3.25.1 (3.25.1 is the version of Debian 12 and of
> the Buildroot reference Docker image), configure then crashes:
> 
>   -- Performing Test HAVE_CLOCK_GETTIME_MONOTONIC
>   Segmentation fault (core dumped)
>   make: *** [package/pkg-generic.mk:263: [...]/build/resiprocate-1.14.0/.stamp_configured] Error 139
> 
> The root cause is CMake bug #24295 [1]. In 3.25, check_c_source_runs()
> calls try_run() with the new keyword-dispatched signature
> (SOURCE_FROM_VAR), which has no source file argument, but when
> cross-compiling try_run() still dereferences that argument. The bogus
> value is only read to write the help text of the try_run() cache
> variables that must be set by hand, i.e. when one of them is missing.
> check_c_source_runs() passes RUN_OUTPUT_VARIABLE, so besides
> HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE CMake also expects
> HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE__TRYRUN_OUTPUT, which we don't
> set, and it crashes. CMake fixed it in 3.25.2 with commit 2f85ec0a37d1
> ("try_run: Avoid crash in keyword-dispatched signature when
> cross-compiling") [2].
> 
> Preset the output variable too (the test program prints nothing), like
> package/clamav and package/mariadb already do for their try_run()
> checks: then no try_run() variable is missing and the crashing code
> isn't reached. Requiring a newer host CMake instead would rebuild
> host-cmake on many hosts that don't have the bug.
> 
> No autobuilder has reported this: their resiprocate failures since
> 79adde0180 are only the missing .git directory and missing sox ones,
> so presumably none of them runs CMake 3.25.0 or 3.25.1. It shows up
> when building in utils/docker-run, and on Debian 12 hosts.
> 
> Fixes: 79adde0180 ("package/resiprocate: bump version to 1.13.2")
> 
> [1] https://gitlab.kitware.com/cmake/cmake/-/issues/24295
> [2] https://gitlab.kitware.com/cmake/cmake/-/commit/2f85ec0a37d1ad75956dd81016a8c7ab90ff845b
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
