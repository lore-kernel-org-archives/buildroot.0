Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BBE606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=szV+JyY1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F18408098A;
	Fri,  1 Jan 2027 11:11:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U6wEE0i1My3H; Fri,  1 Jan 2027 11:11:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EF9C980B03
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798801916;
	b=JoxHeDi9bohQn3eBTz9d8RRSOn3EL1SOVKchvM7GbT1TPp68PCcGuhp0zfmKty1DjjBq
	 lBthAN2c9/Gwi2k/mWRxXR+mgBcWWOZ3ffPz3BXV9urS+//+1x3QwH5NwEYblbZJJKB47
	 DmXm5kf6TVmQDO/wGndwsgLOhP3vWOkSXYAjctLLCrq1gCVoh6k1phCGN86ui+uCSVC8K
	 23Y7TjXxLxCy4kO4Rvs6l1MzPgg66xp0XhEQ/TPnKv/Fk3Ku3M2Oha0zvEP69qlzuAZAM
	 vwRFoIutLdGyNPb+By0ygCGdmn0Jl6FL+oYHxsnWtl2rG5lf9Hyibj2nPv1FID12U3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798801916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=7F/sUaCkfBI6TW4RSRPwJ8Zte1MM7oZ+qx8AqyoDqM0=;
	b=KZnxRkjngf4cJlUPGv7M/ndPIV1GHahkrGAjsi4pR2aNZ2iFVJM4nN8qn4zZhL5XSLeB
	 o7z6khiByPRlgKE4H3npmmZDCcifO0lxn7ez2CZb2hxWkcBbrmjbR08XIu3Qvcglyfi6p
	 HDv8gZPulY+TCV2nbwUHGMvFI3yBfIFQ4Urxo7qQzOLhL+LSzkNmzcIqb1r8s9VDfUZ4d
	 BZOSeMzD23vquZYrA95Ry6Oke2+VKnvCWIlvMEHZGffycq7ac1nVDmwOgz/24gZzYUpxP
	 bB3SWqfI0FP615G3iZws3RCpMiRSdsufpTp6wtmbnbZDVh4cSAWD9ZtQXwuJyu5EqmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798801916;
	bh=7F/sUaCkfBI6TW4RSRPwJ8Zte1MM7oZ+qx8AqyoDqM0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=szV+JyY1sVBGjjpIB51Am32bbkIxCyEo4/rFxc+9pTcDkQkBfXDiS+HsiVEFrqfDJ
	 IS23R6bu6rc3ImW30j/8CWennwjBn+E0dtso8Cxwjc89RcqDxLWiaaSxtyB9Vyobwv
	 rk3U96iVxsMPDVlcLfmhFE1i9u11P2WuGv+DQuDMDYibOQtsAhW+UWHe+G9Mkv/aWu
	 nlFqACcZ/yj3K8XP182l03or9bgqwl0q+NtKlaOdn4x6T+pyvTY7tmoeEetzZLhMwP
	 vsHTr6qrhGAY6aIlTbvooM28uX21VJUeLUPnBX92kqb6weCJtsNJR90ARWQ1hLKiAo
	 tCgs6o6syf0vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF9C980B03;
	Fri,  1 Jan 2027 11:11:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8560B3C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:11:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6AEE5400C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uIUzu3r-dipN for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:11:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 084EF40055
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 084EF40055
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:11:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id D1A2C2003C8;
 Fri,  1 Jan 2027 12:11:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 01 Jan 2027 12:11:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:11:47 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <179873315493.813190.14378481379525811461@benettiengineering.com>
References: <179873315493.813190.14378481379525811461@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <603763f2b8df8c4aefae452a8cad4391@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/oath-toolkit: security bump to
 version 2.6.16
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 17:05, Giulio Benetti wrote:
> Fixes the following vulnerabilities in libpskc:
> 
> - CVE-2026-109117: PSKC signature verification bypass (fixed in 2.6.15)
>   https://oath-toolkit.codeberg.page/CVE-2026-109117.html
> 
> - CVE-2026-160970: libpskc could use values not covered by the PSKC
>   signature, and crashed on empty StartDate, ExpiryDate or KeyUsage
>   fields (fixed in 2.6.16)
>   
> https://lists.gnu.org/archive/html/oath-toolkit-help/2026-12/msg00002.html
> 
> Version 2.6.16 also fixes the build of pam_oath with static libraries.
> pam_oath.c is then also built without PIC, and used struct pam_module,
> which linux-pam removed in version 1.3.0:
> 
>   pam_oath.c:579:8: error: variable '_pam_oath_modstruct' has 
> initializer but incomplete type
> 
> Release notes:
> https://lists.gnu.org/archive/html/oath-toolkit-help/2026-12/msg00000.html
> 
> Fixes: 7334d8169766 ("package/oath-toolkit: new package")
> Fixes: 
> https://autobuild.buildroot.org/results/804/80417fd62e49ed2a903c9429ef14f47e70c18d10/
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
