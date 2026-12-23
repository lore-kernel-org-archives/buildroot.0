Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0B8606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nXM/jmtc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7395A40BC2;
	Wed, 23 Dec 2026 20:20:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNDI1vXbzgPO; Wed, 23 Dec 2026 20:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A60540BAC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798057211;
	b=OGkpvhYJn/TV3BNv8RSRLkvg56L76OMVaXp573ghbSvMvIi8ZcZjCxR14QLbg756b8Is
	 dVzdVJQxBN8vIhTKlfg9c3EjzLo/ICPYny3WUWwQO+G3swOwi4epNtKCefjddr53fkYSD
	 3SmC/kmHmVzrS2fSoCwFwpBcl106iLer9Tpy3/1TQuApgs98J/zp6CcIvTFHoAlDZ+04W
	 WTFUk89qnn0ybPtUWVxHyr0ie2BEdVjTbB/E41nY4nsGqihM7mFNp5YeVLp03pglW+etw
	 K7yyGa04cw5KgOgfTddZ6v/0OOaukp7yqNx17o4R0fiDkWqF+E0o7AfpIAe6WXVTE0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798057211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kYO1NhVijrWDGrimvA9YUWZlLh/PoUhAFWoGVFvpSSo=;
	b=HjxlnX9iEDFVwotQg5lmE+eq0nLs1Cltkz9vL3tezWc7sRqBcNjZSJGVX1RV1PoG9uJM
	 kvF0yHJBLmnKUKPp3YhcgIGT0GhphseyDJcjR5LbOpWpCvJXizsE0EBNYYIKYuFy+LRMb
	 RrJ3W5DCe2upU/5Rti//O1SnoeiP6XlQCdq7ACoDz0MLPcnXdQTW3Dc8HRlVHHMn0hN5K
	 4dPUVTiCzieMbpGx8XlD5XJrclfN9FEnnK4FYFHBpoTfrsA1CXlyWcJ1jDLr4HwVeeEf5
	 ojRwwvc6wiYjuROUXfOZiwDSx/dxmVZ0TjSBEXdeue1P4IdvsZsUzWoW5ePBbciR52w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798057211;
	bh=kYO1NhVijrWDGrimvA9YUWZlLh/PoUhAFWoGVFvpSSo=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nXM/jmtc8vQApHOZNiSIEkHfAIykQd6lVwSFpfAsP25plpTVEbFNlJeCrppsAZDZs
	 Z6tTEdTv7yxyU4ATmeIerxwV6+2xx/F7GSofZz3SehxiXWCNhfinWRNILrkpo3Ao/Y
	 QMXstdAc37NMYr/IGn0MBDDteDljwAw8oPtYVo+DSUCkOqAR5T15qzudwJormEzRvc
	 oNJEXa+YNtlHXlt6TtNLWeePIf8lTomoeQw7cOlkQp35deL0cIHWrbY/Hr4hDbRC7c
	 X6reOxYHiSpRGreSC18jrSYok7E4F8HUZhqudh61LcWlWWRZayuAcQQVos+tQMDWYY
	 nywFxPqgn7OZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A60540BAC;
	Wed, 23 Dec 2026 20:20:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E81CF389
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:20:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CDAC4401F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0VC9FE3otpw for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:20:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8C3C640149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C3C640149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:20:07 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id E1D4813F86E;
 Wed, 23 Dec 2026 21:20:03 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 21:20:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 21:20:03 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org, Jagan Teki <jagan@amarulasolutions.com>
In-Reply-To: <20261223181949.3763170-1-geomatsi@gmail.com>
References: <20261223181949.3763170-1-geomatsi@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <ebcc2e14bcb8576137419d2089a32738@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 0/2] orangepi: bsp updates, part 1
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

Thanks for the patch.

On 23/12/2026 19:19, Sergey Matyukevich wrote:
> Hi Peter and All,
> 
> This is the first part of semi-irregular Christmas updates for several
> OrangePi boards. This time update suggests the following changes:
> - Linux kernel updated to the latest v7.4 (latest, not LTS this time)

Any specific reason to take the 7.4 non-LTS series?

The 7.3 series has just been announced to be LTS:
https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=5e27fae6ccecb8d85221c87e600e028eec755dcb

If there is no specific reason, maybe it would be better to
take this 7.3 LTS. It will be easier to maintain in Buildroot
and its LTS branches too.

> - U-Boot updated to 2026.10
> - ATF updated to 2.14
> - switch to stable Bootlin glibc toolchain
> 
> Testing:
> - build both configurations in Buildroot default docker
> - boot both boards
> 
> Regards,
> Sergey

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
