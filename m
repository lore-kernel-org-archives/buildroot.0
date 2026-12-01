Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ED8606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r7ilUJ+n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A4C081115;
	Tue,  1 Dec 2026 22:26:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R2rl59YQFyAR; Tue,  1 Dec 2026 22:26:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8792C81EAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163961;
	b=OSwWlseHtDsT5ynWsor/eD8KAM5SAvS01sYR5DnFioIkUSgsMttf8wt1Luz+XzYT/Ybq
	 aRGtslM0gxsFGaHCJSUYRjeyb/nPAxgkLCEp36CNjR/OGE6vcOCMFJvZJR8RCeJWg4ejx
	 Gar7SWjXO5c3fLP+qVaeLOX79lrpNLnBMD84aF1dvUjUKl0frmEwwTzuMFK8MR0KCl5cu
	 C9xkzwM5ezfiIdkGTAXvmBZi/kHpKSQ99NIqLZQP/twmYKcC5Rhe73T1OrHn6PmIPixOc
	 fSglgZD6mQSBwrZb4XoBtp6PoxEPvPcbfFG9XBsIuKHyoS1k8C2efN+7N1rbk6vVDJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=EUgzjqKZgMMTcL0UiXaBa13Vx+zmZBxEFXNGqyzSbrg=;
	b=as1XNkCcEdSFs5oIt6Rcgj5+xtrdxVx8spuXnqNpwpxyI0LfT/S5uPdM+cCJsqDs1reL
	 0q07CTGvbMBdK0VRa+6zYADvMDRek8AoZ0ZXIAwmHvTnu6uQZk3A8nFNnQILNCyUL+LTF
	 E8fTPjz2QnezyWWGpBP9OUJvEiv3Qmj2eI+rW3qmmrc5spUhMlWJQ+taWWMGlT3ZDqz7z
	 m6QtaE3QuqnQ9dBARVe2hp15HYwyjfpS6YT9B9ZJWzS4YFPeTHQF+3N4PegCLGdtuDIrb
	 eX0CBZA257vMhSuhga1t75u237qOM34D7WUqkAPQcy8c8C0jI0qfL9PFl3ZB2fkEryA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796163961;
	bh=EUgzjqKZgMMTcL0UiXaBa13Vx+zmZBxEFXNGqyzSbrg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=r7ilUJ+nE6DvG5l0ZXJqSTLw0Q/vC429acKe0CXwJWI98NPT+nHguQ0QNomiujLIG
	 7c5Ivf78RbKmK35i/nIykdK3zAi5dHcSsuSLvOfN5hd63ITCOBi3m23Hhf5Y0r4ny7
	 BFHd1ieGps5m8e3hHhHyTTzdYyRZy0rW7yxvGCHeP+8yHn+3ihyImLCu8WkSNi4w2Z
	 cpW7D7CjssaqcfKGUziFvrlb0ac3kowsPGU/wqjs1eU3W6/QQH7CX4oXaqY8qXuW+1
	 FBiK48yKsvfICKz9KnGBB0aoHpHs0o5m/PYhKZ3dhM10ViGehTyZdEPJTF4Y7Pg47L
	 B6doB4efbrjHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8792C81EAE;
	Tue,  1 Dec 2026 22:26:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D705C2E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C860340550
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MCaz-sbGDT7F for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:25:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDF824054F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BDF824054F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:58 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id CF02FB0055A;
 Tue,  1 Dec 2026 23:25:54 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:25:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:25:54 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201002025.1461003-8-james.hilliard1@gmail.com>
References: <20261201002025.1461003-8-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <40e70cbeab0d104f3843425b70b31b6c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-regex: security bump to
 version 2026.11.30
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 01:20, James Hilliard wrote:
> Fix a use-after-free of capture objects and an out-of-bounds read
> during partial matches.
> 
> https://github.com/mrabarnett/mrab-regex/blob/2026.11.30/changelog.txt
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
