Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ABD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J7yCvQX9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6E7D80D36;
	Sat, 26 Dec 2026 14:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJZtHCiAbZK4; Sat, 26 Dec 2026 14:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0460280D87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293957;
	b=WNqn7qc7i/vydVe2KGz3dqBOQ4JK/Z3MWen3a9vecrwBieTQHUSgJgrcdbYAWSXvHXUs
	 oxmRhXl7KJIGliADC//y9Mtr9RUaGlewmR7Os6KP+he6V88wJbSeScGBM+rpL/7EYZkUx
	 pmU1StOeieTD7KfItiUxtNzcuR33J6J54XXm5LWtSUDzNzwgThdVjf6ovZdKcKsRU/cJD
	 Xw5gQiT3KKhbnJI1NWzZDudj9tn7AfcnWD8w3Tqrbci5ihf0llYcVRuMFKvaqCNUDooYy
	 Ro3VSBW8U6TvcsxviTv+OsbJGZy3LC6GrwzMJAU/Q/TEKFWN8iyCPtb855PEkX/zKbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7mayx5OAhbGDU+JYSS8r6pNP/plTmrGZxQBm+t6hv3U=;
	b=dOUJrLFXfybpD/0XT7oT1SEaG75zIGQOjEcnDe+glI+GrfqEtokDpzf8PXl9gl0dUCnX
	 Ys1pf8cjr5LxP3oxBusSj430TVamTWmZ0Jqh2bg2yo498tsO/X+ZZJji+G8w2DVjot8rm
	 QwMvn7U9rITkUkjJ8R66QvTFJ/LJlz4SANIY/8X7C54QWuLfWSAWTgH51gqP4DHibnUbP
	 xXfWvUdOb5jdof1/m24AB4LoIELwgQQII657Gmn+HuME2v8wrsdW4wDh1RHG8CLTNT5HQ
	 bIZPUWBNvRspCgsx0rOWus6VMGCHYnL7Oin9lMSxJ8FzF8KcOmcePzbXJN52YBygm4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293957;
	bh=7mayx5OAhbGDU+JYSS8r6pNP/plTmrGZxQBm+t6hv3U=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=J7yCvQX9AbkDaQfKIpMWvGNPa5HVx3CMiWLVYXyP/apyVDbUqy+U6Ku6iduBJ24No
	 SHnysrXSpKUgvQWUAzb4CXkHRgNky1TuU/e9o4Z1UPI1rG+ZlfsoSnIzXtEXOtIOcq
	 KvLPIj8pYkR1mGugDNfvCG4//yzUHiNGg8ieqNgoH7h2pha7+XEXszq0I/JhoGbWpf
	 gss8G13cbxRAtGQtqzuHYiB6WVReLakC1aNSktIzto/woExhX53TzQZWnqXozQXEoG
	 9i9+CXCIvMgmMjCGpNBf0S7cmr48nQPxcJAzwerSy6S/wq/wPiwkn8mKPnovUgc4gP
	 mWjOzjiCi6OfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0460280D87;
	Sat, 26 Dec 2026 14:05:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E3072A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3C0580D87
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 14aDk_0n168T for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:05:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 00B8180D36
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00B8180D36
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E48931A1C3F;
 Sat, 26 Dec 2026 14:05:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AB5CC608A6;
 Sat, 26 Dec 2026 14:05:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AA81611550051; Sat, 26 Dec 2026 15:05:49 +0100 (CET)
Date: Sat, 26 Dec 2026 15:05:48 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Message-ID: <ay_JuGJF_cWUMa7s@windsurf>
References: <20261211130100.1049658-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211130100.1049658-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5] package/which: fix getopt prototype for
 GCC 15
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:01:00PM +0100, Yegor Yefremov via buildroot wrote:
> From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> 
> which ships its own getopt.h, which only declares a full getopt()
> prototype for the GNU C library (__GNU_LIBRARY__, defined by glibc and
> uClibc-ng). With other C libraries, i.e. musl, it falls back to the
> K&R-style declaration:
> 
>   extern int getopt();
> 
> GCC 15 defaults to C23, where empty parentheses mean (void), so this
> now conflicts with the prototype from unistd.h:
> 
> getopt.h:105:12: error: conflicting types for 'getopt'; have 'int(void)'
>   105 | extern int getopt();
>       |            ^~~~~~
> unistd.h:127:5: note: previous declaration of 'getopt' with type 'int(int,  char * const*, const char *)'
> 
> Add a patch, submitted upstream, that uses the full prototype in the
> non-GNU branch as well. which 2.26, the latest release, still has the
> old declaration.
> 
> This issue has been present since commit a75b8623f551 ("package/gcc:
> switch to GCC 15.x as the default"), as GCC 15 is the first version to
> default to C23. It therefore affects 2026.08 and later. Configurations
> using GCC 15 with musl in earlier releases are affected as well.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ce5f6d2371132f7044abb37bc86794afcf07c167
> 
> Fixes: a75b8623f5515d99bec48f96586115953150558e ("package/gcc: switch to GCC 15.x as the default")
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
