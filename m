Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YFf9GYk1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DBC480C04;
	Fri, 25 Dec 2026 13:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZ0SReHKdGay; Fri, 25 Dec 2026 13:57:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4C71980996
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207023;
	b=BSkWwh/MYfxwqlDjE0aBcTCuOHhgEFR7l9m4FnNFRJOP8RdzxTPxMwBEhD4GISTyhxeG
	 D3q9Vu95nQYs5kcYxAa52l2ujs22uias9o5WeZGKgc5arXrIXSy0JIUqqG8DsBZv1EzH1
	 IAe2cLjC3hUuVWXljkc7Xl9u+2tz9RbxOg6FAgdrHnwAYnTfIgX4T7pMnc/MjLTngMoUa
	 ttt3Dt0zTVNSWJJJXCiBqgowtOpQZVid3LASVC4ESRjc2kFDhcArFHXpQGYYxvBpBDBmn
	 MRZYmgrw9HPbUtkXPkBcZ5j5JsFTErz/pVkd7UaUIRKTm9X6DJz9YGCIz06HjVuqRcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3RZ8AuljdXhVQLz0HNY+sbQSssf4VXWr8xkyG7Q1OrI=;
	b=Q5uKyN8ysh3bIKNiyaEAaALM2wz/7kfqh2Tth9s0QV07xT7KaDFUg53b5tUPwKhLxBDk
	 R1E8DSJha05M9mVZmpnF8ATghhvIjiaVe+oD1Y8Potibjyw2ENgCQLusf8yxIA/D1Y33+
	 H4DsFZmWqr4MwOOYhPwGnH3jntB0rIiVmu5j/AgyJVp2pOh58NEwEKI9iHyuVHxMTI/+D
	 ZwP65DbMkK85sX+CGe9YgNv9K3utnjwGvGC8LF54je7V3W8AlbmJWxoTpsrtHto2QOqzn
	 Wk78E43ijjAbJW6ECvOKyfsCQp6/VSQo+5XABgDTIPez56xv77c01KUn8fqYhm7i4zA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207023;
	bh=3RZ8AuljdXhVQLz0HNY+sbQSssf4VXWr8xkyG7Q1OrI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YFf9GYk1jp4pbMleuQWfCeWcqHKLj197FU3OSUQp/2X7QaZnrp7sJRDfkY4d//9Ql
	 czkabelGemxuEQ9L/yOimgSF/0GHv/iXRsOaYRGm0giPwrz7MY21Z+PoIpo3I32ACV
	 YFtqaD3CkUA+O0VVk9DsuemX5Z8QyWcgmIk2Ga8j0EaLDEmIhiCbPZnXYBS+aUKgUc
	 K2qAFrKTHiPNw4QOIMrekNDHyLZxSf8H87nitovbNCD4hQAVzEC0cV9sQ6rhAX1ZqS
	 D3tknJt/B9UCACuEMdLT9kmIiyy5T2Fqxx24eRWowG0p2ovM6g6c0JCzPc7tnpSf80
	 Kunbrv41T3ptg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C71980996;
	Fri, 25 Dec 2026 13:57:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E53DF266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB70F8096F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjAuqgOeg2xm for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:57:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0A38380934
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A38380934
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:57:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id EF2CB1A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:56:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C3974602EC;
 Fri, 25 Dec 2026 13:56:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 73F7E11550070; Fri, 25 Dec 2026 14:56:57 +0100 (CET)
Date: Fri, 25 Dec 2026 14:56:57 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, Chris Packham <judge.packham@gmail.com>
Message-ID: <ay52I1Z355rvTKi7@windsurf>
References: <20261225002733.34914-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225002733.34914-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/syslog-ng: security bump to version
 4.13.1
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

On Fri, Dec 25, 2026 at 01:27:33AM +0100, Josef Schlehofer wrote:
> https://github.com/syslog-ng/syslog-ng/blob/syslog-ng-4.13.1/NEWS.md
> 
> Version 4.13.0 fixes three security issues. Upstream requested CVE
> numbers for them, but they are not assigned yet:
> 
> - GHSA-ch7v-cjmh-j4g2: received messages can use up all memory with
>   new field names
> - GHSA-v8gx-qpvj-wqr7: stack overflow with encoding() and a large
>   log-msg-size()
> - GHSA-gx8q-j4c3-prc2: the TLS host name check accepts a certificate
>   name with an embedded NUL byte
> 
> Update the version in syslog-ng.conf as well.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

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
