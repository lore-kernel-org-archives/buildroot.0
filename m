Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3848606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QN1BThuE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8497F80C1C;
	Fri,  1 Jan 2027 18:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTHIBvUEaeRL; Fri,  1 Jan 2027 18:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BBD9D80BEC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798828483;
	b=BQuOPnw/xcjOKZGy+TNiQ1un2ePQr4O6itickP0ZWIee3KkTWMqqYybJEFK/dL0i7XYE
	 0PQArGjYcz/+Mx7252CcsUbDac9+2+dRfN1R0umzqUnu80pizoUX8/gnH1NFQGnqqyKAF
	 /RVr7ohHkRZs5y+lrr89Vxdg9QYHN02UPfvECtHbW7A1XX2qfET94L3Tsk+AFCkpLFajP
	 OAb7x3wzqIoycfjDGyS1fHoRcPgzTc62MsPuWQpfLDXVBZqUwbf//6CynxfV7bP5/I4Ue
	 UOYdGH1TmXfuf0L1H4nADbM0niPWtPJmMznwfdGBWLnYzaVJYVsPnnuJDV/32YK+Dzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798828483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CTSxL+4LbqHZi+I8s1Fn+kM+tZkRFDGsBTOfcXVXDds=;
	b=nMK4IFHGrx+BMpxXrmzmvych9shiazcYOxiHaJmush+pMbL+l0fqQbF9f4uz+250ufWV
	 PatFSG2NsYR8Bzni9HvdTMVXmdpRUKsuL6xm8fl6vL0xMlHLTf3oowU+TYZSbxZvwqcaz
	 o1/oRzq3V9FBfFauTgR/gR4axjXqSn1KAOLZLrlgMkjuQMS9/HgRo+n/pVEKQhkjXlsPK
	 xN+NM04brGFnFC6x6aheh3Bx8BoPAKs1cVeizeTAxI1zd2qo8FaHispdlUT4/wI2X1grF
	 Cw9YEPN0CWjDmS2RVk4022DZk0yzSN6FPDnBN0cd+1y2TLz6wYF7uBm8RMhZ+bcE1Jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798828483;
	bh=CTSxL+4LbqHZi+I8s1Fn+kM+tZkRFDGsBTOfcXVXDds=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QN1BThuE07rcRUDHj5A8EvyazAWh2ZzS0kd3nb4YpbXLNCo6w23wpHZo2jCpaWC00
	 JuHOuhLLWMOGgYKYQmuawnCWHxLvQXvhMYj8uz2yFUz28sTMVH61KPmqsQwyXuu8Gq
	 tXXFrvLw0131mMzYF0yNR4kLs+x3kK7p52u6rK2lBF7IclStcVpeh/5BhJfQ+S2qXW
	 SyKbgbJAn05VqK6cWfN/PKkyUHLB6Ac6ic1dxLv4lm0+VZHtrWSWjYn81VoJF1Lgi5
	 CqMIBQ3DBUpwRQKNpGBl3HCX1UXdWH7v9SVzpkxstuTqH6eZKCacRxG4kPTTbtXZxB
	 xhjB8/IznRxKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBD9D80BEC;
	Fri,  1 Jan 2027 18:34:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9297AD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8400780BEC
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3w51dCi9-JMD for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 82B5D80B33
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 82B5D80B33
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:34:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 413AEC63443;
 Fri,  1 Jan 2027 18:34:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2AE56608D0;
 Fri,  1 Jan 2027 18:34:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3727D11550051; Fri, 01 Jan 2027 19:34:36 +0100 (CET)
Date: Fri, 1 Jan 2027 19:34:35 +0100
To: Pieterjan Camerlynck <pieterjanca@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azfxuCjyqaDs6ZE6@windsurf>
References: <20261120101039.3397958-1-pieterjanca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261120101039.3397958-1-pieterjanca@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH next] package/synergy: remove package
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 11:10:38AM +0100, Pieterjan Camerlynck wrote:
> Buildroot packages synergy 2.0.12-beta, a beta of Synergy 2, which was
> discontinued upstream [1]. Its symless/synergy-core repository is gone
> from GitHub, so the package only builds from the sources.buildroot.net
> backup.
> 
> The synergy codebase lives on as Deskflow [2], but switching to it is
> not a simple bump: it requires Qt6, libei and libportal, the latter two
> not being packaged in Buildroot. The legacy option therefore does not
> select a replacement.
> 
> [1] https://symless.com/synergy/news/synergy-3-beta-launch
> [2] https://github.com/symless/synergy
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Pieterjan Camerlynck <pieterjanca@gmail.com>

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
