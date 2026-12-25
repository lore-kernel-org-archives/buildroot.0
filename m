Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A2D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rl2UUFta
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 732A04048D;
	Fri, 25 Dec 2026 22:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PEVzwHnfwlnC; Fri, 25 Dec 2026 22:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 918F1404F7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798238608;
	b=UIJnoQ2wxaodfj/q9V2FBStacHPwd5npt2dV6LD2kL9fIUYrHkv0Oh2dFGH0lGMnrruK
	 GivCIUGeQAl41opPGSuItoOORfPvAzowTR10lTFNrZXtrFfEKNudWQh3C/s8SuHuKgQ18
	 DfjppPXb6HV4OD8yhf/kJp6vvbRHnxx95l93dMENZ0NOG9dl6iGuWvhZKnvipKBlS+N2c
	 hUE/KgTiV10TIIP9gKIeG+adEwoEqPXX+SjlgbHoCxz8k+npvjrK39gpoUV8rmx8hrLwA
	 tfFAebWuNxV6ZZFvKnwb40IyPIo/+iAy3qXJx+M45l90io7t66TGs6G03yrY1FBDkxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798238608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ryuflDhwWeMWvBrpUUY0mP+ducJB3yD/PP149eZW+3w=;
	b=jY4H0L91kxf+SwAZ3yOU2lY/xXgCiNBECE3mZ4yWEwix+Kt2g2f6KeEE3pdXSyW55sBT
	 EH5ybasMCW1QIuYvYjVc25RlxH6Aim2k3TxTeHvsSW9lP3bjk0blO7THlBbIGI2SaIv3z
	 0wS4cJVL23c7GCCiX1VCIKAKFlDn8xheZPrXLGi4bGQM8ON6Bw2qU/np/sUSxffC24pdl
	 apVGJZVekPL0Jc1qLXxx/cPWg1RXRHrzhC3Mmx8N+gvKW2DkmIw716yfOBbG7HL+dvN6m
	 slk0DB+cVXKIkrmF4vdgt284dUtRU81yM8C0Py3n8482GwSBgSL1ssDHMNvRofaerlg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798238608;
	bh=ryuflDhwWeMWvBrpUUY0mP+ducJB3yD/PP149eZW+3w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Rl2UUFtaZoHjv+WWBTKM1zjV9IJn4KD/nWw8p0TfoweYMu4av6MlOLZ7sNr5ATjvu
	 12pFDy0W9YMva57uXuZAzxb/yOwmePautUZuhwdTs6FGElUd/lB5E7mNXAiumttRjx
	 8rh9XxssPkbUfJKv8nJS1Uw+bvaRxsa4LhIlGI4TGl+NuG89qRBjNk0fx7gop/aOL+
	 6TBk4eBRUhHi2wnJN18aTw//kegPpnmdrwegORaTZmIM051fipZaNi3l9MBAaxfGuJ
	 6Hrxi1JzdVqCaD+sm8nVNf0r3QKaf9eVloikbfEQl3aYq1bMW8I5oD4BM5i28aRU18
	 tHR+BDe+5VCPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 918F1404F7;
	Fri, 25 Dec 2026 22:43:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F6DD22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:43:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7BC59400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VlWlFGQEYBwT for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 994AE40042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 994AE40042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:43:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B061B1A1C19
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:43:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 712BF602EC;
 Fri, 25 Dec 2026 22:43:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D346711550051; Fri, 25 Dec 2026 23:43:21 +0100 (CET)
Date: Fri, 25 Dec 2026 23:43:21 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay7xgBOn8XZtfvHC@windsurf>
References: <20261106102059.1407103-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106102059.1407103-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] support/misc/Vagrantfile: move to
 Ubuntu 26.04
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

On Fri, Nov 06, 2026 at 11:20:58AM +0100, Angelo Compagnucci wrote:
> Debian bullseye (11) reached the end of its LTS support on 2026-08-31,
> and the official boxes of the newer Debian releases are only built for
> libvirt.
> 
> Move to the Bento Ubuntu 26.04 box, as the same image is available for
> VirtualBox, VMware and libvirt:
> 
> https://portal.cloud.hashicorp.com/vagrant/discover/bento/ubuntu-26.04
> 
> While at it:
> - purge snapd, the Ubuntu management tools and the services not needed
>   in a build VM, to keep it minimal;
> - use the GNU install, Buildroot does not work with the uutils one;
> - install libncurses-dev (libncurses5-dev is gone), cpio, file and wget;
> - replace the vagrant-vbguest plugin, archived since 2023 and broken
>   with recent Vagrant versions, with the virtualbox-guest-utils package,
>   which uses the kernel drivers;
> - use the vmware_desktop provider name;
> - download the release over https.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Series applied to master, thanks!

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
