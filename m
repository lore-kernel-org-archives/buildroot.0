Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC390606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PvYLe4vQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C23A280E0F;
	Wed, 23 Dec 2026 20:30:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGFBjMoETtq8; Wed, 23 Dec 2026 20:30:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E56E280C88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798057846;
	b=aYlscmU8f5ZyUchu9b8IA09UCAU/7BbomKoyRLKlhYsE/riX72k+TuscGXsDafbI0xrP
	 Xlos4VPfSwv1BOkIHjoZyD47SmVjk1htnBcdGW5AeevYt+ZtmWINFU2v2PrvWJZUb2vPE
	 xu6oa+zrKoCzSd/AoIiLo1VUFs57fObV//q07k8fPtIg/yrhZWlPZRpbXZUkX7VWlbCpd
	 Gv21gSSjsZPoetrU9db8Jiz+CKctdD9uG3IKTQaJXHnqTYC5sl4HC/uARJjSMK2WqgDBE
	 HrwlNiQ68bZL9gVX601S5T+NrewsiGGJWcguGoFEUzjCAfsQa6JBOrpG10L5rFBRunw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798057846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=O34I5VrJdmQRTkaBCBtFIpyFVV6WyFugldRmBPSyGPc=;
	b=S8OzRlE9gb3AvCiMjBJDAFjLBa2Ac2NCiNjwFbkJRRlY+mnRqM+mT/+k4B3Crjufwu6R
	 iPjL1SA98FiTFPuGZ4OVWMNKDagUgSBIo43YfbKGCZ1NALXKzGbIRN84cMJQ4G55X0qIB
	 B2zwcjEm7mAgzrFLtdqSq1s6sdU1NtWadxJjzXZ1oFYJdU+t8Z6x5nzezCBVonw0QaxUg
	 zPTR6LU9DY1Jg/09j5MQhwKfoNgFPfLjspksBXsKcvsvJhh1zYfw/CwYgq3vklcu8bxv0
	 6lDzWX1Se04BI+ZVzGrC/DntqlRzIwIjbdDTad4ugsMUTVH35uiJo1w5zIu7hmI52Jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798057846;
	bh=O34I5VrJdmQRTkaBCBtFIpyFVV6WyFugldRmBPSyGPc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PvYLe4vQD7RtNstTOyUlODTH3q54NmckGIVRLoprHeO/nOLiA+1BGtVOQmy0Zqzha
	 KZwZIWoCdbFSxLeYeHjQjxFCrrSVMJpBO3bSHwmQvBH689aovbnZDObdPn/sOxAfo/
	 wT4iurq0IwLbzaudBeDNTLBb3SyvQyJ2H9afRPntwLZSmmhwlFV4KsoA0PVX4ZqBxv
	 6c9gYlC8OZv9REU5OD9bMPomjERl7pE76RX8IvWMwjb478N577MF/AY3Qz9+fYyQkj
	 6lNMzV/R7FhbBvb59/4WE//Xc7kQKAsHpkKHwDUQN6qnY1WUKzTRudGjJhKHwQJAOy
	 AroeQlQHBpkzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E56E280C88;
	Wed, 23 Dec 2026 20:30:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 72673345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:30:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6F6EE40568
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:30:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqUWCFlM5h28 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:30:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CE41D40338
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE41D40338
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:30:42 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 2DAEB2003BE;
 Wed, 23 Dec 2026 21:30:38 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 21:30:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 21:30:38 +0100
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com
In-Reply-To: <20261214181619.949942-1-dario.binacchi@amarulasolutions.com>
References: <20261214181619.949942-1-dario.binacchi@amarulasolutions.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <195f4422042d156dd23caf026c28164c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/pocketpy: bump to version 2.2.1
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

On 14/12/2026 19:16, Dario Binacchi wrote:
> Packaging changes:
> 
> - pocketpy now requires CMake 3.20 [1], so select
>   BR2_HOST_CMAKE_AT_LEAST_3_20.
> - The math functions are now built from sources derived from
>   OpenLibm [2], whose notices are collected in
>   3rd/openlibm/LICENSE.txt. Add this file to the license files and
>   BSD-2-Clause and SunPro to the licenses.
> - The math code needs binary64 evaluation, so on 32-bit x86 the
>   build system passes -msse2 -mfpmath=sse to the compiler [3]. Add
>   a dependency on SSE2 on i386 and propagate it to canopenterm,
>   which selects pocketpy.
> 
> Release notes:
> https://github.com/pocketpy/pocketpy/releases/tag/v2.2.1
> 
> [1] 
> https://github.com/pocketpy/pocketpy/commit/4a64b56f12cd2ac8bc884a48d6c3ec50971e9113
> [2] 
> https://github.com/pocketpy/pocketpy/commit/c036e638cdee5f837c5b4b8a4beb76f726ae59b4
> [3] 
> https://github.com/pocketpy/pocketpy/commit/ad177b0f5532f95352968f90319acb3ceca7cce2
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
