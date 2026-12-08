Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC711606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YUshGg/A
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9AEB60AAD;
	Tue,  8 Dec 2026 20:13:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LUtHyCBkhznx; Tue,  8 Dec 2026 20:13:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF2AE6088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796760781;
	b=jSL6kkVQPWS8BT1V4u11gLJQkA0WdugtfBs77uR+CgF8EuxXmSmETUYwCRSTpwwnzpWe
	 +cLzFtNkxqfGRqsPGcIxewLtvtUBeI6DyBv6ZpU9R31kC188NCdbX1umOxWx1xExWpGQ0
	 uWzmAuvdenehPV/mr67D4u6l44fUsHg99V1C+NK5sf0aWVNeJgdNjiEoMm/jxJHaGW1J/
	 XdExpvC9/7JNkAWZFcjm0TXeq808R9ke/CHl71PCnI0AvbbCrMUl028rarjyzuxrTyIeS
	 NvSzqKGzcI+f7eCY0jZU1U7f26tit99zdcIz2QGy5Y0Yjtp5TXnrgooCSUPoGu+Jp5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796760781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=HCrZkyNFPgrm+4Cj5aDGxaNeDLJJ4V3gV9bFUO7n5x8=;
	b=j3YcGamT4FP67gs9ykysg5oiESj2ab4xN7Z6/Mg5sd1CQCVPjCCq2hJiC6AqbpIyf/Zl
	 ZqrAaytB/o7Jxl2QpBJVUD73kILOBdn6SPACyKGX/mkEXyOl9P4Q8F6/6Job+GxZrlz2N
	 wXvCfMF14T/21+gLFvxt5RQnDMhf9Zn8XOyBurFqS6gJozwzYMFdwvoM4sqQlcAfGkP2z
	 JTRDEunrdnWhO1wx2QQ9EjZv8kwrXDxSxLbFn7G4kPETZ0x8Mx7NlnCnF7nssoFASgbJH
	 3MqGnlP9WvbN1wEQ1gGYcs8ES0ajOg8tZCDeFA2Ms1TwDAHZtIPlL+jXf6XrxboIY0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796760781;
	bh=HCrZkyNFPgrm+4Cj5aDGxaNeDLJJ4V3gV9bFUO7n5x8=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=YUshGg/AwHrspBQUsmrJx6/DVv3d8XDnCE7ej15O5FhQZcYsWr2im4grK0GuEZAQT
	 HQJBLkcaNqTvwFDx+zkLioT19XoBXc4eh0Q/jk7Ev0BEzrQdM91zuAH74BdkvciYd2
	 92jUWVcfJLEExtm8THqHOTYl8xexsg/gK/VtWWqCv4rjh6iIRsa/3cZowk4JTgXWOp
	 L4Fx9zv+DU/Mpb3+Z23s52mbv/OHmekSTQRTxYs4iPFSIIRROVEuBWCrmEORmHIZE6
	 AeBGCqN9FXbVuXw8PIsm91mZKqwWh8RmFof8ikoD91NabHa+1FsqzoeP6bYIdKCXNu
	 YCJmK+usI+SKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF2AE6088B;
	Tue,  8 Dec 2026 20:13:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E09DC36A
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:12:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C6C9980DEA
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:12:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qz72KzRsbxLZ for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:12:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A05FD80DE5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A05FD80DE5
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:12:56 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A12462C85389;
 Tue, 08 Dec 2026 21:12:54 +0100 (CET)
Message-ID: <0eeb27bb-33cc-42a9-847a-5a199e19ad87@bubu1.eu>
Date: Tue, 8 Dec 2026 21:12:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org,
 Michael Nosthoff <buildroot@heine.tech>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261122221014.3945599-1-bernd@kuhls.net>
 <20261122221014.3945599-2-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261122221014.3945599-2-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 01/20] package/boost: program_options needs
 container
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd, Michael, Thomas,

On 11/22/26 23:09, Bernd Kuhls wrote:
> From: Michael Nosthoff <buildroot@heine.tech>
> 
> As of Boost 1.83.0 which is currently in Buildroot, there is no
> visible impact if this dependency is missing, but as we're about to
> bump to 1.92.0 this missed dependency would be causing
> problems. 

This was very unclear in the commit message, so I spent some time 
digging. I'm not entirely sure we should apply this though. There's a 
pretty straightforward alternative, but from a maintenance perspective 
we'd have to report this upstream somehow, so the situation could 
eventually be improved.

What's going on:

boost x.y added inter-library dependency data but doesn't distinguish 
between header-only and link time dependencies. The actual dependency 
that this patch touches is program_options -> lexical_cast (a header 
only library) -> container (but using it as a header-only lib). (This 
header-only dependency was already there in the version we currently 
have, just not encoded into boosts build system at that version.)

So there's no real symbol dependency on anything from 'container' but 
boosts build system still forces this dependency. It gets pulled into 
the build and into the linking stage, so even at runtime this dependency 
is now present (DT_NEEDED) even though it's never used.

This is annoying because I think it's the cause for most of the new 
selects this series adds, in that they are all bogus deps that just add 
build time and to roofs size without ever being actually needed.

So an alternative to this patch is actually carrying the following local 
dependency override patch:

    --- a/libs/lexical_cast/build.jam
    +++ b/libs/lexical_cast/build.jam
    @@ -7,7 +7,6 @@

     constant boost_dependencies :
         /boost/config//boost_config
    -    /boost/container//boost_container
         /boost/core//boost_core
         /boost/throw_exception//boost_throw_exception ;

Actually maintaining that for the future will probably be annoying 
though. :-/

Thoughts about this? I think I'd conceptually prefer that over adding 
bogus runtime + build time dependencies. Does anyone want to take this 
to boost upstream?

 > [...]

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
