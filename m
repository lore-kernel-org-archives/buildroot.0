Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DC1606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 20:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EKjZYPyi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4487160EBE;
	Thu,  3 Dec 2026 20:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id An3qSkLQ138z; Thu,  3 Dec 2026 20:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39DA160DC0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796330979;
	b=e7JY5mehBz/2V7E9j0OWhaZdjUbD7gQsBfpUvBkAs8UvxTfovJsrGPcux2G/oMHwsVcR
	 IqlKwPtulybYoYRsYD36qbGA7XfPFOEWX/AjlbGaiWz5n6THnlxwC+kcEglrXpGDb6wnZ
	 hhaLko9HsPph22BF0xjo0/42dGF2JSUAsGVF49EGr7Sa8NngTorDkhx56f1Bi4YQyqZQo
	 003m+BUfF91sUAF8sID3LSKZgWPoOlIYtNr/uoGbZCmqw1P3yevI57aghUCHjtSUPRJYJ
	 /Qat5oNZ0t4TU1DYFqVj0xM/215knObsuiu/Q9wt/H443TA9hQ6GSWGlps4EiVYQy3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796330979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=QDve3BeVdQ5m8aiDNxf6MfDgYphYrGD4FluTjqA7n3Y=;
	b=A0I5E8ji3KFb6MoTC5RGK0sx0Oqu3eARaddDZzjSRVg2w94nWDMDrCIevwqJSsyWh+YR
	 mEuVBevYL/dTO5QrTVTjAhkpB9PR7yz5CJcmW3UFcF0iPmwvnGQ15jFPUmkbLVw4/gFRe
	 PB5+1GELlPmDW+qhQ7En+2oy91EM+BlchLIiGlaXSIK00ysoyQHFIpy4Kc6kQ5s3uz5VS
	 B496tkuADD4KaOTw4A4EaQyziqze63KMxHSTjYbJIRDcl4JKRwawY0Gg5apN0tTmLftUj
	 JkpzY8XNS4VAamgcqOMTctC0NNtcY38odJbq+Q4tVA4Ko9yVuIlGUqHC4EGSQ4JkLlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796330979;
	bh=QDve3BeVdQ5m8aiDNxf6MfDgYphYrGD4FluTjqA7n3Y=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EKjZYPyiS00YALQXgLmPedX5zZIqssJNJ/4d8r/RF/WgKE5g9NGPlcgpOKd5jdViF
	 JuBaHW+PIId/+2tfVp44seYe9dicrNVmHk9ijmxjtQg2ho1l6FrR3YK55bbPi8pC7z
	 DOmVNLmgExjkmI2E3rldp4X8bqDJZZWRKECEXgrx6x7bkd3+ZkkiuT9B5PbQ1RfarO
	 IMFXB59h0Nr/qB8ViXFBQXXG/p4COSM53ozyNFzuulEawx7hcMQZ39klLn+VI6n3yt
	 z24jow1G27p+TWUH+vKbd/nMykjCl9RhNk/1TN41C43LwiezEcStipap2S1ZKF6/CA
	 qT67oaeROHvcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39DA160DC0;
	Thu,  3 Dec 2026 20:49:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 55CEB39B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:49:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4451285E6D
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:49:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wFxZLvBz4FwS for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 20:49:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9370685E6B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9370685E6B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:49:35 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 2952678035B;
 Thu,  3 Dec 2026 21:49:31 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 03 Dec 2026 21:49:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 21:49:31 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org, David Bender <codehero@gmail.com>
In-Reply-To: <20261203135153.1733951-1-peter@korsgaard.com>
References: <20261203135153.1733951-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <bef2de4b37cfa5ef536f38313a28b2d6@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/openldap: drop outdated libnss
 support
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

On 03/12/2026 14:51, Peter Korsgaard wrote:
> Openldap no longer accepts --with-tls=moznss:
> 
> checking configure arguments... configure: error: bad value moznss for 
> --with-tls
> 
> This was dropped in openldap 2.5.0-alpha with commit a019e7fe1a6e 
> ("ITS#9207
> - Remove MozNSS code and documentation"):
> 
> https://github.com/openldap/openldap/commit/a019e7fe1a6e5c6621bbe66cec94a81825a5686d
> 
> Fixes:
> https://autobuild.buildroot.net/results/461aac1ccd7ae2b9e44254eed1d2c375bff357a0/
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
