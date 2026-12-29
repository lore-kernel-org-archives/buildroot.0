Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF179606A68A
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Unrq6Yh5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9360540306;
	Tue, 29 Dec 2026 13:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KrGkNwys1skp; Tue, 29 Dec 2026 13:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 193074031B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798551411;
	b=UCZ1LgvxaWYvp0PzIdSDw+Z4q51t7qoLyVKyUMbqgWAqJ8locXGtXEdJJSVh6LIfikgD
	 vBU9mNHw5nb+wo9pc6BIaFBb+hAJM7eVSxPrhvwgDBb29Buy//eNFVJIX46sx9SStoBaZ
	 ZsrAExKowjthCsXojqK1sAmUzRCkXSIe+fr2kyaSNYuIvEm5gb3nO+Sdd06ZabMdqkSfk
	 DP3OlMahXLPofwa/d7A6+vhL8VItjzNPh02X6OkPFA5xGkgvckDMFIq0UI5HxJ6QtNdwZ
	 eJtAMkvHF84CX/7+jJZiXbu1WvCRyDDIqx+bU0/sTUNyjh0zJ5hTqGCz8dkGdr1HeVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798551411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=yDke4cCI/iZhMX9qYSA93lxiQp6NE6JEwTOQXmMbj6k=;
	b=pZbc4m7ZhOVZ36v12TJ1bMoIab1qdWktyiWp89N4RHREf8WzOlZzhcnMWxrymXuPJ7w0
	 9mZHVFCSY+nANMzZh0o35taBfkNj7f9uR+IkCiE+HfKBBjvOfplBxYip3/XCn65+rfZ+C
	 2YZl2ECkbtMho+4MhT2ZopuJygW47+wXoU7rKrgura+N8MMbOWWkwjUan+rIfJbXN9g7H
	 9xj2tcIj0lyIQ9PAti8E5AoIwWewrkdCWPSbyX9h2QGN8XJ7WxEfTdFGA/RDUcSnyg1mD
	 xyqpQtPadA18Ed0PkaHtcFC6xE6C1/CUfUT0Yjo8kra9Bt6h5ZXyzptEGI99IcdpAlA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798551411;
	bh=yDke4cCI/iZhMX9qYSA93lxiQp6NE6JEwTOQXmMbj6k=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Unrq6Yh5YMgHxUJ7iyi1m9yLF2ySFj+6DJHvp0WU+YWsRZ6nnEdjJ3ZKorn0nOLio
	 PAhRba6SCeo57vOtg3NvprjPfWutENZqyWcSAngKssIyASd6/YfOAKXY9sDJo0xCW0
	 ZRE/jvgq6rJZdvMNwUxlVmgUvq0rBkZL1HzLorXcgKug/qOph4LSLskMYwKa7e3tza
	 zPV6mYKElcFCRt+oJvEaRArYWRK7B6JOd7pPFFhvCh2DNDGg8LjiI91Bu0un08gl8e
	 XNmPukW6dx1zQ1rmp0ePYH12NZD0p94uBgXyV8xef31qwssjhkuWTENap+7h9y6IhO
	 h6oDfqw7/+Wyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 193074031B;
	Tue, 29 Dec 2026 13:36:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC1632A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:36:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B447280436
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwzU9-94kJLz for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5037480393
X-Greylist: delayed 303 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 13:36:48 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5037480393
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:36:47 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 14:31:40 +0100
Message-ID: <93511aed-386a-4794-b779-a998e2796da3@actia.se>
Date: Tue, 29 Dec 2026 14:31:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: <buildroot@buildroot.org>
References: <20240827-package-dirclean-rdep-v1-1-d5e4f79a4241@collins.com>
 <179812103049.3799525.2122370592050356913@benettiengineering.com>
 <179815464567.3095649.17916690328332483005@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <179815464567.3095649.17916690328332483005@benettiengineering.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-generic.mk: add
 '<pkg>-dirclean-rdepends' command
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: John Ernberg via buildroot <buildroot@buildroot.org>
Reply-To: John Ernberg <john.ernberg@actia.se>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 25/12/2026 00:24, Giulio Benetti wrote:
> Hi Brandon, all,
> 
> I only looked at how this is implemented. The first question is whether
> we want the command at all, and I should have asked that before giving
> my Reviewed-by on 2/2. Please ignore that tag for now.
> 
> Brandon, how often do you need this, and is <pkg>-dirclean on a few
> packages not enough?
> 
> For the maintainers: is this something you would take?

I'm slowly (more slowly than I'd like) working my way towards removing 
the need for populating the per-package targetdir with all the depending 
packages.

That should remove most of the need for <pkg>-dirclean-rdepends.

Cases it will not cover 100% are config changes and nonlocal code 
changes to the package.

Best regards // John Ernberg>
> Best regards
> Giulio
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
