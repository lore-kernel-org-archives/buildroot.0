Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24CD606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KuZiXv1Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BAFC8405BD;
	Tue, 29 Dec 2026 22:25:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CRBeQpVNRly3; Tue, 29 Dec 2026 22:25:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CB29840597
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583113;
	b=A9Z7Nz6mIodRnbihQCNRSjzkV/9lBWUnlSmAAYRbWoVi31+BmBkVhLliLRGF9UX1r6Xw
	 cNQuon2RCBGnE6UViz27ZLSOWcjQqRSGgZH3Chax2qXFg0kjQHTOr9MiWQc1fWHUi/1Ni
	 GXfo1Q6yvTIOUjiWyVVh4qnC1qW2Y2lcCItfOduOTeRvSI+LEZvArrNhOgtQBBZtkfxB/
	 fYGgmEzxSItDJLaXtfqZKSvhFanZ0Ki1t6hWH1Tg2lkaL+UgD1fP1K59L3fdhwpuu1hHI
	 GW4zSI0mHRJcj45HboumVLIu+zijTdQXl6ec16AAdoHUz4PrDUPjHETcAx/+kG/Ow8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3L+cudbBx+ZUFdmA79RMVpjMjZd27PL956cRNVrGvNs=;
	b=q4slp7ktk3p+a+XyA+u4DG53QYYbU8PXxoQ84pJLklq4mkZfp6stkxM659Lnd3x4JWSh
	 ATgU6qXuFxUlT3b7zkCc3ojz2ULQvDc+c960S5hZ2FN5oRnJ8DWRFgTLxfeYIhvtKjVYO
	 cX3JG1rk7sK5/dfnEtbun7TbqTHVv4W9mMpolqWAJ6QJDjH1WKJ/AYloWq9qPoDhc33pC
	 BqrJl41vIa3EnWmtg7Yaozgs0OElXz1ojDwHyzP0v4XbeEBzq/acIS5hnKWzI+TdsK+rY
	 EObxbRLYGMdbv8aUJtKoKqzIJi0UrgTWt9KFwbjvWtzwA7ii4ggrg4TkFOkug26ga+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798583113;
	bh=3L+cudbBx+ZUFdmA79RMVpjMjZd27PL956cRNVrGvNs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KuZiXv1YNdIKMGnGIe8jVT9D7x5l7e64VBrF+ikRu2zBCG82gz7YGl3sceNQcXKf3
	 ndSyCPW1jnAtXrlkDKOijylZgt1OHtfQYguhx3hKW4TF+bzxF6O6eKvASQ5YEZJ+oS
	 bwe9NX++qREY/X+w3vJLFrLZIN27XthTJ4Kwukv6cLUtyFUCEiO/BRaMSa+Wo6cFkz
	 DsqtWD7zk8xmJ1FCJR1+FsyAHnN0Iek6PipeqDOTP0o/TmFWwL7UpSbB5pkL3hHSax
	 yPTK72Hd4lNSkTkoEj38D3NXQIHjLej3sV7fIBNZTBqsim/9p3ITn4ebbkticZDxFV
	 VvVhwsrwSDZeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB29840597;
	Tue, 29 Dec 2026 22:25:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ECDF73F3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:25:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DE46D401E0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O-487m8RvnC5 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:25:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0004640127
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0004640127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:25:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5779A1A1CAA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:25:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2399C604CB;
 Tue, 29 Dec 2026 22:25:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C7C921155006C; Tue, 29 Dec 2026 23:25:04 +0100 (CET)
Date: Tue, 29 Dec 2026 23:25:04 +0100
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org, Sergey Bobrenok <bobrofon@gmail.com>
Message-ID: <azQzO9bDwXxvqVXP@windsurf>
References: <20261130155914.3728278-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130155914.3728278-2-buildroot@heine.tech>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/sdbus-cpp: bump to version 2.4.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:59:12PM +0100, Michael Nosthoff via buildroot wrote:
> changelog:
> https://github.com/Kistler-Group/sdbus-cpp/releases/tag/v2.4.0
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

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
