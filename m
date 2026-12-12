Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD9E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qxaU2c5B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19B6680DEA;
	Sat, 12 Dec 2026 14:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ryMihxOPABFt; Sat, 12 Dec 2026 14:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D1D080D7F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797086602;
	b=a8cnXhCScHj2nRnsi0Zd4mnUI0aU9iUzxV81KfLvPtRR4ernV3iwzNCkrEsQcEM7if5f
	 FoE15X4dmdRs2SwFmWuLLATkMAr0MxYJW0CFXIQmr1EeB2YcyIrSDIMeGKF6a2VoUkGvW
	 38KZOd6o/EGQ+o/SyJTjF9++2Bu+dY6ZIRUBY0ci+tgGjYEzN8VKtmF9y5xEmQDXkfDnL
	 ghQMApVeA126gekP6vAY6jKcdSFbk00SXAJ4Nv1uZP4UKq405AWW2h6jfG48oryH5as7J
	 UN1wauoOgOkAmesyflFDUL/x6XHLZ5Q4jWPPHiprgWDFB8fnjJeMyjq/jQeqFiWItzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8BRU4Erj6paRwK3LC9mTF1M6y1Tb4p6gPsOTq3cMiLg=;
	b=Ce8TkG47YdIevsOxP3skSP/ERoe1LFwZ9zfgYeRCeMAhnFImfA+HSQLvyiwvrSLTpwCJ
	 1aMwKqYZ1a3Bd0oJUgAIBY1vRLMcOnLwGf/oNkjKnPkXq8i8+W4pYN604zS5+OHT49/T/
	 gL5KClU07x1DnMNYA2fvw6zYbJh0bpqyHY4bfmTKRrkBT59dFAZvcmYMpDSUaj6S9E9TY
	 dRGv2acaWWemWH/S75F35y+pDBd/HtLRT/HUq+ZIJvLMeGtcNrh6Jm4v27syolmkXbT9z
	 sj/6TrY+EWiH969z+33HQW1+2Nzzb+iCbLqpqv289CRRyrC7+87azUEHN2/tFPrbm0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797086602;
	bh=8BRU4Erj6paRwK3LC9mTF1M6y1Tb4p6gPsOTq3cMiLg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qxaU2c5BA2HFOPBE0QPFJAh73LQ2MSx9xiulkn/UTtuRBTqOzJWy02OwVi/jwr3L+
	 nJYF5pU5lXShA10oea87nhAIYi40CiU6IgRvng7GGdIuJriMzo6M3PMckWw7olTvUk
	 6uOMQj4ppe5Re8eTw58PptrHoR4024XLFvEIUQh2TQp+7fCACT3tJ1n+2DFj2DeHO3
	 cHwvxvnwc7XRaqok+EXYghbqIKO3bgXd7TJC6mQxa8Lwqrz3vtPiUethK5nIcSzk9W
	 kaTzDByF1MwEJYCTCQ3XszZySRgxd9a0aM5by68DWe+vO8GIP0PnbKO6zXt/kutUlP
	 hksG7ZNtFfIug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D1D080D7F;
	Sat, 12 Dec 2026 14:43:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 39515364
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:43:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F62A400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XrcoBTz9SkVd for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:43:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 049A440098
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 049A440098
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:43:18 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 19AD52003C6;
 Sat, 12 Dec 2026 15:43:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 12 Dec 2026 15:43:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 15:43:10 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>, Giulio Benetti
 <giulio.benetti@benettiengineering.com>, Marek Belisko
 <marek.belisko@open-nandra.com>, Simon Dawson <spdawson@gmail.com>, "Yann E
 . MORIN" <yann.morin@orange.com>
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <d950dc0624a188a1224af70af6411281@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v1 1/7] package/dbus: security bump version
 to 1.16.6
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 22:42, Peter Seiderer via buildroot wrote:
> - bump version to 1.16.6 (for details see [1])
> - fixes CVE-2026-143951, CVE-2026-143952
> - update pgp signature key hash
> 
> [1] https://gitlab.freedesktop.org/dbus/dbus/-/tags/dbus-1.16.6
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
