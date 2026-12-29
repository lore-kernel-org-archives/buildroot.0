Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5203606A685
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZridnEn6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F819806FF;
	Tue, 29 Dec 2026 09:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A4g49uHrm55T; Tue, 29 Dec 2026 09:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3EFC0808D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798535962;
	b=rytAA/wqVbrkEKvMpWqKV0qG066NNEnVY6is+fUPXiUZX0aSmemb1ViS1eIpFg2uNJ3k
	 lRAuju0RscwStQdQjWjri3VXzAb5F9j7G3dFX0epHKxbODg+DpZIhWe4D6LM02rSUHC0H
	 d7THjAO/PA7DdVZgibDzUU2bx+3eDXZA8VaXhY6p3QoTU69wMHGPEV+cCcW6Ix4oZlo7A
	 VtHcfarkafn7UsOhTO6ET28nFsTPNEl3xVG/y59plI8yMYjW/iDz9L2HNuk0wSS2s4gL5
	 I8M/0zFEiucGdKs/5+UphxMf532vSkTAL8f2izTAp1wjih10gVq9+aARhbSwVLwtd0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798535962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DHQk9/7vAhejbDSMmMGImNLmiR6y3aF3jUqoJoci4CA=;
	b=RyS8lQbmZCyv5GDKQS1Q4XuZuTxX3r/je897rhs37VOMZoLbz+5+o1G4JF9Zdk+MjyAD
	 968J/9zwczp5QGrvZ+snAzvVOU89Jp03pnTI5EMxBqJiimCMTiWh7bseMsNqRiPZ8OPXz
	 2K0BviamCkgjhtf++Ca+VLk4Q4rSPPmcfhztOt1jidES+RS7rDjH0Qye4LSe3cIugyeen
	 JlGT3IONqojWkMWKm5FPRGWfJHt6Og5Z2MWZgH4Xw/NDtboElBXVyPxI0wDDMaVWyIa7p
	 UgC6HBRVc6a1kDnxrFmt1dNoFTi+mdia6dlzXFsBmwTUl2K/BOpfJ5usNXpcyw21H3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798535962;
	bh=DHQk9/7vAhejbDSMmMGImNLmiR6y3aF3jUqoJoci4CA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZridnEn6iqXApvhUN3/l7lHyRdXkY/qrYzA6xoanfkq7+016kb8qsrGeG8XAL3KO9
	 bVclUAd0unHJmywEwjL77y/mVheU+NjexMF07pXoTl+Ya8TFmYxvFiu78p7cixz7JM
	 Erq9kbJV32UnUuA3CsVosIhJQivLGfLMREFduInf2gJqkTg3IzMsjnTlcqwxC19Vmt
	 odElTEAzttIYcvyRq3GWKH2EkNOUsHDk61GjoW/YUeDkIxFAonVqq0YMyZ/Zpl2Y1d
	 g6frBibfAj4xvnv7efgDGvUOJiEf5SlcRL1d320JFyX7m8r1ADI46g884momaAunms
	 zAwmJS0RDjFmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EFC0808D3;
	Tue, 29 Dec 2026 09:19:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F037249E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:19:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EDB32403F6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:19:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nY85sW7DSIam for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:19:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E9CE2403AA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E9CE2403AA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:19:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8CEBD4E41B0E;
 Tue, 29 Dec 2026 09:19:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6118460772;
 Tue, 29 Dec 2026 09:19:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A56DA11550051; Tue, 29 Dec 2026 10:19:13 +0100 (CET)
Date: Tue, 29 Dec 2026 10:19:13 +0100
To: Xukai Wang <kingxukai@zohomail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Marcus Hoffmann <bubu@bubu1.eu>
Message-ID: <azN60eaZZ5pjXgrB@windsurf>
References: <20261228163833.137317-1-kingxukai@zohomail.com>
 <20261228164813.137644-1-kingxukai@zohomail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228164813.137644-1-kingxukai@zohomail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/python-farama-notifications: add
 missing host-python-wheel dependency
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Thanks for the patch! One question below.

On Tue, Dec 29, 2026 at 12:48:13AM +0800, Xukai Wang via buildroot wrote:
> Since commit 13b242fdaf77, host-python-setuptools no longer depends
> on host-python-wheel.
> 
> However, python-farama-notifications explicitly lists wheel as a
> build requirement in its pyproject.toml, causing the build to fail
> when host-python-wheel is not available.

And does python-farama-notifications's pyproject.toml lists wheel
because it's really needed, or it's an oversight from upstream?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
