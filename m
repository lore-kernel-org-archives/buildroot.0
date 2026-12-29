Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B50606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Eaf63gu0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A936740525;
	Tue, 29 Dec 2026 21:14:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCh2eFIc30WF; Tue, 29 Dec 2026 21:14:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BF7414051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578852;
	b=rIVoLzq4NGbd7fzRdN7OouABFG4FheiVEqfIAaKSjgtSXbesvht6iXNbztiK2jPcJyLY
	 lPwv7k4386UVR1T15NR0JyeclS6pcU4pMw7m5Td3SP0bHDRGTJYWEmVg5ODCbQ/0tiDDj
	 7ol/Uxo/a1If2hp+foCqgKSKAW6riD8i8WWEaQXlP2eAo2qO0+gLygUDlrdVd+UAh0n8H
	 TynFwOjuKhgEFqI5hhoeHJ8NePcmVDGNcExtH7qxnWYcR81KGPRMhfTaj3h42/aYD+pUy
	 OpnBX4WIvB14KygR3JCJLA293R+5mHIpiZBi+d+Mq+8WB0/2HB45/OMS8jHgckTMrLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qpz3W5OOwLyfXwzxmCGjV6V/tZ6WAlmYgns4VES3JQo=;
	b=Lfx4eHYGpLq1WjcUijkXMVRhuRPiVbwfpK/zE1T1ZecTU0dUyaiVNqbBh62WOEdg9MoI
	 xgBGlGcd3Ftlbs9mlUB+w8kkMD5BPE/kTL8Kfv2kaZaVbQlxUgK9t+ddppmtBDAHgUQB5
	 40/2EHEN9SjR39wnZsdlrnMooFzY3RKkxLXGABguBD/ABXGl0Woh4uAIs7s0A20oe2MgI
	 BAkwHkS28Yk+0dBQHCKsezLulMr7Amza1bD+4lrFfKQQFqYf6C68BvcKvA7zk9F62JEja
	 xJokG6bqG6P6Bcc/HHQhTxnRreRdrm/Rb1/mMSsB2wm+oIIUX0/reHbB0MU1hHfwFTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578852;
	bh=qpz3W5OOwLyfXwzxmCGjV6V/tZ6WAlmYgns4VES3JQo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Eaf63gu0IXmWWY8uQOdhO3sAFtj7zIAgNhbXyISbLtvpokMzxzUqmpPY9dqiNTZdP
	 J1CicPg/IipJtnaO6EEL96rgDpXDL5UGGAYUY7WRVcL5srkztst/V3H15wztx2aBxs
	 kFDcR2EEcYtUeWDW8eODsBztPMy6lxE21CqhZwd6Z6dXXMlHipRnFmXy2q49lFU2tu
	 LqI1h/4JDidWot86jHexoxnLJsCnNN1kxKcz2NyOKeZYs6yTvQ4EYrZpLta+Bh8M3x
	 aVlV0sB5/AX0wOghyrIS6141BXMXkzwESgvC2mQY7KctsjwL2C1fOCHO+CtaCuaqlY
	 nCZktI5NdWzKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF7414051A;
	Tue, 29 Dec 2026 21:14:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BFBA43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:14:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 01C11401D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:14:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ASzZ4NPzCskK for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:14:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2900740127
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2900740127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:14:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6B180C1BDE0;
 Tue, 29 Dec 2026 21:14:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1DAF5604CB;
 Tue, 29 Dec 2026 21:14:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 911F611550051; Tue, 29 Dec 2026 22:14:02 +0100 (CET)
Date: Tue, 29 Dec 2026 22:14:02 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQilpEI93WngQaX@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-11-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-11-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 11/11] package/yq: bump to version 4.54.3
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

On Sat, Dec 05, 2026 at 03:03:09PM +0100, Thomas Devoogdt wrote:
> Release:
> https://github.com/mikefarah/yq/releases/tag/v4.54.3
> 
> Update the Buildroot Go-vendored source archive hash.
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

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
