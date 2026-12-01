Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0198606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HK2C/WX5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB42181ED3;
	Tue,  1 Dec 2026 22:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WiKnluf_OEEV; Tue,  1 Dec 2026 22:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E872181EE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164087;
	b=f0m+eGh4H8xBds+tK336wOY4fFeMC8W8tfsPxX5ejCZuEuxq/+KAGRs+4h6+dWs9IChZ
	 77W+upYT/W438c7r0uZLYcK612vhUXl1BGji6Gx4WCmEj4oLA3WcvNl+rDPtM+R76Seaa
	 OBvk3jEMfw6lpsiRKEg5yGlvsgn+dlksTb0T1gvZgi3NTPPRyiGIP4LyNcz/K4f7kAiTe
	 slcSVd3H1PR91A0JatXgBMd71E58mFLZ56JL2/KLlBeDVBc4pQrO5SpREyqFj9sjrvlz1
	 9ewsLm8ZIc+aXLq+5lI/kdNbVxncHWdjoioZ9XeSRcUK2pkWdWtGQd/54PqJFkHoQaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=mK70ReAhS/5U5rm7Sg0E9apLw3rS2g7e8tnKIgIJXDM=;
	b=N3V3WFLnDA4qwvIDBWHKn7EotSwifQLGKqK3/VdP6ADBEyBOAFbwh5sCbtC7+wVWhLH0
	 whxX6nZAJ6nRB3OP58u5ejzUMU0d+iS3lHT099QmFrcIj9dddpfoPdv9DO1WQpxO9tadI
	 oUhn9jBce9GQiEmHrD1zQn18bS6QcX5NvsLl92rXm+hTaZQddHtBJZXlIPvufLQQR07Uu
	 102MKINtDyvfKknuqbG0a9W5ZRhOsSr2is5PWCLK9hlToaAh7v/xYS2WeaFaD3ieMBPPS
	 qIIeRNY+/w/xOCwb4+/94fcUZBUnEofFIb2ZjwdPciyuS9r1kDt4KlBu5l6gxaLT3ww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164087;
	bh=mK70ReAhS/5U5rm7Sg0E9apLw3rS2g7e8tnKIgIJXDM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HK2C/WX5ubDDFuopuDzvg0Z2jkOrgBgvdLeHhcfbed58MXM8RRHdoUZN82vcDqddM
	 5a0YIq2q69N5bhTyCVVVQZ/AI+rfPVhQG8PUEvz1Md0rssLcO3ACyAUoY5WO4kT8so
	 XLePPV+5743qSKBZHbPkSHZEnJOVLTs3uIfQwKfsRjD9NPe0HGA3RzEbf5i3nqlmEy
	 4xRrvnrdPG6AJxA1d/Lx69UhIBsto7AdkRRH/UxFYSSUqFLQS86GyrNXv8CJgK1hYM
	 +xsNWweEMylfeoCt4KkWn8MnIt2SNmLXFZduct9LAF5ycz27aWl6iYvwu6SFU8Axvq
	 4HIr54nBX4oMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E872181EE6;
	Tue,  1 Dec 2026 22:28:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 291912E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B47B4018D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5NVl05XNszsQ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:28:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0E2084008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0E2084008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:04 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id AAD485FFB1;
 Tue,  1 Dec 2026 23:28:01 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:28:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:28:01 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-28-james.hilliard1@gmail.com>
References: <20261201020116.1873731-28-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <8bfa9ca1b9e3b116394156b8eeefc3eb@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-lxml: security bump to
 version 6.2.1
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

On 01/12/2026 02:59, James Hilliard wrote:
> Fix an out-of-bounds read when serializing CDATA and memory safety
> issues when handling DTDs and entities in pull parsers.
> 
> https://github.com/lxml/lxml/security/advisories/GHSA-23p9-v872-36p9
> https://github.com/lxml/lxml/security/advisories/GHSA-59qx-3jjv-x996
> https://github.com/lxml/lxml/security/advisories/GHSA-27mw-m39x-fm32
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
