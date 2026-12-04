Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC984606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pAQfTdNZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GgoU+tzN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AFA040CCE;
	Fri,  4 Dec 2026 08:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N_V8npUaRVTQ; Fri,  4 Dec 2026 08:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9644D40B15
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373083;
	b=BFEe6vqsSrNZ0Pxl4UyOQRsdJ5uPsFPMCuIK0qI07Xmq/+rwzWZe92Pyj3jSJIvrHP8F
	 EQ5OEzy3MD1cTEu109Jai5Ygo3dwKl8BOkUQYtJRzDFkAFl/6wI5p1S1Ke9SMgvfOLZlp
	 jZHXbYlyuqcBmuhzkfW0WXBIKxw5G7eYY282R2acE5tEwWRWLY9+dIamH45taRSBpzWC8
	 OeaU2zCga2C3FR2RIXYaIw8QEY0UPkYi9oL2x/30VSEBx3QduRjMRxK+bl3lFmEjaGb1w
	 EZag4rrcBX7xlO4J3TKKXhwECpBmAqRQfl7950HSXS8xS/rC9QVUkl30C4dNknB8bRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eJEKOpFOTsTBrM2Husot5bleS1GJv3ThYsy16b18zsc=;
	b=kIkbqgjtvKxLoQl9AT8yI7i4n+bD2FKzPg9IW+IUYT906GxxOCDO11IB+5KHCuzs0nK3
	 gC1walMG2hljfP+t4L1IWCI0rVr//NA6j3CBrzGb0csZYWO3DV3rnurxZ6eygKSuLr8cx
	 QSFO/hhdV4f+9ewyV4+aKsiAtPnDClsMpvRnO9kg3L3mqyagqcIJpeFjlnaOXjfr0WLJD
	 SfakEy+af4BVtb6faGW1PYcWckgIcO4hdMfMCAkBn349AGcNz8R/S31XE7pq7Rx+e4DB8
	 cirsLbiunc1eIGssKDd0PNbDnqqq0MSdAXeF87VWaMJSgWBdCxIFNPMyHQ3HudErObw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=GgoU+tzN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796373083;
	bh=eJEKOpFOTsTBrM2Husot5bleS1GJv3ThYsy16b18zsc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pAQfTdNZTYByZ5r7isXOZq2p3/uFTDLf4R5MVAVAxB6iLCYsYR8twmOKh08nZ3juX
	 BLYuBplloh9hWbLNi4GUuUhjZ9r9YaO427d1eoeCa6wKkDmcKTEm4dHmWgTmye3tFa
	 mLodQ/Q44Ry380l1UPZ15F4qQ0HboHGqKgBu2gaMcw1p1coPCZxRv09PUHdL1AWCyW
	 wFI4B3MmNLLlI1JD8d6VlDjVXrL4TIfmIQ5pggUpXgntWKA1y27NxnJmusq6j4BpUZ
	 nZRbXFVWbb7ZsrqK/QTpqfjSQNGi8FVJPRC6IzSXGa76YUWtL1H2AhvMEw3U2Z2lKW
	 c7d8YWfUcLyfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9644D40B15;
	Fri,  4 Dec 2026 08:31:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2A012A8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:31:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B8EC140B15
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:31:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aB_avx0xTacv for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:31:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E44BF40AF7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=GgoU+tzN
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E44BF40AF7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:31:19 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=GgoU+tzNhLtVKeh4zvHwxjGR3f6F6JoBp5qXde8Id/7QR8AtgsZYZ06fkZ5o38E79KWFYTRPqdseQ8tLf4lIhz0Wjcu/CYdq+/Q7p8NCIuVCj004B6vIRZwYfibMJ7KSFmVdIHetTTx5AIM169qHtmzQqI5p1WOXZM5D8SxdERFFNO1vFK/68x0kRuHnRDdHuNkB6rL2de9C5p77jESwrXpzlz/w/oyAYOA9pjJKDH1xNwIPBJjbAkusZEe3yTyAhz+/1DXovgJP7UHorsLhnPVBgSm/UyH6UaIk4MCyHjLt2wIYHTw2L5xjGzYs9LfoEcnJqEnJ/BJeeEpN8xEFHQ==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=KyBMXt2Es+km/SQt6tHviiZasBjk8eUUP7zfzpaEG4s=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1842034819; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:31:15 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOhG-000000092lt-1QwX;
 Fri, 04 Dec 2026 09:31:14 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Daniel Lang <dalang@gmx.at>
In-Reply-To: <20261202173728.117424-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Wed, 2 Dec 2026 18:37:28 +0100")
References: <20261202173728.117424-1-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:31:14 +0100
Message-ID: <87qzfxla5p.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/llvm-project: bump version to
 23.1.7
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://discourse.llvm.org/t/llvm-23-1-7-released/93040
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 > ---
 > Gitlab pipelines passed:
 > https://gitlab.com/bkuhls/buildroot/-/commits/01d224a1aa78c34163540f31543a9b41e3f81a0f

 > test_clang:
 > https://gitlab.com/bkuhls/buildroot/-/pipelines/3141425331

 > test_mesa3d:
 > https://gitlab.com/bkuhls/buildroot/-/pipelines/3141426947

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
