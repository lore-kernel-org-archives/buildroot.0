Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB075606A334
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 10:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RdlXObz7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=ZSB7FDAK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B82FB60642;
	Sat,  5 Dec 2026 10:07:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JEAFQbz34C54; Sat,  5 Dec 2026 10:07:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C57506067B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465268;
	b=l11/z3nTBzYPhEiZzeeoUXMQpz8kHcL7gusHiy2DKiQx9SNZR0QvZDqFSzIKYRB5/MOS
	 vKxG6LJPRpOK/DUGHzh4BFuKOAEFFGpBbR2RFnPXuVrc/ONbBh7E4+g64KvUOZh1JGOIq
	 kK9Z/jwQCWfCjslM2sKV3FriE8pvv+zviVKQTK9IqbxWa6bT3wzsGrwALDbXLc4j9QEWd
	 Ogvvrod9YqXBzj2x8vhf5zFdWZ4TjKnbiDX6Z8Zymtl7ayOC77kpw7JG6RTkwjOe+HbLP
	 lmENiuFD6f3VkVtL8xiPHvqsphd+p+O4GaP3R1beflCc1tIqpRk91vPOCXQWbqicNdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WMYx6PDq+q4V9ggl2wgrMcb+RWAlzsqKotKDgx7yipY=;
	b=Iq3XdPz9J+grG67LJpVcs4mV4eY7+RwAzt7JeU+an3N/GFczU6eVPiDKPEe/ugec7Jta
	 iriN6+xkSuV/fZ1iUSTXgOx9nWkoIH4H9zBXzbd8bV53qnFqbz47Br4kx+gEZRssFOQw7
	 npxZNfyjIrVp7L82i+U/2QR+R5ouHOvq1u3CB+eDmcxlxkAzl3rRYlFIJRHwnC04BW/f8
	 GFDJqd/P1YceBAf4SEOENB6aQFzKdYuPSBvB9+nBZaK5v0eWlakCLlfA4MPGfmpKfiCVQ
	 x2ebP7aiZItw+4Rc57BXbZWXnyIbRjZLDzEfJ9woYDyJ/UyHoK9gUJdBbs3nDVcYeyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796465268;
	bh=WMYx6PDq+q4V9ggl2wgrMcb+RWAlzsqKotKDgx7yipY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RdlXObz7UPR5fxijzVg3Iqlq2ti1eSSlhaSx3G6oX5HMWTrg3uYwggZsMYNqxLwqY
	 2+MI6oGPpREJjyEIAPIbPw40JKdrmXX1DxfG79lncARyalt8s21eqLSD4wQevqOh/i
	 2anLH/Rajo3M3clXF9M6KDV1GZO5WeaVkcdBqc2DqRQUP7+kqhKOs4Fsw0xcSMrGfE
	 +w4t1mmRuU75vRxsPZXHjIAh5ymv8yxeW5NjaQEs+1EndM179IKRfYz5EzTKU+GqbH
	 ylAF5F7UGNzeuaqWJlyw4n9OvueMQe36yv7cCsXHe1zpCIcjowmAMNN/EO7ATqygo9
	 QDg79ax45HX6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C57506067B;
	Sat,  5 Dec 2026 10:07:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE625325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:07:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ABB7581329
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:07:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rCMSBFsi-A57 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 10:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D8DF80C7A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=ZSB7FDAK
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D8DF80C7A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:07:45 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=ZSB7FDAKm0pjHT60eEc/uGkbFBG6o4VZRX4vuJv4P4+A686UPrJIXn5OZkvQOism3eox3jAcMqyl4u+zLxO+O8B2lyLEWCeC56wn2WO33JpV2LJSIbmSgCUW0k6veJgByYbH8iQzNEbNOvL3f0cFTA6QPWXcLqB3jVEJonyckfRPzrhreNXKvN/L+n3iuA1nQ9PHHMFrplO/BLRo0+RuxbtxTbzqPDkSs2kmiLnlkpt62z2oaJ2D8WI8eeF5MM3R00Oys7PFsx8GWskHE1jnqACUyv3m4ns+q+kA0X/EsUFuu5u46i1Um4oNK6JWfkHDFbXFSSqDLTEoveWBGgcazg==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=Z87Xfuph19lJ481S01myLLP8cueaQ3nZ/7cz66lFNVA=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1973854252; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 10:07:40 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmg6-0000000B8R0-0VAS;
 Sat, 05 Dec 2026 11:07:38 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  =?utf-8?Q?Jos=C3=A9?= Luis Salvador Rufo
 <salvador.joseluis@gmail.com>,  Kilian Zinnecker <kilian.zinnecker@mail.de>
In-Reply-To: <20261205091331.25532-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 10:13:31 +0100")
References: <20261205091331.25532-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 11:07:38 +0100
Message-ID: <87fqwcjb11.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/linux-headers: drop 5.10.x &
 5.15.x options
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > The 5.10.x & 5.15.x series are now EOL upstream [1], so drop the
 > linux-headers options and add legacy handling for them.

 > [1] https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=88ab2aae5c0a747cc7cc5277466a24a99368e3d1

 > Bump kernel version in test_zfs.py & configs/avnet_rzboard_v2l.

Committed, thanks.

What do we do about the rzboard defconfig? Kilian, are you still
interested in maintaining it?

I see that the URL referenced in the readme.txt is dead, the kernel
specified in the defconfig is a custom 5.10 based vendor kernel (so
using 5.15 headers was also wrong):

https://github.com/Avnet/renesas-linux-cip/commit/c197622df526c82ae9e3674e06b4092dac33eafa

There is no mainline support for the board and the defconfig has not
been updated since it was added 3 years ago.

Please send an update, otherwise I suggest we drop it before 2027.02.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
