Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34145606A32F
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 01:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l9dDiBJb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 052A48128E;
	Sun, 20 Dec 2026 01:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id laikKdUp30if; Sun, 20 Dec 2026 01:18:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 372CF8125E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797729527;
	b=hJ4pfUJ3tXmYSlq/5wc0b8KsWugkB4DbI4+DPgW7uOLfjhigoZ5Z7xNGjdu20/CKZQBT
	 BZmTviNSXKcrUqm1kk58+SL9JDTqYGGrEBV6mU3xHsVcm2A+l/AUsXiX2ylO1tUWKKzxu
	 UG6EapCVazZgFcsRntw+tOvOTP1ZuyUokyI0XY5M64U7/2HMcPtVP+guySRJ3eHGKGAXJ
	 7gLIYXyh8pRVsSb6HIvaSb+f7JgFfb9CWLiYVwPGSCXaLGNJW/m/VXw7MmbpUj/Q/iXqL
	 2vM0VKWxfN2oXDRH+LucH71jeDXcAy+s/Qy35mE8lesoqS5YEkzwgk0X2pPilUG4n/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797729527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KoqRPQxmltqz48D9w8mg8aJtcuWqzofcIFtpbq1HGho=;
	b=ScdWwO2I/lNayZFL+IwNerNza0dv4ds5P3IiE/ys5RN3/PCr7PsfA7ljf0YNYHPiEqLB
	 y2ekya/uhIc13UPp1O27vLqrerCNpKO6fcioWeD+Ze5DPMQPlX0sSjGxnUT03VJspQf7K
	 9PXKzpDFQjQbdDYeaFAkoAvZMF3ue0bXJETKlVscgbaQ/WUwQXiPsvvFJ13joxvR8/1Up
	 IkbrtbqAMc/5QoRpn5uEKTXNqc3OVa65fPLMRRZ53cPKTIJihHnWpyAmifoCIiCdBg7MK
	 eVaeuk3XM77TQBhJ8qqbkDN/ZvHacFi8hWwSDttREIMrU+NMiyCxg/6RSygUEGLWsHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797729527;
	bh=KoqRPQxmltqz48D9w8mg8aJtcuWqzofcIFtpbq1HGho=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=l9dDiBJb7kAwNFgEV9T7j8a3nTPcgSNeISwyAQBaC1FoVq4Pb28ww9lVV877rzVqT
	 5/50CPRnJE9rJdZCDl1HWy4SNzgh0wiqralemJ+IeikGr1qDdxY+Jh/JOXNHjuNz5j
	 qftU2eeEfS5v567D35b1PN8Gmu1lcIabvIQ2tfgSE7gz2D/yZAa99vNWoCOa+FQdVg
	 HkGLhxb4QkGlA0h/AcQMB6oKiuVdYmg/pY3zNI3qMdJ9VCkTlfUySbtg1ny1Vf8pUV
	 inXwgIW4IQ9/rjUOvVjHuyaKJ5uF2jUZQIzisoGfXthDbIrsFLIxo28dWVh0CsubWA
	 9E+9/AEize3ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 372CF8125E;
	Sun, 20 Dec 2026 01:18:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3490DE4E
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1AC2E406AC
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0dndBZEkcNjc for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 01:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBB00406A4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DBB00406A4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:43 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id BA7172C82661;
 Sun, 20 Dec 2026 02:18:41 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Sun, 20 Dec 2026 02:18:30 +0100
Message-ID: <20261220011832.252127-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b7816d7cd645d85c59cea13f6a2e53c45b40bcab.1797694348.git.giulio.benetti@benettiengineering.com>
References: <b7816d7cd645d85c59cea13f6a2e53c45b40bcab.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 08/15] package/dovecot: fix build with
 Lua 5.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 16:32, Giulio Benetti wrote:
> Lua 5.5 added a parameter to lua_newstate(), so the build fails:
>
> dlua-script.c:256:21: error: too few arguments to function 'lua_newstate'; expected 3, have 2
>
> Backport upstream patch to fix this.
>
> Fixes:
> https://autobuild.buildroot.org/results/372/372c53173625dec94390f9b8fc3e289148bb88d2/
>
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
