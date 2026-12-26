Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A53E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dcgD+Ca0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B78F280B5F;
	Sat, 26 Dec 2026 20:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6K2UEWfOq3So; Sat, 26 Dec 2026 20:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4A97080AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318502;
	b=rrqXE7v8wa4tvKfOQe1JVYni8H1zLbEx0TWB4hYOWanEX6ZW0YlfwIshmeLSxgdBBq+D
	 KcpoKgR6JQFsJfTUanZMoMiOjaUEl4FgDMSIcrjRB54ZctI43oYcfRoyihMVm3kLgK2rl
	 ACwKOgXl5Sd3e2faEA94jBk29yJN1WaKA/dn9W6n4JTkQqZV8OfqfrFVhBFXXefjnuYk1
	 /UsP5WbMbda4fqBKAYnsX6/Uyx8Kfl5D2IVHHExYS5j26efgMKxoLw++Dbj9p5Nou5aW7
	 UJAKGC+xhic2CTt3iV7DHGdKTXhHq6OdR3clNKR7l+TbUVA9G20Q6tVblyLZSVX+6YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318502;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MmKpJidZ8zKUZ3VDPt4LTpcERClGiDA8ekDL3J2U9sI=;
	b=jjhu/AIkmV1nrmj3q1qVZngNoZBWuS3LSzKfWJd1w2yoEsBo8i9prtkY7y1/yinRrWVD
	 jLfRyin0ArFIvWVZ2BSwOPI1jozRsNkyqvUhDaUIXp+WqT2c/hUL92qd92cWpxnZN99I3
	 2f9Elw0uT5SErINUR6W2rf6E5gdBWQfTSUwMsCi2AZLw4nch8OrGqaTD2gA8oGCEO8uVk
	 TCuBUCB3r8Y4i6RVQ/+uproiqt/ouA+YaJvhjJT+dxCO8QvQS8FnlqhXUmjex7eHP3iGy
	 fyPjexbegXlkhOw5v2+U4QiYbDNqwbXZRemalHunBwyV7NmfefH1TpuSg1fxMzIjhvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318502;
	bh=MmKpJidZ8zKUZ3VDPt4LTpcERClGiDA8ekDL3J2U9sI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dcgD+Ca0zS1Kh1rXmyDGmuJjSUktLsnE+Uk8wEarFKrvFod3hcgcjRQlenklD1tig
	 6NJ24zXNkJsj1/zMBSPt3BLnq0Rq0ujHvNuvh10mCyJ5pl85nbTrL10GeOIT+wbIf7
	 /p+aY8hDBNBYKND1323bsZqbcPHrF1Ah6290cRsz1uJZAbTULSa51YCl0vewL7HytR
	 7NtybAzzvMeVRFgt3411SxRxGdluMbk22uB6uTzrCnal/7bZU6z3cTdCnTEIWQc02h
	 GnEpk8iU6l+6vCZf8MDGNjHKrSwXJQlYGvddeGLrGS//NlrXtmInNHzUGdDZ8nGm9C
	 qRmrOA9ZKk33Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A97080AE7;
	Sat, 26 Dec 2026 20:55:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F6CFD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:55:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4C68B400AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:55:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HGQFfWBs-hTU for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B302F4008E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B302F4008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:54:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A0DBFC072AF;
 Sat, 26 Dec 2026 20:54:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B2DFE608A6;
 Sat, 26 Dec 2026 20:54:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DAB3211550051; Sat, 26 Dec 2026 21:54:55 +0100 (CET)
Date: Sat, 26 Dec 2026 21:54:55 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azApl1vIF64EpPg0@windsurf>
References: <20261118213745.2222570-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261118213745.2222570-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/lmdb: download from the GitHub
 mirror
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

On Wed, Nov 18, 2026 at 10:37:45PM +0100, Yegor Yefremov via buildroot wrote:
> git.openldap.org regularly rejects the download of the archive, most
> often by rate limiting:
> 
>   HTTP request sent, awaiting response... 429 Too Many Requests
>   ERROR 429: Too Many Requests.
> 
> which makes lmdb one of the most frequent download failures on the
> autobuilders.
> 
> Go back to the official read-only GitHub mirror, LMDB/lmdb, which lmdb
> was downloaded from until version 0.9.31. It has the same LMDB_0.9.35
> tag, pointing to the same commit, so the sources are identical; only
> the hash of the generated archive changes.
> 
> This issue has been present since commit ed2013938f59 ("package/lmdb:
> bump to version 0.9.33"), which switched the download to
> git.openldap.org. It therefore affects 2024.11 and later, and
> 2025.02.x.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f415612f01da25fddc437b30e9163b1aa69bc6df
> 
> Fixes: ed2013938f5962ad638d85232de96599bde231b5 ("package/lmdb: bump to version 0.9.33")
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
