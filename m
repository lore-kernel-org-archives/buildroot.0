Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76505606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jsyjMcbx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52CD081EE3;
	Tue,  1 Dec 2026 22:26:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qf08TN5jpOng; Tue,  1 Dec 2026 22:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B53381ED4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163991;
	b=UlUmDc9nAFMe0qBqy2M4mPsIZpp6uCQq8qraTm+kYoucsc7X73a94JOzas/ElDOeB63z
	 8iE2L/rfISYhcLYwTKfECisvx6R6M0ytSSj67Uq06dQWOVRe7GOmpJe4aGGPumht97uZC
	 KHA2/kvB2Y17Z6nJQHCZX8HxD+yFrg9Uap9Tm2rO3UId++7xqT9Rf84ZMdlKFO2gR/E4V
	 A0l5s4t1FvV5FO5CG0dClfa+CfBgvKac3UIn/+LB41gC7C1p8HSDqLP4mdoWVBindfB8L
	 j5Vha0PlTKnPcXHuIScoA+eAhF0Hj7yx4RcI/f4nlha6goPZRN+U2+fcQoF1BuRaDMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=rfy9bCcJyqA4Qq+YZ719ewSyJbuChaJiAKxU4S4Mh8U=;
	b=S2OBO9Tkvrx+8aNhxlLZ+JXIIx68cHLUCdbTbotGMOb9cXiBtclrYIx9ZH6QPnACF97b
	 G24DinhpVt6JTv+A0tSAhJBJkiTHpO2I30d+M/sxwRafV+9wvNCVVXGteTSha8yjkN86C
	 fnc7rQwlPpDusjxmHhWI8ShrAlizihC8ohdHNg/D61uTEaOsIY5uMdqrki5gsoWpRkrlw
	 p5obHX65uY22OaiNMY4OmZ5h+zNBPB6mhhF/R9C5aHmLYY182dyaje9q4XStS4JilMFhJ
	 yjBerzyhL2b00OzexJYvZ0zjoh0EFVYm1oXjHfX+cDz1vv+4YTEWSolEJi2mL0rquFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796163991;
	bh=rfy9bCcJyqA4Qq+YZ719ewSyJbuChaJiAKxU4S4Mh8U=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jsyjMcbxk6HJ8T12cLzoy1kRpEb04f2AHYgbmy1U6TN0NEAiGGrW/wC2Llz1y/+Qy
	 D9WB0KZ3o2kx1AAwo5v84Y/v0iT8KETUzxOSGlHH4Z+rTSUDSA2OUzBTbWLJtwvidu
	 8JOTEAntbxVHM4DJmF2ZKckeZRKEEZFa+/GJl88uAWq8oGzcDhUI24a4EYPGpIBsdP
	 zmnKbROKl642TQfU13ZMJgd1uHoJWkwMhej7MMiLDFVSHJwAzijLPN/ary0BlNDt27
	 A00pTft77y1+I5pFB7uaM1HXQlJjkKhkqPlhUz5enmvz9EgDUQQqC3i+Viqc2SRIdd
	 Mg9WIaNhci0mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B53381ED4;
	Tue,  1 Dec 2026 22:26:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D0220AFC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C22784018D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0cOaIBYvDtHh for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B43A14008A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B43A14008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:26:29 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 846C078035B;
 Tue,  1 Dec 2026 23:26:26 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:26:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:26:26 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201002025.1461003-12-james.hilliard1@gmail.com>
References: <20261201002025.1461003-12-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <fc662f2e49a0da0c10ad6171197debc6@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-tornado: security bump to
 version 6.6.1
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

On 01/12/2026 01:20, James Hilliard wrote:
> Fix CVE-2026-126347: the open redirect check in RedirectHandler did
> not cover all redirect paths.
> 
> https://github.com/tornadoweb/tornado/security/advisories/GHSA-5cjw-f85j-cv6r
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
