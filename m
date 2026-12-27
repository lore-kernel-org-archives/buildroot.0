Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9668606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RIrlhj+Q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1B856060C;
	Sun, 27 Dec 2026 22:42:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-B9KMe2CDnb; Sun, 27 Dec 2026 22:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4881605D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411332;
	b=OJ7ReOyBiEhgpnCYQkC7cdeEPG98yyePxRukpu+FDhP0nqTo+708dT2KrtYfxx/3OkZU
	 KgfoTvXXT01uq5s51dBEZQkY6zqc0ev3BkObt+UQSirwl/7t8DK2OTK7V0BPssKxTozUv
	 51etjmZwx+aq3DaFgOa9q5EhuEys8doN/DANnobUFm7PVzbZoGKO8uAGLyUmO8HTPmuY2
	 aE+ppjK2GJDF53+76HxvUQMUjp7clUzPaX1LHm0Om+aplMdyQmSRIVG/MykHSJl/wbXp2
	 9CRX63K4kzwUFoA+/ahOtgOaZGS3sMyOLzPtuRCQvAQZ28FwTQyCs0XjiGKwDoprOMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=kLpiIaALz4kso9MzccN9SSwmsW74L1yInKdr8HMhCe0=;
	b=bANgz8xGOFQh1GFAluPbLLnn9QqbG8Hwsd/0L6jnq97scmIZohsYV4WOlFs/3O2UF9OF
	 C7OePuxqkZ8daqrZXkXFr/uKy2q4Epd0+a38sKmJ4A7B5oYRMKpxnDU2PxLyoroqn0BhF
	 qkjSCcxfmOctfPDIMwqBLvIM5bwm+hwS03XVcd6VFzTyGvc2GjBGCJh8NLkxielhn2eKZ
	 iojQ3G9l1w/TESdemTW6aDxN78xiaSFUFckPcz7j6GezNrNM7nxMHfcf9RRC9Fz70seL0
	 5Bi1JOKLgCGyFZ8R0UXOcs/KdVx05D9lFwwxNiottYkXj73E99k/zBHKQo+ewOx69Pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411332;
	bh=kLpiIaALz4kso9MzccN9SSwmsW74L1yInKdr8HMhCe0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RIrlhj+QN1Bp+PWYRxSWIMMje3e4tzXGSE5+GYBU+otGaCN5SXYZnYvylUQsTauE6
	 KyCimTS45zAMdtEUU4GUAJz4wW+j3aQrV9mD2FItNorK2x3s8E3K8hOQqPPjP6Hapm
	 HDSNqh1nMefqEMoau7Ubhj+HVSduHG79FW0mZXRrTdqV8na4d36kY9wpvoJNYzE23l
	 RhljAIdTb+jBDvVsd2gKZD70LPuMX0vRaBF84aDa2QQL7FP8kjdx0eb0c0jcmh+hyA
	 4vFDbGJJrPb7SyQ2peg/2DGrmWs7z5k5tNGOE3kceN2uLPAiSCe8MI2w7Saqfezpp7
	 ketXcdA/tJW2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4881605D9;
	Sun, 27 Dec 2026 22:42:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7564FA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 734A18070E
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sIOOj-FJwCW1 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:42:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E68CB806D5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E68CB806D5
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 2E9F3C12D4D;
 Sun, 27 Dec 2026 22:42:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3AAAD604C9;
 Sun, 27 Dec 2026 22:42:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B8B1C11550051; Sun, 27 Dec 2026 23:42:05 +0100 (CET)
Date: Sun, 27 Dec 2026 23:42:05 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, paul.elder@ideasonboard.com, buildroot@bubu1.eu
Message-ID: <azGUOMCJq4ZnJzcR@windsurf>
References: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/2] package/raw2rgbpnm: fix build on
 32-bit architectures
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

On Thu, Dec 10, 2026 at 03:08:44PM +0100, Giulio Benetti wrote:
> raw2rgbpnm enables the werror meson option by default, and on 32-bit
> architectures, where long and unsigned int have the same size, the
> comparisons between the long file_size and unsigned int values trigger
> -Wsign-compare:
> 
> ../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
> ../raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
> 
> Add a patch, submitted upstream, that checks the file size against
> UINT_MAX right after ftell() and stores it in an unsigned int, so that
> all the comparisons are between unsigned values.
> 
> Fixes: 218a6b7a7440 ("package/raw2rgbpnm: new package")
> Fixes:
> https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/
> https://autobuild.buildroot.org/results/f1f/f1f070bc5ac72d8b0f2ed403273635b7459a9ae5/
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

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
