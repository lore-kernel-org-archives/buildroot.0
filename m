Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E409D606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nByQocrh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC31E40475;
	Wed, 23 Dec 2026 21:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yauuGs5lycht; Wed, 23 Dec 2026 21:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D379A40519
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062197;
	b=VMBRS3AWNAL5W2SDaFIUgBPqCvgkfyMY+xy1p3Uy//ns10+x+0p1bIB7HYF9PT1R5KAY
	 m7RlpYd5q6K24GuYhXLv7EMZ3yyvO+E9h2+qyEu8KmYUKu9opQUPqHC7Ja8Dr1yldXrKT
	 D2UACPjoa/+a+hEOoUGNq07a0U4m/lWc1OGnYFxXMoWO9nu15FpKFx26954v3i67JnN8t
	 y4kC5R+0U0rukH42txXe4gGOunPJElpvvnknBNy8YZWy+nMguqqSy/If4CmwHYZurhxwS
	 j6x1CnYukhe2XTmTVz+iAKK8fI7916TcLFMJEH1Z1oqC+IaIJrCJQbiUxw9p4yuVgaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Hzekfg1MtqfMwRyfHyY+VF/KbTw8OAz50SwwIo053fE=;
	b=hp0YtDxlhmiYHp/nhxSDC0Z7yBJzJrlhGDgkpzVY81wE/4Z7xBZv0C+GK/awceUH0wV1
	 j/qCmjSAqv/MtpqJ9RTEwWHaIJYW8tXOqRp7+YqcJOXDxv1q9t8Dbf2oaWndspq+k58ni
	 DYbCPVkw1jYrBc2mKIU1XD90anm+wcMqnyty+BTi4wuKSXlTJcTxzdgoWlhNlO8H7Ri79
	 3uBSKMvk2HkgRXf3NqT2/rEduz/3fmHrZbHSVdDhRnl8rLC+GhDZX2MHNa3DeXXk88qRu
	 EhvrOMx5H2eHV+eafu1dffQPPXNvhHzExz/SddJg0O2Uce2ZoGZcZ1bYFNipeNrnU8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062197;
	bh=Hzekfg1MtqfMwRyfHyY+VF/KbTw8OAz50SwwIo053fE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nByQocrhTnFTu//Ewv6m1U2UNtyhw4gpTA0D6xK6Ul1WBCJrJNo8T+ssva/4LCGiI
	 /Q2aHhx+YGISXbdz4EeInymN40PTOQplG60+/mqzjUeqGyMstlXETxTDrQQVapANlh
	 5GFnoBz65dc3hlPm58rfsx8hFJoXWIgt+G4JVBeM7NSBSIAgsxcBzEqJySQXi8IwuK
	 WncybdG68rAcLXEebCOKsqdWVOkE3AsDI4Sp9T0iBMrcQACB54fsvoTdppbVytcGpJ
	 Uf+rcibu9twzOVbY/bl0k238W+36Vd1/J9H3xvn274bRv8NoQWLU+7RR790DQ7zwLJ
	 yyAAKNJzCmCUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D379A40519;
	Wed, 23 Dec 2026 21:43:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D6061A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:43:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F4624011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kZzKWLRpvKZU for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 69EC1400E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 69EC1400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:43:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3E307C0D610;
 Wed, 23 Dec 2026 21:43:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D520A6088F;
 Wed, 23 Dec 2026 21:43:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 502B3103C0F75; Wed, 23 Dec 2026 22:43:07 +0100 (CET)
Date: Wed, 23 Dec 2026 22:43:06 +0100
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Message-ID: <ayxAZnGxI5lv6gJQ@windsurf>
References: <20261223213458.1897801-1-yann.morin.1998@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223213458.1897801-1-yann.morin.1998@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/pocketpy: add comment about missing
 toolchain dependnecies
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:34:58PM +0100, Yann E. MORIN via buildroot wrote:
> Since it was introduced in 669f28ac0b45 (package/pocketpy: new package),
> missing C++ or shared libs dependencies were not reported with a
> comment, as is usually the case.
> 
> Add that comment now.
> 
> While at it, move the architectture dependency first in the main symbol,
> to better match main symbol and comment dependencies ordering, and as
> docuemnted in the manual [0].
> 
> [0] https://buildroot.org/downloads/manual/manual.html#_literal_config_in_literal_file
> 
> Signed-off-by: Yann E. MORIN <yann.morin.1998@free.fr>
> Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>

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
