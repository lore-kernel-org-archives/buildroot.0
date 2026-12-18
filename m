Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6089606A32E
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UhGJaENM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B838E8227A;
	Fri, 18 Dec 2026 17:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kIOCdq5PIBQh; Fri, 18 Dec 2026 17:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D35F18227C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797615830;
	b=a7/7xTyK8GtopUOoOuGPpJ7Byi5Q3GWSO+dn7IzAh1qq0aHy/2AuyjIaxZ4XucoOXLEw
	 dWzOYFshKsGi18pgOWfRAX149gLU7aOAq6DzdJzFs53xiZKFnBrrUY4Ux9/vrMxbst2qC
	 i5uTHsTEiSQGh5vM1lZ/IhrAkd6z2caWuwkCs22pOzpLo2qP5yMIy+KhzwL/yfop64QdU
	 dnEQnr7l8rmmtSRJNcPFYBmzgKTZSvdaEA7u4q0QrlUEZcmi7VZwMmknDRRH2JsKmnWhl
	 xdq73ok7V5pAGL9YeSo3h+AJ3R5OzGSSN4vbUEjwEbge+SnbTzCCZbIfqmqmdkf+FNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=7glKwYL5izzBPhUa1Ll6KoD+wyYGUMCXnFHs+cYILHo=;
	b=KvDuBR5KmajY7XnlzRU3lzQAAQphhbFnnhXOIRaVki0cHm2R3Xfg7aTY+cY2tQaHifFj
	 cMIuP/hQmDTcgD4LEv1stn3utfJdN+jJcqUi2rsr3YuKS1q28emQ9iD5lrWC/9XDUFobG
	 +7cZ9WgyoApGyAPX0aW5iYb3QgSXGHii9EHU35uuKiCxr/iV1vxx2uYwF3ciEJ902/LW0
	 hiMm3Ca+b1iS9XeWg1oofFGojPfame4JcOAsVjCqjfwR//25aLSiU/qsGQ5GH6wq+C9Wp
	 eMl/q38FSc/IHmCxF+lGfEdJukQ/5xDDb62B6DwhSi6hyZX7fSmlukXOgbH+y7M3bPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797615830;
	bh=7glKwYL5izzBPhUa1Ll6KoD+wyYGUMCXnFHs+cYILHo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UhGJaENM31Ov2aQPs+yMCvZ8y/TmznLBlEnqg+YEN4vLqbWXAZDoJ08oh4QVAnapg
	 6d02tX2xyl8E7v/boi+Kr4UzuKrDDCiVIu5klo800xjnrPd0lj/GnWTgandTBSTB38
	 pBHk05oe+nGDzfyq9OgiDSV/yv+fGRiWg22f6JABWnPhMwG201+mMhyciijsAU+Tv+
	 1TKL506Cdkc/3Qn+0ahrsJwK40UHsrbgLMBzzTZQEg1HrJgviSnQZG/OREM+3BUT6E
	 yyuElqq+t2mHpjUQ0r0cAlGRPzsdmV0w85PQwamzDTeOjQvqxm6u3Bo1NsGyAgyaB2
	 7CDRZ+ruifK/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D35F18227C;
	Fri, 18 Dec 2026 17:43:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F1C99169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:43:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D6B5440128
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U57h2e25jksF for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E306A40097
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E306A40097
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:43:47 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 10D142C8581E;
 Fri, 18 Dec 2026 18:43:45 +0100 (CET)
Message-ID: <54e47266-c597-405a-8c3b-9b0fc34bd265@bubu1.eu>
Date: Fri, 18 Dec 2026 18:43:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Michael Nosthoff <buildroot@heine.tech>, buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 James Hilliard <james.hilliard1@gmail.com>, Simon Dawson
 <spdawson@gmail.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261215155757.737658-1-buildroot@heine.tech>
 <20261215155757.737658-4-buildroot@heine.tech>
Content-Language: en-US
In-Reply-To: <20261215155757.737658-4-buildroot@heine.tech>
Subject: Re: [Buildroot] [PATCH 4/6] package/boost: bump to 1.93.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

this is getting annoyingly big. But all of this needs to live in the 
same patch, so no way around it, I guess.

On 12/15/26 16:57, Michael Nosthoff via buildroot wrote:
> Release notes:
> https://www.boost.org/releases/1.93.0/
> 
> Update the minimum language and compiler requirements:
> 
> - C++11: GCC 4.8 for components that require C++11.
>           Charconv, Locale, and Nowide require GCC 5.
> - C++14: Graph requires GCC 5.
> - C++17: Math requires GCC 9.
> - C++20: Cobalt requires GCC 11.
> 
> Propagate these requirements to component selectors and consumers.

I merged 
https://gitlab.com/buildroot.org/buildroot/-/commit/0d60b9c07efdb7e897dd626f91952aa3e11cadd7 
now, so I think it needs to be rebased for that.

> Pass the required language mode to B2 when the compiler default is
> too old, so selected libraries are not silently skipped. Use B2's
> default ISO dialect and preserve the compiler default for
> C++03-compatible selections.
> 
> Add new dependencies (partly due to the Boost build system rework):
> DateTime, Contract, Fiber, Process and Test need Exception;
> Graph, Iostreams and Math need Random;
> JSON and Locale need Charconv;
> Locale and Serialization need Thread;
> GraphParallel needs Filesystem and Graph;
> MPI and Python need Graph;
> Log and Wave need Serialization;
> Thread needs Atomic, Container, DateTime and Exception.
> Cobalt needs Container, Context and DateTime.
> 
> Container is now header-only and installs a CMake target. System
> also changed its fallback to an installable CMake target.

I remember this being part of the discussion you posted last time, but 
can you explain again what this means for us?

> Drop
> upstreamed patches.
> 
> Add patches fixing various build errors.
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> Assisted-by: Github Copilot
> ---
I got a test failure in the boost python test earlier, but I also did 
some rebased and hopping around branches, so this is potentially an 
artifact on my side, but maybe you can see what's going wrong?

   CMake Error at 
/home/bubu/projects/oss/buildroot/test-out/TestBoostPython/host/arm-buildroot-linux-gnueabihf/sysroot/usr/lib/cmake/Boost-1.93.0/BoostConfig.cmake:126 
(find_package):
     Could not find a package configuration file provided by
     "boost_unit_test_framework" (requested version 1.93.0) with any of the
     following names:

       boost_unit_test_framework.cps
       boost_unit_test_frameworkConfig.cmake
       boost_unit_test_framework-config.cmake

     Add the installation prefix of "boost_unit_test_framework" to
     CMAKE_PREFIX_PATH or set "boost_unit_test_framework_DIR" to a directory
     containing one of the above files.  If "boost_unit_test_framework" 
provides
     a separate development package or SDK, be sure it has been installed.
   Call Stack (most recent call first):
  
/home/bubu/projects/oss/buildroot/test-out/TestBoostPython/host/arm-buildroot-linux-gnueabihf/sysroot/usr/lib/cmake/Boost-1.93.0/BoostConfig.cmake:379 
(boost_find_component)
     CMakeLists.txt:100 (find_package)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
