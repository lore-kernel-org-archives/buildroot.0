Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584F3606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 11:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oweXYcJH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FCEC4070E;
	Mon, 14 Dec 2026 11:47:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YesJg1VYwt5y; Mon, 14 Dec 2026 11:47:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04607406E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797248864;
	b=Z+fSUtySpCwDGy7XlHi4cohNAGNibKbR84f4LjL3QtoOCU3e3pLKRcjE2w9bWXx9o8Uk
	 NwjoOnvtlbSH6Cys+2RwExKIXnYw6boR9NmiblFvOjUcIDQ+LQE26yyf/MOSKpIOg8JQJ
	 FjO2moufOqglMI+AMFAGPixK+XG0toBADsCytvvXj1KhFTY9S+I9M+U/J/w76pWZxV7sj
	 gDE9PTdUJ5zyM3EyW8QqB4+4Y4ncrsuxlUBMMrqGKTu75gGtctCi5hUzZNv58aXSMASQE
	 0EAUYWkLXfPIssPRhBe1KKn7lYwhDoa3GKFY+EP/l9C5Ml/JbuMxv94jBSBLN5guQjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 In-Reply-To:References:Date:To:MIME-Version:Message-ID:User-Agent:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=65Fkvqtr7Pcc7WvctdfrS4W0m1WVB7TZ/mFdzmhNwho=;
	b=poY0UEH6RsvC0Cc1CcjGVxO6/JTgA1UmsxUsDDiJ1nkJ9g7q45hjIUuxMDbD0CYN72mH
	 yBAAH+N+4DZcNTylyOUlRDMhjwmf9H34MO+hj7y8nNqdPI1qSc8vJz9iQixblu9Rd/i/r
	 baN4CzX2ydq3lf0CTWkAeB+/IDYaaEgKz/+CCGYCOuob3msKe5UQs7s/GTVxX971kG30/
	 ePCTzcTpLILHasfxGJef6LDa0nzGSUZkqO6vMwaBSHPK7ejnXOOAeDIj6e2kb9IHoSzeg
	 nAemIwTp9RhmmOdGiTeMcsZQxiPztkeb4W6zcpC+0kgoBOP1IllJb8R2Z199J/FyahQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797248864;
	bh=65Fkvqtr7Pcc7WvctdfrS4W0m1WVB7TZ/mFdzmhNwho=;
	h=In-Reply-To:References:Date:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=oweXYcJHAz59KMNr54DadBMsK1jICfY8HqSUQR3Bbk3GdUow5RCwSvLwGws13dXSI
	 A3/TZByB9yPiSNMS87VODlUwlrrioUAbv4Q0vjggHsROIuPhouNRZfyN5X+gDngt3G
	 tGm4NVsjT4dAYB1Q5P6TQ7Q2lyQEh3AhxCcfh0gmlvnQbYJy0Jx2hULd1rOv0j+/V4
	 IdZcNAkwEcH933AguZ0LuBFOvI4j5FzwR31lDw5Tdt6b7IktpIkDiSbF65/kWi6aM5
	 Y1WwZg6ZQ5hR4OwTcx/7dbFf+N7SPTrffpChK+STj/HEwGmmX+VPeJN3F1xqUBuYmf
	 x8DZKZ/vWkTUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04607406E4;
	Mon, 14 Dec 2026 11:47:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30E022DF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:47:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21E7980C95
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:47:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UVpZle-9EAPz for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 11:47:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 473A580C8F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 473A580C8F
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:47:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 252051814BE; Mon, 14 Dec 2026 12:47:33 +0100 (CET)
In-Reply-To: <3f0996b6-5482-4b10-9ea3-d526478141ec@bubu1.eu>
References: <20261210153559.3833334-2-buildroot@heine.tech>
 <3f0996b6-5482-4b10-9ea3-d526478141ec@bubu1.eu>
Date: Mon, 14 Dec 2026 12:47:33 +0100
To: "Marcus Hoffmann" <buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <09a4c57d-71f1-ce0e-4ccd-5d59d0c89e99@heine.tech>
User-Agent: SOGoMail 5.12.13
X-Last-TLS-Session-Version: None
Subject: Re: [Buildroot] 
 =?utf-8?q?=5BPATCH_v3=5D_package/boost=3A_fix_buildi?=
 =?utf-8?q?ng_MPI_and_graph-parallel?=
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marcus,

On Monday, December 14, 2026 01:53 CET, Marcus Hoffmann <buildroot@bubu1.eu> wrote:

> On 12/10/26 16:35, Michael Nosthoff via buildroot wrote:
> > Boost skips its MPI and parallel graph libraries when MPI support is not
> > configured, so enabling these options can succeed without installing the
> > requested libraries.
> > 
> > Select Open MPI and Boost.Serialization for Boost.MPI, propagate Open
> > MPI's requirements, and select Boost.MPI for parallel graph.
> > Configure MPIs target headers and library explicitly, since the
> > target compiler wrappers cannot run on the build host.
> > 
> > Extend the BOOST_CHECK_TARGET_LIBRARIES pattern to not match
> > graph_parallel for graph.
> > 
> > Fixes:
> >   warning: skipping optional Message Passing Interface (MPI) library.
> >   note: to enable MPI support, add "using mpi ;" to user-config.jam.
> >   note: to suppress this message, pass "--without-mpi" to bjam.
> >   note: otherwise, you can safely ignore this message.
> > 
> > Fixes: f64a740f3604 ("boost: New package added. Version 1.47")
> > Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> > ---
> 
> Applied to master, thanks!
> These were skipped in the boost runtime tests with a comment that 
> they're not working. Could you update the runtime tests to add these now?

thanks for applying. mpi has currently the issue that it depends on openmpi.
The openmpi buildroot build currently fails on arm32. I did a quick research
and understood that 32-bit is not a valid target for openmpi anymore. 
The buildroot package is also lacking multiple version behind. For the current
version it would be fixable but I don't think we want to clean up after the
upstream project.

So the logical consequence would be to disable openmpi for arm32.

I guess the cleanest for the boost issue would be to just migrate the tests to AArch64.
What do you think?

> 
> Marcus
> 
> (I'm still planning to merge the boost update as well. I want to do 
> another test run on those first though)

Boost 1.93.0 came out last friday. I'm currently preparing a version bump which also folds
in all the dependency changes. So don't invest too much work into the bump to 1.92.0.

Regards,
Michael

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
