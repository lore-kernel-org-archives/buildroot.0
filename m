Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A08606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 00:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XRsKEo0H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4F3580E1E;
	Mon, 14 Dec 2026 00:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Yqd8THjYJDW; Mon, 14 Dec 2026 00:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29A7D80DC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797209603;
	b=DvPrSSXGt/IKvP5edf14/qUxhGccACZd5fwHkUn8D0IieNNjW78Dzm3Ojx8NsYoxJzIN
	 jet/U4GtkY1uOQGdM71MeeNb/c/hvVL7wvFO3Ze7kZuKOVw0X883cKr5dUjh8Lyt2fKoW
	 yN0+L6OTuzJmTY3lyhpQl8hBe1SbK6URsQ/2Hy605IerNXCO7/ZlOOs5UQwgj77LmbyOA
	 ZRWt+3yev364NesfZHq6m2xXYSfxKQ6tQi9427FYbUWoRbD7SV2FY+m1+SQQACR2KZBaB
	 jyx/5qSdFpf3NXkClqQsYNGyg45XtDdzwa2DA3ncVNIxm/C12mPrcdcvJrjYnq1yzBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=pIsM3ho6xPwHtvPefX98aYkY8NgDIIakgpl/V8La+6U=;
	b=OvGqwvhlv+XLNx5WNXNAf8oimgq3qAWqMrcUe6ntvPk5fT0j2wEm67NPvvmwPefaCtN5
	 2qviEOGEFP9xpZ/iIbWAU93aFDGK7SUENYD21q8zuR1mMfcc9pbS1WfKIc0Zozp2R5isF
	 S6RO75ApMrnmHh0ihou+UJKDFIE6Rr3LF0wxKgc3yPASU2CU/EOpkmc+xShl+zG57lwV3
	 /UGZL2vBZR6UlxK2KNnr8Wirmd3bqpcHf9e+s51tCYItd9RHc19obYwMzz4OW6TlPPLGw
	 qC53sYRq9kFwGA4/fB3z9sxflUNa5s0soUgVGSsXEK1HuIJZuM94PP+xm7CTClLIekA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797209603;
	bh=pIsM3ho6xPwHtvPefX98aYkY8NgDIIakgpl/V8La+6U=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=XRsKEo0HvqJCuK59bbjY6YHRw/v7dmNrA/OiOnO38Apm0XQwcOlYSTzBJo7MifUR8
	 KlCEg94vjEjcVzOmNlgGbZ7BWfut5l4Cai7eczPJfR82EBm0rIE68GaQPY3dKziYDP
	 sxMYi4eCgHY28lYEd0PwcYigm7SlBVnl02+8FjFMGSY/hV/Q/28Z47GOjAb0QKU8O/
	 3p57a53y838MdfELB413v+2sE9nbQtn+trhx+QG2wWIJ5RktJWmWirHBo+LZkltSpl
	 8ZVA5e2rb2JJfSGbkWLEFp+3rEcYfmAsCkqZCV2hJ+xA+DCuCPVEjB741QBuYPfYTM
	 QocTQP4SB1wlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29A7D80DC2;
	Mon, 14 Dec 2026 00:53:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B560762
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 00:53:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0C95E4008D
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 00:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYPbjiGwSv4Y for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 00:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C112840087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C112840087
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 00:53:19 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8CCEC2C850EA;
 Mon, 14 Dec 2026 01:53:17 +0100 (CET)
Message-ID: <3f0996b6-5482-4b10-9ea3-d526478141ec@bubu1.eu>
Date: Mon, 14 Dec 2026 01:53:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Michael Nosthoff <buildroot@heine.tech>, buildroot@buildroot.org
References: <20261210153559.3833334-2-buildroot@heine.tech>
Content-Language: en-US
In-Reply-To: <20261210153559.3833334-2-buildroot@heine.tech>
Subject: Re: [Buildroot] [PATCH v3] package/boost: fix building MPI and
 graph-parallel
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 16:35, Michael Nosthoff via buildroot wrote:
> Boost skips its MPI and parallel graph libraries when MPI support is not
> configured, so enabling these options can succeed without installing the
> requested libraries.
> 
> Select Open MPI and Boost.Serialization for Boost.MPI, propagate Open
> MPI's requirements, and select Boost.MPI for parallel graph.
> Configure MPIs target headers and library explicitly, since the
> target compiler wrappers cannot run on the build host.
> 
> Extend the BOOST_CHECK_TARGET_LIBRARIES pattern to not match
> graph_parallel for graph.
> 
> Fixes:
>   warning: skipping optional Message Passing Interface (MPI) library.
>   note: to enable MPI support, add "using mpi ;" to user-config.jam.
>   note: to suppress this message, pass "--without-mpi" to bjam.
>   note: otherwise, you can safely ignore this message.
> 
> Fixes: f64a740f3604 ("boost: New package added. Version 1.47")
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> ---

Applied to master, thanks!
These were skipped in the boost runtime tests with a comment that 
they're not working. Could you update the runtime tests to add these now?

Marcus

(I'm still planning to merge the boost update as well. I want to do 
another test run on those first though)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
