Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E883606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LOXRsLX7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F314E60626;
	Fri,  1 Jan 2027 23:21:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M1M7HyUyuxSn; Fri,  1 Jan 2027 23:21:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 329C56063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845695;
	b=JYnto4TuR/6l6icRIxuvV64TnlsT62O5bJieZwxcRDttuPwxShJnYfLCCB5yi6haMo6x
	 7oY4WZIeXrpF/BLQ5UnfQtbLAqphARyUeUm79qUkngMgqgZ/jGl2WjdQduKYQgwQRMnGW
	 aNLTle2JkJDHN/rbs4uM4YGpZhHbmAbkF1kqykQbfaqO2RRuSJszbiAzoRJQqd3hq+XkD
	 F6UzI1lzML8jaQ548G7w2jGOWwnAcWzxXg3eSSrjiOb1KT3++oG3JLJsyqF/ZVWECgmnp
	 U9bCq1puX7MkDf/bV9qRQNYli70FuWWUv946h89QyEIU36eLt+vCFf6rOxzuDde3Lrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HwIJRck0Zms4v0AhhA2ii5Eq8+s9k8wNs8ObkQ0+lWk=;
	b=NwJgHwh9L64bHtOu3SsEPYo9aJ3Jy+e8kE9VzSmN4iowkkcG4rakWloL1gZaT9Qk48lU
	 a2y72GgOUI4m5shbYMD+erDwrzywCMlLtEje1n8n8DKIyr2aiTcmhMwSgpXk2bAzx4l/H
	 kOZMK2Bj8/Ud/O8KD7QiEUS/2QaBRjAFbhVnAdEfgQQltgtyTvix5bQ4VB/Xz8+18TYxy
	 idiTCHl3mfnsG+wmk1R3bBGEc93b9m4ribzhLr1fGVCbAAnK3k2e0jIHJ2MDA1CyBivOI
	 AubIAiyh2Gu9avkNqQf3E1LQUdZpLQ2emYyu6z+Y88fA8O1zLEZ0bVHXlgcfqgyw+UQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845695;
	bh=HwIJRck0Zms4v0AhhA2ii5Eq8+s9k8wNs8ObkQ0+lWk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LOXRsLX7N+zT4hrtJQN53sssEgBFxMVNY1GAs6ls50SSLM6Fo8Nvy1WfxG6A60dfI
	 DIuA+GD3i0pqqAwuJDVRKwDEw+htqhhQsUDvOCJRTkLWlGxMwFsRMNoTyM7puI7caA
	 Zoj3C9lS70A8u47F371NZ5qgqi1xmvLcENjafGXdp6UJchVOc/eIZ967FONk5YXdJ6
	 EuDzoxgCmTsv0WdCT4n9zL+DZQzvYMx6TMMzTGMZk0kBGjlLNIgCX/N5RVOnhcPlrf
	 3m3G2xHCqPEwAwyCbBPrJKgouy+kX6/zF1kQpqCtspA7k9vC3JCy8DWfJXJTU0oXgx
	 R3ffFglDUN0nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 329C56063F;
	Fri,  1 Jan 2027 23:21:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 61C10106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:21:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 53EA8400FD
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:21:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B1y2Ti3-iUOi for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:21:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7D7A3400F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D7A3400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:21:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8A0CC4E405A2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:21:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 57347608D0;
 Fri,  1 Jan 2027 23:21:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 99BEC11550051; Sat, 02 Jan 2027 00:21:29 +0100 (CET)
Date: Sat, 2 Jan 2027 00:21:28 +0100
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
Message-ID: <azg09E7spR61ru_P@windsurf>
References: <20261106163259.832314-1-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106163259.832314-1-thomas.perale@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/resiprocate: fix build without
 sox on the host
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 05:32:59PM +0100, Thomas Perale via buildroot wrote:
> Building resiprocate without sox on the host result in the following
> CMake error:
> 
> ```
> CMake Error at media/samples/CMakeLists.txt:9 (message):
>   The sox utility cannot be found.
> Call Stack (most recent call first):
>   media/samples/CMakeLists.txt:23 (wav_to_header)
> ```
> 
> Since upstream commit [1] part of resiprocate v1.14.0 (buildroot commit
> [2]). The `BUILD_RECON` config flag is splitted in two by adding a
> `BUILD_MEDIA` flag.
> This flag is enabled by default. Since `BUILD_RECON` is disabled on
> Buildroot carry the same logic to this new flag.
> 
> This as a result fix the build without sox installed.
> 
> [1] https://github.com/resiprocate/resiprocate/commit/c76b5b4247fbf33d958e20864a4ad16db0f453ef
> [2] 4a6801a365 package/resiprocate: security bump version to 1.14.0
> 
> Fixes: 4a6801a365 package/resiprocate: security bump version to 1.14.0
> Fixes: https://autobuild.buildroot.org/results/463/4633255545d91790be32a393995e5440067463d7/
> Signed-off-by: Thomas Perale <thomas.perale@mind.be>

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
