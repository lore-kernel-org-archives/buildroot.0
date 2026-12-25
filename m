Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82408606A323
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ocfSjfks
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B5AC60631;
	Fri, 25 Dec 2026 14:06:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZeZdAksj8V8G; Fri, 25 Dec 2026 14:06:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70D1260649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207562;
	b=RIR0V/CQQx6MB28Ndb6zQem2A5vVHKfZvgjXCt/ei88DDsfhz6almB6PCfoR2+3d1+Sk
	 JAZRIuiEJMu8a428WU89XjS7lPzDd3LRS4/qQnf9Ye8tN2bc3B9qQGKzkPPPsrEZbaC+e
	 wGYY8LJGXdglPpgVOeR1JgqKZyQqfV649MlafnP2fbkBY0eGWn7d7/aOOvAAsEhBvGHKZ
	 xg3U09ntE6SRYYpijlxrdNGL4qNmdPKNE61Q3kCiW7Y+ovlIcfXwS3n6eAqIGcySpJq2P
	 w1fmoIgu12I1qLP5Sr+ZmA7CoiGjCYzuhIFiDqSDgaYSKNhM3l0nCYph55Qw0vMu+gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207562;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uVeXYIewO2ff4zyTa2CK1CG/9tv9gy6QzRZ1u9tB0iA=;
	b=lCl+EK3JIRmwtgzksWr3WnRnJBVtHW+PPfjE8vrT02U+f8o+aa+EF70qIujOGGS7+9Mq
	 pFiyws/Ziwd39cUqEBI5WXlrof1usE/KzBvZzD/rVcEz5YR5+ze7g4AOnCqQqo6FfqnZy
	 ryhVMELMMxGVhhAI1CAwX1rK7UcvIl4T8GrxwOlgnfuqtQBpdHl9X4Vd4FAelBHdlM/my
	 nPfgRsTJlsgi18mwkoM/GLFGDbJ+ZK4iInSJEEZyTuCLUbtAKMSYGxPiOFYIwkpwo0Hr7
	 qQ0FFgbVBMcbcYpE0tJkNIdIFmXEXctOXQyc/KXzbW/GrVuiPPmPyWQ/p7SyMVZGZgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207562;
	bh=uVeXYIewO2ff4zyTa2CK1CG/9tv9gy6QzRZ1u9tB0iA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ocfSjfksH2c96hDMoFFxC2VknL9QnspwZoXb/xPjkCTAd03b8IEYZggcyAd2VM2qx
	 XhmHhMnSnVOWP4/oDTUUh1JDkzPR6oGjHIJTiiyhXMNR2XyzNI6mNhKcTiym/U++qn
	 jYSh57KLKGlajOaO04+4YoWa0s3QboOL2LPs8YrrafLj3gJVzeiFrl4yx/NusnsIDF
	 MbZYkGb9HVDTnBYyENtKG8VPKAgwi4iUVDI3/Hlxe0QCD7XW5bpG3f1EMZn5B8KFYO
	 jAsCX0OmwsfxSHd97dSM4MeNzBudSV9rkmFOg6L2RVYngusjixS4ugPXsd6bHvvTkF
	 VJqD1hI5mQX3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70D1260649;
	Fri, 25 Dec 2026 14:06:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32FBA266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:06:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 248AD4074A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:06:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6N23WP6DLh5C for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:06:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2B5B840743
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2B5B840743
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:05:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 14BE81A1C08;
 Fri, 25 Dec 2026 14:05:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D1527602EC;
 Fri, 25 Dec 2026 14:05:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DCA371155006C; Fri, 25 Dec 2026 15:05:56 +0100 (CET)
Date: Fri, 25 Dec 2026 15:05:56 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay54LltlWr7ngBC5@windsurf>
References: <20261225134947.64959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225134947.64959-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/skeleton-init-systemd: fix deleting
 the copy of the target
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

On Fri, Dec 25, 2026 at 02:49:47PM +0100, Josef Schlehofer wrote:
> Since version 261, systemd sets the mode of the root directory to 0555
> in its tmpfiles.d. With glibc older than 2.39 and Linux 6.6 or newer, it
> calls fchmodat2() directly and fakeroot does not catch that. The real
> directory becomes read-only too, and the build fails when it deletes its
> copy of the target directory:

Wouldn't fixing fakeroot to support fchmodat2() be a better solution
to this problem?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
