Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA1B606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hfGRzhC2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEB5080C88;
	Sat, 26 Dec 2026 12:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id You0hfBAg08H; Sat, 26 Dec 2026 12:56:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8A6E80C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798289783;
	b=f+LAGCbYmhRx5R/D5LLQebnKG6ja6JLzYMepnuOI6+ZLArSwNhCrIfAUey+C55Ez5trY
	 yEu1Nv5lcNGYKWgJsCLj/S0ICeHqbEgyfW70eYeFnR5rhUqjawxxzX9DPc2akc4AkgOs0
	 vnZlmohcGgRnXNoN4AqrI51lZ+OYN7e7Qf8tlJwvHisB32QhKRJ2/iCiCa8bNCtRsBqzw
	 mIvRYKk5Bdw2m9CGgaGd2KVqUJqyf6RLxOhhKo8DIN9unwnILqm4Zyd9IkUngj70+147n
	 su2fe0SgyOURkEFdOjMtgeV4xuv9/mSDyYzv/Ue1YGmDyGL5BMGVYT6ISI+Ut5R0ldA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798289783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nUpUuDtqdcswXwyk4u2E9v9ogso4aR2uob8yi5512UY=;
	b=Mt4+soRZDSoiT/AtpEZnqqoz7b/EXCItlLu9Laznq8ziz7E5/i/PA8EKUQYXx3xnblxY
	 w6vhj70undwiU8wtTJooJjDbsZNp7Q1eEoshvPjxPUB1Dn3K2BKRMCLj1owzWEkItxCAb
	 8GWYbUtDP/O/kk8fZLW4lmEupTEbNAqmlmA/l6q1ptaAZnPDgJQJBvMQB31MxFOGbJ9RH
	 PgQ0lqh/vXJWlf5TZUp18qZ+hevqc4bMnfnUfSocDv16WfNihRxCkxkqPJNAiLkAu2w+5
	 daXl5NSWZdX4rR4ovTVsX5umCX7V4DCpIjEZAgcx2/zCJulyhfr4xXeAQx5dxM5LnDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798289783;
	bh=nUpUuDtqdcswXwyk4u2E9v9ogso4aR2uob8yi5512UY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hfGRzhC2K7nQnhziRMAmr9qtD8aJFa8c6wKeUDkMUH7QazIJ6Fvx95yWOEGcXgGij
	 2VV6QpC2Lq7a+huwAUrc6pBmplo38LREX3Fz6dFJ0968GM+javsfrwWw2ZR7aGq3fY
	 eA+y9tETVzEvjygx7tihtgZxUh+Daul5SFqHri1PJk++AZeM2zOWyZzwxiXC7wE/4Q
	 +p/eWFhi/ZEn4d2eBQYWZO2lJZS2R9ll7eJ974MWFI9a0wsnZqxFWvu3GCZ3xFHwH8
	 UYbsU4Mlid65CSnnFiDwnLnlsgZ4Y2MireFv0Y5lN0HreyOYx0e08EHFVO2NTznSLH
	 ds4WdUZwf9Wow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8A6E80C4D;
	Sat, 26 Dec 2026 12:56:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B42CD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:56:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60F9260602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1T-cvd9PrA8Q for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D5C25605F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5C25605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:56:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0398FC0D63C;
 Sat, 26 Dec 2026 12:56:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E2501608A6;
 Sat, 26 Dec 2026 12:56:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8127711550051; Sat, 26 Dec 2026 13:56:15 +0100 (CET)
Date: Sat, 26 Dec 2026 13:56:14 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Jean-Paul Etienne <fractalclone@gmail.com>
Message-ID: <ay-5JV0JSt0zNJuY@windsurf>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com>
 <20261226090541.861416-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226090541.861416-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 1/3] package/rockchip-rkdeveloptool: new
 host package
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 10:05:41AM +0100, Angelo Compagnucci wrote:

> Thomas: my patch f50e325e2b ("package/rockchip-rkdeveloptool: fix
> RV1106 packing") depends on this one. I only said it in the cover
> letter, not in the patch itself. As this one is not applied yet,
> package/rockchip-rkdeveloptool/ in master has only my three patches, no
> .mk and no Config.in.host. This patch applies on master as is and adds
> the missing files.

Indeed, I had missed that. patchwork doesn't really show the cover
letters, so it's not uncommon that I miss whatever was said in the
cover letter. So indeed, having the information in the patch
themselves is probably better, as they are then visible in patchwork.

I've now merged rockchip-rkdeveloptool itself, so we're (hopefully)
back on a sane situation.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
