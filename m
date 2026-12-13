Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B87B606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 11:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f33cak/X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96350606C5;
	Sun, 13 Dec 2026 11:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZIRtYCySC-Y; Sun, 13 Dec 2026 11:06:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6B5B6068A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797159971;
	b=tHfz9rZQ3oB4v0I4ymM44YHNLyI77wgM/9E/vrnWmoWqhDugdDcGlVV7uC4XfT8XF7ra
	 00tD4Nd4hn3QnJ+Jh3eNtf28qsQPYNYyzLP/pIebM2KXqPI0Xg4xbddhGWOXykhT3r0lw
	 ect0NmpiaKs+XvimntX9WUA2BfvX4/gIXaYxOsajovd5VRu/MtqfO8pc93klw5rdvKFjw
	 5mQxZtpugLoiFWYqp5geqHm/VQ9DlaoaCIXDo9DuNEPxD+HzKzPiSmPTjnS4WFdMHRh3o
	 XTNEvlyz4ckeYHJSc/er33aCBXGscNnbrsp/wqa18Q6cJbpztlm5k3cJdpLrTC8SjtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797159971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=70iyC4HskmVSyXF7+QPHbGc0bdBWyAwGFWktOf6ns4E=;
	b=SVaDKm4qb2PAFdgmhHjB6K0WDcDUULXOwcrqLCPjMBYe0qZuXp+xi6W2UvJZyvD6/rGC
	 uFezo9gBITsouLKtYpFaChcgcLZRDUuabIEaoTdaYhM2uhVs4jwmcfzKM0iYV0n5xRTAj
	 PEH8z09i7Oea3rwRpK3R2mHReEQUpesntFSWoo2RIP2UM+44XtiHWA/09IZqRcL9xyDeE
	 xMpA2Ebn+s8jlQvv8NYpzaVg6v3bukW/eNAH99msajO0uG0asPT5jPV19krsvnG+7UiF0
	 ltYu6B2CQzJvrW17+SJHcGJD1EPNkperU62ZqAjf0RPRBO6LsAuZ3doCA/5UYpDa+qw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797159971;
	bh=70iyC4HskmVSyXF7+QPHbGc0bdBWyAwGFWktOf6ns4E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=f33cak/XiyR/OTK6UljLTN+u8VZW3D1lUWgydhMQwG62KPZih9jgYtQdtWWkvFSH7
	 oH68Ik7+zi/818hRMq+sV4I1V8nqkz+shVlOzVakKu1WJqhYpL2EUVeXkHN5/v7o8A
	 Kas+zM9KMtJkYu66uS4n+C1rebGq3naED4AVw3kCNdLHUZJPeRQkXvMZKfEVZLcMMF
	 O4t8Ma6fmEq123xFrean/A0veb4YdU/Oe9rSFGdrpqjCZk7M3OZleEOF34lG8fG+LZ
	 7fdNN5HdBnttQitCfTR7NLS+2+8GrAmmxVfOagh2/pIeX3D4MpsWLeh5fy7fyHCw9B
	 K5rHyD4mZ38Ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6B5B6068A;
	Sun, 13 Dec 2026 11:06:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 632A292E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:06:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 48BED40726
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:06:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YzYQmYSluReN for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 11:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A684040721
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A684040721
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:06:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 245934E4199F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:06:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E14E260887;
 Sun, 13 Dec 2026 11:06:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E078011ED00DB; Sun, 13 Dec 2026 12:06:02 +0100 (CET)
Date: Sun, 13 Dec 2026 12:06:01 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Message-ID: <ax58CmbOXejNDjKx@windsurf>
References: <20261213104547.71141-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213104547.71141-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: remove package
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

On Sun, Dec 13, 2026 at 11:45:46AM +0100, Bernd Kuhls wrote:
> This unmaintained package is removed based on Fiona's analysis:
> 
> "Considering the last upstream commit was 2018, last upstream release
>  2015, and it's a library no other packages depend on, I'm inclined to
>  say: Just remove it instead of worrying about patches!"
> https://lists.buildroot.org/pipermail/buildroot/2026-December/818517.html
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Acked-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
