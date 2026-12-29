Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C826A606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nz5YMowk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92F3980C9A;
	Tue, 29 Dec 2026 12:43:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sGPNvaa5Br3g; Tue, 29 Dec 2026 12:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7E5E380C5D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548216;
	b=TwEoxA3VPmCq0Qr2QWw89YMi6FwKtJcWFafSAyfvGTzEc/HTagkpkav0Awxmozz4q8IP
	 pCG0llIIlEzIvEccZ0VZlXqg0tdPBvTKqSsGK7lAdPGbo74SFCMrF4e6vgnLfMV2fOJ6C
	 fpCslUo87lDU6Ko4J1y/deYzCODr/KF1FYW4BPyF3saGcwxZXtDF6tjb6z3i5Yw0C4wKM
	 s7bJfbG/p0JUhr7FSoRZ9BtFqt1cbm0s/ULGgqF0/HU4Ot/9v7V5tVIi/Xwtgiwt5sn7l
	 DoCRU5dfmElI1bplv4uisju/yLIM4ApTWY/jFnSO1XaaJ9pXzgtvruxGJYAzHlKjVmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4DnXfcKLKsJ/HCwNQSNgXCkAdhT+HmCTJf5IJMu3sCw=;
	b=VzNE2PpDdtWOwrXZPBC0TnPHOnVHvMcYlRSjYn+UwezKnYNB2i28/3+Zb5IMjSYDmHqk
	 zUdQIIKOglnwH3Y4JIywaVQroB41l73iR81clKDJiBlJqFKJEvFd3wQNOYlW0bFhizIv6
	 ZxKmsFWOrNpKyRvAT4jMstiRdh/mWLKaxBV/z+1UaKH8gKegzyitpTdLjTPJNQcoGdzu9
	 gP6HagG+Vm7JmxtxhhoV/mNdLritOTzAcu1SNxA1gjQBPFUvpB6e25zuiDn/M3BuVV6hj
	 Dtzb7d48/HqRyRYZRn89o1z+HKv99wflDJ4JgWVoejQ70zU0pfRxFwAdAa26o5z9T7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548216;
	bh=4DnXfcKLKsJ/HCwNQSNgXCkAdhT+HmCTJf5IJMu3sCw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nz5YMowk2+IaxRbyMMCg4IH+57zPG8v2tbP4APPi4cY19drDahARYKvJkcp0PcVFe
	 xctgpo/VE8nuat299AaBDBkGXxBxZy5szo3Zsj98GXCSByN3NTwyzBToPb6QyhMU12
	 UsDntaiiIBhZOKERLVu5xoaqezvjH4JcTGfzY2RkCGc9HlnutgkyyDE5O+B3pFMoQv
	 aWb47kJwi4B7Yr0DBW2L9U84boebwvCpE2Qs6AYYMdyWQia/nHQfFjcMYAk2OkZeyk
	 PWTcvqaDgWLD6gPLsxgm5/B1Nw11+z078QLl0SCydeW8Urpzvlvh7Oyt2WCpjbIKvf
	 B0sGW9Vhscp/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E5E380C5D;
	Tue, 29 Dec 2026 12:43:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EEDD01A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D50D04006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R87lvpebFJ_O for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 22EE7400CC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 22EE7400CC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7BA5AC17B69
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2958860772;
 Tue, 29 Dec 2026 12:43:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D781311550051; Tue, 29 Dec 2026 13:43:28 +0100 (CET)
Date: Tue, 29 Dec 2026 13:43:28 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azOq7AxMhSHWThz-@windsurf>
References: <20261229122629.3921987-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229122629.3921987-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libcurl: set CA bundle with GnuTLS
 and mbedTLS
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

On Tue, Dec 29, 2026 at 01:26:29PM +0100, Angelo Compagnucci wrote:
> When cross-compiling, the curl configure script does not look for the
> CA certificates. With GnuTLS or mbedTLS, libcurl then has no default CA
> bundle, and HTTPS fails even with the ca-certificates package:
> - the certificate of the server cannot be verified
> - only programs that set the CA certificates themselves work
> 
> Pass the path of the bundle, as already done for OpenSSL and wolfSSL,
> but only when ca-certificates is selected. Without the file, a default
> bundle breaks the programs that set only their own CA directory.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
