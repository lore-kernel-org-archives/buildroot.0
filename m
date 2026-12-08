Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F038C606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 13:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P9PrMYZ1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC4D3405BD;
	Tue,  8 Dec 2026 13:50:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fs9xBXlgBVk0; Tue,  8 Dec 2026 13:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 053084059B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796737829;
	b=YuMy422X/EiueEKtiqO7YIjTXEBAw7eEaFwywGqI6sLrk9ShkKORccYd1E08tclPd6TZ
	 W2YNzejXGrIJB+i2zl82l7+IbKsFmHXoAjR/HwqH1TDZkJFpHUtIMG2Ab+DZqvMRoRA8O
	 qv9kKMRPzIHZKTaCN/7rE/gPt0zDELGISbNBFasWifKb//amH9sB2tF8QsM+/BABLs/0V
	 U/l6rA8eTTG0Csl4QUrrMOKw6jMnZXh+Fx3q06R4UdiCmcg+8U0OJS//O9ih7UZG/C1FG
	 C95o0DKJUOmc+BwT1de7PdDEifqL/32bVIdZw5RNvd6RWmQ4LjVH2hFjsAAAFTjg2/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796737829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:Date:To:
	 Cc:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=rlOkfYG4ncPLz/nKa2d75Sa2Ld9j+7BGwUEBdLGGp1o=;
	b=FB4uWIn+dR+/QnLJ6l5sd++GQx1nfcoB+m3Mubwe0cLboogrQuL5U6U45auanVMrAl/A
	 BIPpBSdAWxwFKIt8AOXnPWqJBMrqexdnEVPrDDdo6gfSTWIZ5n2hVP/aM6axHYUezJAe5
	 QHtYDjGqIiDs/STFWWuqbO7yohGuDo+A6ciiUO8O23cCpLmWHc+v4Dv4O+sZA3laK18rm
	 9R8FogMtsKb3biFN2Uqw/iMdBy3HdrtJeZjAHP/dz8UbZFyV6akH+ElMkfaRBsCJjqOAb
	 ewsyHx0egbsMCpbqS+EPKjiekeS1DyFxefqcTxTpxPpTXvEweU5/43EE0dohkmB0Isw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796737829;
	bh=rlOkfYG4ncPLz/nKa2d75Sa2Ld9j+7BGwUEBdLGGp1o=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=P9PrMYZ11UZBaj3ZVcabKg2aQSCStH7Sey5mWyGpAVW8R9xN5DkqF53VTh6Ti6PXb
	 1LWlvAzjOEAJHYPhAMiVvEV+pXqclMTimXKDgylgvHCrLWPOSDG84EMAYaIIBvLCmX
	 3zdg/JjD+EhypmanQn6m8r1czmIECrNyEiyDaC/O9xjnyI9jeKDlLHSCM3BLTDOi6Q
	 EOZWrwUOhtQ7lAv7yFxHTnA+OaH740Df8UvTTv/omCE3zlgoBeS19olREiik3B9rmJ
	 +DttV50K+F2uegYC/WXKpQ8XCBWIBPKF6nyRLNCWsRGWwxzGUN1dSGeMahEgmr2bnd
	 KnGax2vNvITfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 053084059B;
	Tue,  8 Dec 2026 13:50:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 67C9825C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:50:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4D1B24059B
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:50:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uGT5ORKH6Uyr for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 13:50:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 727184055D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 727184055D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:50:23 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796737822; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:WKAKQuNn9MPUlcAblu5kS3uU3Vnb
 FILTd+yiQrHcV4nJlqQdAdnLs7KGgt7lzfkh+D9lkwczb8MkmKGJLkP5LGxSDtOwhkkKupCsz1q
 TYEK4kHpZXgR8SS5sLQd91tQrNqGF/DBY8JW4qe1sNCa/jONcjmRZX3aQLacHpHPtY/Oiwb90Cq
 4LhHBHm5LvV+gxh/W30udsvhufF6kDgGW/gwlJUbHV6rwljHjoLQR59bu+phIOPGJPnJrm4bL4M
 /Kxu+5LERVWmvk9btj7YCvS9nezhOYUDd8fGt58v8tLYiWoQy6hqCQwo+RjwHZfBmcMoZ/S2FxC
 ygNN/qz3O5V4NQ==;
Message-Instance: m=1; h=sha256: /IO0vu1TiualbFvt/YqZGgJUta7uk4jLT4Lds1eA304=:
 0hs8iJBNiJbindJBv0FhLIeFZG/VtBVuDuYfO3EHiLo=, sha512:
 Xqu3yobpGTwQWix/vBQJppujY2ju7PyHkFuzFRq9a9KiXyDFW+FB+xnz/id3JhqCWPQx2K0sb18DlTUK8jcnvA==:
 DqVsjIUz+VD7dVX617ZnZOSCCVDhyJm8gAXaZ5VHVcpDIsw/meDSLBAFjKWny4Yro5ZaUrKVjUCJ6fyXHGlFdg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MQvCv-1xq8gF20pD-00Xx6s; Tue, 08
 Dec 2026 14:50:20 +0100
Date: Tue, 8 Dec 2026 14:50:19 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Titouan Christophe
 <titouan.christophe@mind.be>, Thomas Perale <thomas.perale@mind.be>
Message-ID: <20261208145019.7ef7c553@pc-1>
In-Reply-To: <01517521-5eaa-4028-8e9f-c12e8e03a26e@bubu1.eu>
References: <20261206185228.366739-1-ps.report@gmx.net>
 <01517521-5eaa-4028-8e9f-c12e8e03a26e@bubu1.eu>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.53; x86_64-suse-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:NejmLrOB6UNptnuKQ4L9NIIzzyGmHS2FobzsYNZMYyHFgBaFyhn
 EWRKLSwvHEoXLBX5rtrwBwuFYA7Be8c80k5nUGF+zqlw7deJIY273KlSK0HC48PHl3VJUrc
 ZSdjKrozLuenyVSirShj1XRRR1pK2aGBHZpXitECmELIEI89AMnGHnxgPCi4zGT6wMW7Ren
 d6171luvSWaC7fL/7SS1A==
UI-OutboundReport: notjunk:1;M01:P0:r1CnECrJDrE=;Jh33VUPMmsweeuPzuYipKzkcdzE
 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
Subject: Re: [Buildroot] [PATCH v4] package/nghttp2: bump version to 1.71.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Marcus,

On Tue, 8 Dec 2026 14:36:00 +0100, Marcus Hoffmann <buildroot@bubu1.eu> wrote:

> On 12/6/26 19:52, Peter Seiderer via buildroot wrote:
> > - bump version to 1.71.1 (for details see [1])
> > 
> > [1]https://github.com/nghttp2/nghttp2/releases/tag/v1.71.0
> > 
> > Signed-off-by: Peter Seiderer<ps.report@gmx.net>
> > ---  
> 
> Applied to master, thanks! (This is bumping to v1.71.0 not v1.71.1, so I 
> fixed that)

Ups, thanks for catching/fixing another typo ;-)

Regards,
Peter

> 
> @Stable maintainers: This is not marked as a security bump and upstream 
> doesn't have any advisories. But looking through the changes, it does 
> look like it carries a bunch of security-adjacent/security hardening 
> changes to tls and core http2 code, so maybe this is a good candidate  
> for backporting anyway?
> 
> Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
