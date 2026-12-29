Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672D1606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rB0tq3mK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4155080C68;
	Tue, 29 Dec 2026 10:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Adr6463S6pPi; Tue, 29 Dec 2026 10:55:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6222280C4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798541717;
	b=buhp+mttECGfYlTYjbiN2D1qSUyGv6jx/dmy+C0ubnD8ShVfOLpW5gUI1t2rfpW3pZKF
	 5AiRXlBgBgXQu2UBMhUTWI0ihTvbrVuUo8u4WouctPfTUsHc2PsX9bWOxUe18Xvtp/AQW
	 XIrNYrjmvavgGB9JpI3k3Lkb97O921E1vNf4CN4lKwTJ2Es/hRdLaCSNYre3nEB17GQrB
	 sh9gvwdkEXYiyUBztFSD0LscsGUzB3xqCMMfOlfpiF6mpWVXWpRQW6nD2QRrwTet18lvx
	 PjwIiuMwPRY8tJ00R+91ZUf7dt+bJ11dIyke6VXyNB8p5WL7B+vGgvoHsondX/jRcGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JjbVif+tDoPjDNNdgLSVHGJnjuPcm7Fv1eDl1deJKH4=;
	b=NWgki4VxAyhDqGE+DfiSaVVu+uriI/JkZRF6HBAF6cTBsS9nyeETex+HROG+ZnjI6WbJ
	 99VgMM+tUEBfGPleDIFTNjWuLHgCS63AaxrHZCnonXk9r1r+v2nO3XKer0USm0uwS663+
	 7/T0hISw5qAGcN0DdwD+TtYaTZY0DLAkmCx0w/PzwOBAHTXua2raOJYnNpULJ+MQqD7JI
	 ZRdvHh3+85KOlV1nxcCJpekCwMlnj+hjdMVFnNNuI0LxHP1jdEAUwWvPIMcb+KqS39dF/
	 eC9EYvJaapEkx+z0JRznP751qQr7Dxp1wQfGrDq1OL/Bllid1Nfx27ubTNmKRTcwOYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798541717;
	bh=JjbVif+tDoPjDNNdgLSVHGJnjuPcm7Fv1eDl1deJKH4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rB0tq3mK506Q3cQkxOCcnzU1fIpJbUVmIwhCFR9cr/CFSqirVgyP6mrPgN+uGXnbW
	 xuA6e5mPWPQnnstwgv9ufrK3XoKeAmlLxZzjciO+2dn9jWD2RrZ5/kWrcPjecBZGbM
	 ahLrcYgYMONpQ3BAn+i0br12NsgLGor6Mq2ysZ7EtYrpCvSg3iMbezXoQHtnVwBNMk
	 Z+ST9VS4Ldj9qsWklLJRJafS0mn24iSdZO9eqXEySyn5nlKzxcj5ou/l9j1FwI+sdB
	 sbqjAXRvR6Lq7YHz6W4zPeT83kRESBYyz8ZJadRxxqpqnDFQcMn0dc6t2M3ioFtPrO
	 q2tF4g0nPvmtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6222280C4E;
	Tue, 29 Dec 2026 10:55:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62D921A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:55:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 486D180C4E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbpTptaORmir for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 45DF280C3B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 45DF280C3B
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:55:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A12BE1A1C92
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:55:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5F2C160775;
 Tue, 29 Dec 2026 10:55:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F203E11550076; Tue, 29 Dec 2026 11:55:10 +0100 (CET)
Date: Tue, 29 Dec 2026 11:55:10 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Mario Rugiero <mrugiero@gmail.com>
Message-ID: <azORdchN-9UAcVAN@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-12-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-12-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 12/16] package/ratpoison: fix build with GCC
 15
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:39:41AM +0100, Giulio Benetti wrote:
> GCC 15 defaults to C23, which the getopt implementation bundled with
> ratpoison predates. When the C library does not define
> __GNU_LIBRARY__, e.g. musl, getopt.h declares getopt() without a
> prototype, which C23 treats as taking no arguments:
> 
>   ./getopt.h:108:12: error: conflicting types for 'getopt'; have 'int(void)'
> 
> getopt.c also uses old-style function definitions, which C23 removed.
> Upstream has had no commit since 2021, so build with -std=gnu17 when
> using GCC >= 15, as done for other packages.
> 
> Fixes:
> https://autobuild.buildroot.org/results/368d6300fb094c90df7f85f0b42a231769d3f4bb
> 
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks! However, ratpoison has seen 0 commits since
2021... so to be honest I'm wondering if it shouldn't be removed.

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
