Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E00606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LRRzblC7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C36BE81EE9;
	Tue,  1 Dec 2026 22:27:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x6b1vnpRLqSk; Tue,  1 Dec 2026 22:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F23D681ED3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164054;
	b=CxTdrv4JXZwAqqMU56AC3aQwFjMB3N6BrjAKv6QXWflG/aZ7LGIpBH/dwcAwDm4I8VZD
	 vGGe9P5mqKa3bTraBpFTSwVL9h1avXojToLY4T1igR89hnwv4YdTxkl4r1E55LEieChSr
	 Kp1EcxD/J/uQSD7y5RN2aSDVA0CN2mwu9SxceaZ06MCyk0eTUFzPln0tcHKzzH1XgcWIR
	 0kHoJ1tutZaHzyIln79xd4GH4Xf5+q8tmlatEm5YpxeDuWmNnWbG8b/p1Zhhdq6oF9BUt
	 d19IqgwaINf9LhB9lbzp/Uu045xUD5zlKkvMrwch/C9wnOZT5HM6O0/9kQ6DvtbTIrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=vUKK4y/h/4Dbjkhz+Zt3LxnWfrPDxJG4Jc8jC124hSY=;
	b=H3KYheL9BjGVpKznflGVm3d836rsiAxDO09vfzKktaiaNPvjU1eg+aJG/OYv6cMnYsMF
	 6BcRnOykT4iffQKzwa4Xa2plLvUjlgIJkRiNJ9cA0grU1urLucNdJRwRHq9Y74a8QweDy
	 gWO8ubXoCb7Vym95hkqq0tkUa2umSwqXHfAPMSO+Kt6UCCUC0Up9QFrCAvqVfV52XBERu
	 s4DRy41PIDdc2EAZRJvPC9FIdYvNUyVzPor6gpPdqyAQ/EZpnSc6W8CJIUPsslqogSOyk
	 DQz+tI7c5q2vTwxIoJCa+lsH0zKdvfZksejIRBEsq1AIRe7ENXiozwAUzgw9oH6Ajiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164054;
	bh=vUKK4y/h/4Dbjkhz+Zt3LxnWfrPDxJG4Jc8jC124hSY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LRRzblC7NSDFry5DPk1pVUh16fVcLKCvuQPmQ5ZXvuFW42jYQb4ZvcWUIkDFWAdt7
	 R9jkvMCk3uM94ja4vsn0Z8gQGkH+DsR2vxRHhyA3uNDn4G9GFyYrRJcaoaLnkB1HtV
	 y0EH1cQYPWqO+Sf34z00obzDaz144TEGZBm+AWqzRlMlB2HRAS0hcfxZ5S1fktGR37
	 cFkq9E+whFybVZtrfKjySN6kB5NSuOf70T35wikLtMp2r+qtceI/Zd4IGyT13NQM+x
	 5Ny90l/DQi93EJBRlns21H4pexXJPljjB36wRJZG12GOmZFy8yRw4dHNZBCGFISQtx
	 oPB0EOm/sAzyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F23D681ED3;
	Tue,  1 Dec 2026 22:27:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E67F42E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4310608BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oKKcCCTKntah for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:27:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 013FA6089F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 013FA6089F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:31 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 24CFE13F86E;
 Tue,  1 Dec 2026 23:27:29 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:27:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:27:29 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-18-james.hilliard1@gmail.com>
References: <20261201020116.1873731-18-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <764311c42eab28cef7e23ce4b54ca99c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-fonttools: security bump to
 version 4.69.1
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

On 01/12/2026 02:59, James Hilliard wrote:
> Bound decompression of WOFF and WOFF2 font data and metadata to
> prevent memory exhaustion.
> 
> https://github.com/fonttools/fonttools/releases/tag/4.69.0
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
