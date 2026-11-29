Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA64606A323
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 10:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sugIJr4a;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=JYiYwnuk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00576405C0;
	Sun, 29 Nov 2026 10:31:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kb_FmrTbNJa2; Sun, 29 Nov 2026 10:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A760405C3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795948264;
	b=P97gyqUVsE9eD/tG0lOCSQ8JRBkLmeyZihtdmxYbKLIs50SJXHakiThD/MS07NyPvIhN
	 bkGSoFD0tE/bcpwQe20quJANk7vksEJ/Akm6hvzfgvJz+kXUjvwdx0NzqhU/oHed4IT0y
	 gGebAXvPt8YogGf/bigk8k8AUmOqHfnModTA6MmJiND6Q8YHBhHhmMDXQ0UqN1gusSVfO
	 bwcLVjlpHjV9dxX5QnkIN5e6iKS7kZKcKaBHAXPRLoFfZjqW7gxyKMKKPP17AgSPJykCN
	 T+rDxC1BTTCVOh+2ZJol9I/FzG8Cc/rPGGslA8wu0dbPWhC8ja5k2yHm8N03XVtDLdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795948264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=r30ztQKDRRhy6M8R+ynboTdqCOla/XSL/5CqZ5izAqo=;
	b=ixHaJsh2IMCCQAvs4rbapKGc2GuTgGf1vVIKo7FoIgHW1xvNFJGinDP1Wr84sXr7ygZB
	 l5YE2+lgD4yhMa8K93ICNO+mCdHghraPXYHw/2aoRJahG3qIYNNsf8Mqtj2PpKPiuOjE3
	 if3XUni5Xf4xMXbF0Ka5XYAoVTtFSUUA0RbAptvnEzPsbaEAIsxKZrbH4X99io/o7o8vU
	 Lxbw+aXQ1d4oLW0o+ih5K4dHYVgdJ9mmDRYK8oUcAikjNDMFTAuue3lt+ia+2z2WKEFJL
	 YNKISoKhXwTW6+V1bJM0MWYNbePFgoX7ODNLrayTAkw/vMCJoziQ98uel2q2t9YhRYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=JYiYwnuk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795948264;
	bh=r30ztQKDRRhy6M8R+ynboTdqCOla/XSL/5CqZ5izAqo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sugIJr4asG2dOljXASbLjGppskeGs0FZeKznQfC63gZciJE2SSkrD/ri1HIJstaij
	 3bD9p6JBpv2TCLNFZlnMczk5oRwFkvVLBm+Gdn7Apa02DfW1RV6cBO82EFmfoSL6+I
	 Wa7xwn8CU0eSPFdmi9ZUjwNchM764tOrS/d28K20bY+aqulmpLxRW0PXNOCYz7cpr3
	 HSJlmCRPzXgMIP/gP1sox4eW0lIECuAcXDf7RRowm+PqYA8I0U1cwV4Xl13xAoq0oT
	 akJFFIy45XuhBOD5G8VKFbA9VAX/y8YWSNiE9DPZcxr7ix05CIoaCeaEheR9XgrJrb
	 TJN9Ol3VJ/aIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A760405C3;
	Sun, 29 Nov 2026 10:31:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D315472
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:31:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2AAA6405C2
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LM3d1qijb1lL for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 10:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1450405C0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=JYiYwnuk
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B1450405C0
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:30:59 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JYiYwnukhV7Kc4p79SABFGa/GwkpZbFhZ2gqiAlW1HftYssqghJWPZLLdP8hE9v0krKqcTAYDk6OooQzzFp25ucZRQWa1tW700DyExpRUuHc0Y0DCyOHcW77oZ1nXf1JR+etzrxtVhi+x7m/ubFwccqyxBzjauH18n9+X2JSAw8N8YbPtjBR/WoZulloIa8caYHpDv33o79Jsou5RqvGYBnR1t5BXNnd3EMSInmP2+akq1tskJwM/bBxoS8KWdy/isyuq0QsD6zjfj7jIYDBQgujFpcPK4tKKhVx0JsLEP3RJtzkQr4mkKjv0Jbms1W/32A/CpoL8EKUyCWAXuLODQ==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=D5DhHGB6GiFGcLQh2w9UEgN6tWaPQ2POklJ1d+B6PJU=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -543122838; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 10:30:56 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXcBL-00000001aLo-2C8t;
 Sun, 29 Nov 2026 11:30:55 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261112191317.101718-2-bernd@kuhls.net> (Bernd Kuhls's message
 of "Thu, 12 Nov 2026 20:13:17 +0100")
References: <20261112191317.101718-1-bernd@kuhls.net>
 <20261112191317.101718-2-bernd@kuhls.net>
Date: Sun, 29 Nov 2026 11:30:55 +0100
Message-ID: <878q2c7wv4.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] package/kodi: bump version to
 22.0rc2-Piers
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Removed patches which are included in this release.
 > Patch 0005 was renumbered and updated after upstream commit.

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/dc45a9534086fd18a9743b67c8e426218844bd46

 > with the exception of 3h timeouts during an all-kodi build:
 > https://gitlab.com/bkuhls/buildroot/-/jobs/17975236185
 > https://gitlab.com/bkuhls/buildroot/-/jobs/17975236175

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
