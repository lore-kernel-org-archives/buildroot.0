Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F168606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OaB85fX+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E492740902;
	Fri,  1 Jan 2027 23:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xYJWHMW-Ap0n; Fri,  1 Jan 2027 23:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 19B13407C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844737;
	b=Q1Mlwr/9B2IPO8/fyswcacQnHhUvU5iRCZhqwu7qh+XbsdznAJlvSoYPPVYyAvt0tzoL
	 8tn6O9E7OMzSKjH6PvVomNl+oyAgm9xsuO99LjO1aXa41iZAkTvMryhHNc3RjlGldbGk8
	 6D4PMRY5XcGXi8n/kGN0KAzoUBgtn4AUhU1OdrK8EsSsy9THXUm/ski3Qb13IU4t97vHv
	 Q4rb4CP0Z25dAceiM95hnNpUAQylks42L2f2ERcXxjRmNmj5YvOcb7hZUe5Q+RwtBC+IK
	 lONCNx01Xja99008FHrGlQg4roZO40QdaDElZY7wQQ+FVrEt++QUJE+zu+kggI48kBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844737;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=auKTAty59jq5e2isCqMtHyCB3YVNXVtLq2ojQcx9S9E=;
	b=VeOflBG1xYVSypQ9Fso8/16JB4/yCDcSm26fyGqxDmQXFGPosou4t+qsIXX0eIq8xo4w
	 BMtoQv0khzd035yWe37SVxTOSBUMhfFNUzNNtplC0j9lo48zIcZlKEmlMJXPk5NyGWl/5
	 uE+C0wbUOLRGJVEZITFWRKS2o3cEluWeInfUbYNGHvEmXwa0ADgVzdFDlNOXcLq7+KV69
	 ExbELWbFS2jEPty+60Uc8QyM7Xm6WMQG3cYA8Uf18yvBx/s6qqCQSSpWUJZJQ0jTrCbcT
	 2tW883r1BUqqtICZeX8uvJM+P34xjck191WW5rkIZnTwWbXgJzs34jp5XxcKgW5CbDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844737;
	bh=auKTAty59jq5e2isCqMtHyCB3YVNXVtLq2ojQcx9S9E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OaB85fX+PSPoF0IIy8KJT+vVvOyXG9/+NJixFUf9bgswWu6E6U2VgqkFzO+5TswOx
	 FQHgmpABT2YluZdmhY8fCRb6Fk+1jxAs5zNVoGE2gZR99j6bX4t4l9jXP2pYCh4mRN
	 YJFxojEPCFShjcawEoT+xlA5X+MQf8G+wX9BoftVhUTh4nTqbKvzsKWMbSMnpF66j1
	 ymqtkMwY2GBVBzbcVx9terx7uLtvgAt+GgnC+wZiqVWEtbdnerQFeu/pODtXrx1VKo
	 Rs7/fLp40BF345d/Q4eR4bLnJEinbFnRuz6uRg4BJZnhvMgwi5WrSrIOloR/W7wShO
	 984NMDrqgPieQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19B13407C2;
	Fri,  1 Jan 2027 23:05:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 30130D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 14CCF406C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H1Qk3KpNmIty for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:05:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 385E8406BF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 385E8406BF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DF2C01A03D6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AB103608D0;
 Fri,  1 Jan 2027 23:05:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A6F021155006C; Sat, 02 Jan 2027 00:05:30 +0100 (CET)
Date: Sat, 2 Jan 2027 00:05:30 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, "Yann E . MORIN" <yann.morin@orange.com>, 
 Fabio Estevam <festevam@gmail.com>
Message-ID: <azgxE4IEEQzB5ya8@windsurf>
References: <20270101230037.3008400-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101230037.3008400-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH]  package/{amazon-ecr-credential-helper,
 crucible, docker-credential-acr-env,
 docker-credential-gcr}: drop NPTL dependency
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

On Sat, Jan 02, 2027 at 12:00:37AM +0100, Yegor Yefremov wrote:
> These NPTL dependencies were added to work around the pthread_getattr_np()
> failure in Go's runtime/cgo on uClibc linuxthreads. None of these
> packages needs cgo, and since BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
> depends on NPTL, they are built with CGO_ENABLED=0 on linuxthreads.

Sorry, but I'm confused now. All those packages do not have a
dependency on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS, so they
will again start failing to build with your proposed change, no?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
