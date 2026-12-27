Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6F7606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Iz+MJ9Kq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A6098086C;
	Sun, 27 Dec 2026 20:43:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2c3ely70ph0j; Sun, 27 Dec 2026 20:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 65FEE80872
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404237;
	b=H8WhLa8IeuNi40PUlFWyfJNfIxbvGbrXB5GosoXw/kmJOKxFwSuZx4guI4dhszwhhSv/
	 2JOHmLczsjI0zgXt/o4D1dL3OiLp7vzPZMG8ear7eE/zR31uSRN4CfKfqEzwFBfLLE+Ac
	 p6N/1/6wFSmqgl8HEcewOxP4E/9aR0DYV8UsBSMp/2IQjYRKSmG3CSgrKJE4OBAzWFmot
	 d8kocSsHDiFUotOMPbsb+33HVhYj5sHgWgGjfYXNzEgSFO9/53QDbHd1VunqAFROMpkrT
	 SfzLfzw1ocJR/8lwG0qiutdHA9ffLR5yRcTAXSLiSQyhwC1KgG30+qIiMehNMyJEwdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lKZrbRDCci8oKK2XkBFojZxj3byWhjaVVsqnxpbNWVg=;
	b=ct5D+l4KFWUNNfkA+mpP1E/luxrjAmx1US3TYNY7zGQE7+sQtJIHHR+oBXuaErWdpVdd
	 rW2V8YsbUVD0SKTbY3cMFLNFy63fSSLdSYvfjpTElRdzrfQjIbRNo6z34sZBqX5Jgz5WP
	 TX5pqYOExxwuA/SPl5STPfdD+WaFN7Zjlv6+D/zBQmEheqU2oZlqBndxkUw9shJJyCv2r
	 PLXUaR8kEgtQIRzxMk4XxGvv69UoEqWqK+GsgKgcaDu5LU0GTGalxffivRgeByFhU2E49
	 3tNnMPXagdEUob1LF7xJPSBSmPcZC8Gj3VPUn/apXu+V7RxNY4Y6ZLbBkQmEjYKlu6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404237;
	bh=lKZrbRDCci8oKK2XkBFojZxj3byWhjaVVsqnxpbNWVg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Iz+MJ9KqW1LBgqUfq1RIn7QWuyHyENlK4n3LAvHFL+J7zEzGeRArdkvX4H8x7tS60
	 bGLp+CjeA4dr/bVlp9Sj7b3AJDIGHHadiSfWyxJdaAPfMlgJwWYZSqsLqAWfwIzk15
	 18yWk3SkjHBwnakhDS2CUJG1LhMuIeaMDx5iUG16BgA8rJEiRLbx9Am22Qr8xysZnH
	 EVf9ATg2Zal+aS+RVmEGoQlG3ywgJcu9YFSCTeSNCWqk4gxm/5cBVINHwjbwa58um0
	 d8Jo1yG7R3Ms1lJ6WXIZw1prExrs57VXYB4CB+Eryd/bj5Txkwchu2gOOUqG6Z1vxo
	 C9Cc2keISWGkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65FEE80872;
	Sun, 27 Dec 2026 20:43:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4886AD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A18A60615
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8LL3tsHVG0Ps for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B8915605F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B8915605F1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:43:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ADEA84E41AEA;
 Sun, 27 Dec 2026 20:43:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 84382604C9;
 Sun, 27 Dec 2026 20:43:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A88C611550051; Sun, 27 Dec 2026 21:43:50 +0100 (CET)
Date: Sun, 27 Dec 2026 21:43:50 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <azF4gtNyUpjLeCkC@windsurf>
References: <20261209185427.22172-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209185427.22172-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rdma-core: bump to version 66.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:54:26PM +0100, Giulio Benetti wrote:
> With CMake 4.x, rdma-core 62.0 fails to configure on 32-bit targets
> (and mips64 n32):
> 
>   Could NOT find Python (missing: Python_EXECUTABLE Interpreter)
>       Reason given by package:
>           Interpreter: Wrong architecture for the interpreter
>           ".../host/bin/python"
> 
> rdma-core always asked FindPython for the optional Development
> component. When Development is requested, FindPython checks that the
> pointer size of the interpreter matches the target's, which fails
> when the 64-bit host python is used for a 32-bit target. Buildroot
> only needs the interpreter, as pyverbs is disabled.
> 
> Upstream commit 690d20906cfc ("Build: Skip Python development without
> pyverbs"), part of 66.0, only looks for the interpreter when
> NO_PYVERBS is set, which fixes the issue.
> 
> The COPYING.GPL2 hash changed because the FSF postal address was
> replaced by its URL.
> 
> Release notes:
> https://github.com/linux-rdma/rdma-core/releases/tag/v66.0
> 
> Fixes:
> https://autobuild.buildroot.org/results/419/419dfa7e2d0965300dedac4a8b06bedf05826fea
> https://autobuild.buildroot.org/results/87f/87fac1aaaf67f34054dd58d8a1557e3058767a99
> 
> Assisted-By: Claude Opus 5.5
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
