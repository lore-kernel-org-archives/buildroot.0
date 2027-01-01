Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5B606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SuYL+gUS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DE69406C9;
	Fri,  1 Jan 2027 23:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c_y1LSwfnCf1; Fri,  1 Jan 2027 23:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9CD5D4061F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845234;
	b=JQWFNUw9EuoYcAhiGvZ5vlXx/jNibjiN/zjW9Sfj8jkR8QTcBFRwIjb9J2GtC9KcnR4D
	 wLxw5yWAudurDdEgyxufLox0AQ3Awp8vwPpclmOU5xCWjwnCKihXHIPCzrJTix7T4iyOq
	 IUdn8G5oj69xAEehSxEsMeYSdbttIiuQDBDvON3eEHrednjOCge8pEEtR99v/BnUCRPgR
	 Sh4cJOhJfcX0X0PjFCdmfPh11iu+dvcglk+CWK2DiLcgplDASpwvRlUATie4Frw7kXuTK
	 4J847nkTMVp3K0ulgUQLWUFzEpaulvx8AMLsnRW1QZEZq/ZInyJYR4YiaAZLck3jD2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ligljgnALKTqF7QfiI4RQc+e5o/Y1mCfTvmRYfHRmkk=;
	b=OhYO5+at7/ZwSQSlzif4nM8c6Kd0vH4nNNWtosRLIphVe2zsc5osUroZt5LVhMlcmhXI
	 gAN4fY4MLrSZeNyY5QjjM+HzNbmaryraVnKWIcE1VmubCPg9ru0JT4IB4QDzRyiS7XFZ/
	 pYVPm/l04EJpEA4QnDJuNW/16ri6vrKgkjFgfCf/psEajf9qs/OXKRPDaNtie7peZJP2w
	 U6cbzgo4nHNiB2ZIt6zqFZfD91b6eWdud5IKZKc5/mS2X9gD/Hkhlbes2xIXtJQPZ3aC9
	 1NYX2YDTwCFOsKBYltRpcOKS8KlEVS4TV1fN8J0jh0fuLGTq0kRbddR8mqCJ5v4kzcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845234;
	bh=ligljgnALKTqF7QfiI4RQc+e5o/Y1mCfTvmRYfHRmkk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SuYL+gUSkkfvwYrONb7+ZAlHKnAr9JJMJSLko2Np2zB6FrURSbHulUSByl5zfZVYM
	 glq/C882cUg9RmWLOBqJbv1u56+L+ceEKOvI5CtslrwLq8gY4MIAErrftsOIO9Dlvl
	 IDPzTAcCj4LqNdnc6KUUnWapRZVjMLArXn666faWIhAvwjOBcIapUSTitcbk10s+RO
	 45gI5BcLKnsBB3gKRm40QumS//k9jjEbZ6Q0lgk7eYrenSdWF8TY3y8x49j8jA6sR1
	 rj0nT80MD5tfF98yRyvtv1jT0JTZ4uOQORr6etp+Sti1CWG1EvAqFd2a/ecXoT/nE9
	 cl/lDUm/fN00Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CD5D4061F;
	Fri,  1 Jan 2027 23:13:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62A93960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:13:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5432580BAA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yd9qL9ylyIXA for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8310C80AA9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8310C80AA9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:13:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6B1A1C6344C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:13:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 51F75608D0;
 Fri,  1 Jan 2027 23:13:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5AF4A11550051; Sat, 02 Jan 2027 00:13:49 +0100 (CET)
Date: Sat, 2 Jan 2027 00:13:48 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azgzKXGCwJu8_PtR@windsurf>
References: <20270101230506.3017824-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101230506.3017824-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/openntpd: update the libtls patch
 to the upstream commit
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

On Sat, Jan 02, 2027 at 12:05:06AM +0100, Yegor Yefremov wrote:
> The static libtls detection fix has been merged upstream unchanged, so
> replace the patch with the merged commit.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
