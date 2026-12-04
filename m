Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98465606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 20:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y7xeCJlU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6928582BEB;
	Fri,  4 Dec 2026 20:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6fqeZvvS5FtB; Fri,  4 Dec 2026 20:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A17082BA7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796415109;
	b=JszfQhG9hB0BEjdiIitwwCmlwE6QxmCUtqx/O1LV2X7hfjqmVTL9fljVb2cZHdIahR1q
	 //DTcxItL+L01L+vcyACKhszpo9KR4Z31usmg4CsAtfLvcFvy5Uvvcsln6kysF6+VBZT0
	 0BGPY3RlX/jJWO2CZEGxNpstexc+KXUKn5uizec8+rh4+ZUZ7eHfAIfEikaxjRcXUbJbU
	 FMKIFBepn83zPCRCMfM7HbaUlhMLoVcUQdvf7qlM7A/9BFsnLIF6Qfe5p/Swb76rH4BL7
	 rzKOKcBkl6LNTmUTWQAosZl6K3yczjknRB2QK83AgY65SK3ybGloTCUA14SzR3w11XQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796415109;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=ZM8Cl77KdDXILU3W4jMYtQyxAbxj5+m4Oa+sxuQ6EVs=;
	b=OWep91DWvo47Qx4/Gm0vZ+3dgdU8olk/M27UodVQqbg1cQ6WVK7C8OXjDlsp5gJV5KNz
	 4PLKGezHvvw8IbYriM3XCwHt6Zv+xBWvChySPSmaiXTVBeM84+K0tTk9cJYTmsBDddyh5
	 I3TvsPCpGc8E5fCJC2gta1SYEn0kaEnl79ZZQf54yyg7CXDEiCPq0CpRoXGSZpfSVrHsd
	 0SPkLiX8wehx1RZUJruika8ObJvp/3XE0B0UEHJNhHbq2MIPiZwQ7iQFfLtD3H8o5gkYc
	 893UzaIRyJC4I5fMFVILlclSDFPbwbpjOB/wihYwcVj6XiHahgSSNL677bIVm5Dpdpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796415109;
	bh=ZM8Cl77KdDXILU3W4jMYtQyxAbxj5+m4Oa+sxuQ6EVs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Y7xeCJlUOemQo0vYYmWmbtJP8Q5mdJmsA10gEwnN8olWFmzLywyUXmkOtPaWuX2wj
	 uYEXzs11/GTr7UJz8I4YhMAugLUY8fUz73BfXobTTigU6zE31PzKJ0T8BW/YZ9cSJJ
	 raUuRVfakUq8MChW9Of1cVkOF4lIKwbKk5j6W9kQAND2YzdcLYjqile6lLJ8R15rs6
	 ngTIWTJcdruMHg5itRW/h53woDVOs1OeNDVCN0bT73W7ZS7p0GJELSuGKu20YjYZOI
	 eLS+BwylQo93csZcCqnkKieWR/wN+mLo8s1pM9X4e9Z+TZap2RYsE/ZMqe2WumGIhQ
	 F47d0F2+tQ2WQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A17082BA7;
	Fri,  4 Dec 2026 20:11:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D175D9BA
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:11:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B78C040E99
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:11:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iScEStBQDkQQ for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 20:11:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6101440E8B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6101440E8B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 20:11:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 85BD8B0051B;
 Fri,  4 Dec 2026 21:11:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 04 Dec 2026 21:11:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 21:11:42 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261204191304.2402413-1-peter@korsgaard.com>
References: <20261204191304.2402413-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <3da47a697fe772441daf74112477bb32@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/nginx: security bump to version
 1.30.8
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 20:13, Peter Korsgaard wrote:
> Fixes the following vulnerability:
> 
> CVE-2026-132779: Excessive CPU usage in TLS 1.3 with ssl_early_data
> https://my.f5.com/manage/s/article/K000163947
> 
> Changelog: https://nginx.org/en/CHANGES-1.30
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
